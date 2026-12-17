# frozen_string_literal: true

require "json"
require "net/http"
require "openssl"
require "securerandom"
require "timeout"
require "uri"

require_relative "version"

# What the generated client (`resources.rb`) is built on: one request, sent
# again when it failed on the way, with the API's errors as an exception; a
# walk over every page of a list; and the check of a webhook's signature.
# Only the standard library is used, so the gem has no dependencies.
module Wonkka
  DEFAULT_BASE_URL = "https://api.wonkka.app/v1"
  # Seconds to wait for each answer before giving up on it.
  DEFAULT_TIMEOUT = 30
  # How many times a request that failed on the way is sent again.
  DEFAULT_MAX_RETRIES = 2

  # A request the API refused. Branch on {#code}, never on the message.
  class Error < StandardError
    # @return [String] what went wrong, as a stable code: `"product.not_found"`
    attr_reader :code
    # @return [Integer] the HTTP status of the answer
    attr_reader :status
    # @return [String, nil] the request's id, to quote when asking for help
    attr_reader :request_id
    # @return [Array<Hash>] what is wrong with the input, each with a
    #   `"path"` and a `"message"`; empty for other errors
    attr_reader :issues

    def initialize(code, message, status, request_id, issues)
      super(message)
      @code = code
      @status = status
      @request_id = request_id
      @issues = issues
    end
  end

  # The request never got an answer: the network failed, or it took too long.
  class ConnectionError < StandardError; end

  # A webhook that does not come from Wonkka, was altered, or is too old.
  class SignatureError < StandardError; end

  # Sends the requests of a {Client}.
  #
  # @api private
  class Transport
    VERBS = {
      "GET" => Net::HTTP::Get,
      "POST" => Net::HTTP::Post,
      "PUT" => Net::HTTP::Put,
      "PATCH" => Net::HTTP::Patch,
      "DELETE" => Net::HTTP::Delete
    }.freeze

    # The statuses that say "send it again": nothing was wrong with the request.
    RETRYABLE = [408, 429, 500, 502, 503, 504].freeze
    # The longest the client waits because the API asked it to, in seconds.
    LONGEST_WAIT = 60

    # What a request that never got an answer fails with.
    UNANSWERED = [
      SystemCallError,
      IOError,
      SocketError,
      Timeout::Error,
      OpenSSL::SSL::SSLError,
      Net::ProtocolError
    ].freeze

    # The hosts http is allowed towards: the machine itself.
    LOCAL_HOSTS = ["localhost", "127.0.0.1", "::1", "host.docker.internal"].freeze

    # An id as one segment of a path: everything but unreserved characters
    # is percent-encoded, the slash too. `.` and `..` are refused: a URL reads
    # them as "this folder" and "the one above", however they are encoded,
    # so the request would reach another endpoint.
    def self.escape(value)
      raise ArgumentError, "#{value.to_s.inspect} is not an id." if [".", ".."].include?(value.to_s)

      value.to_s.b.gsub(/[^A-Za-z0-9\-._~]/) { |byte| format("%%%02X", byte.ord) }
    end

    def initialize(api_key, base_url, timeout, max_retries = DEFAULT_MAX_RETRIES)
      @api_key = api_key
      @base_url = base_url.to_s.sub(%r{/+\z}, "")
      @timeout = timeout
      @max_retries = max_retries
      address = URI.parse(@base_url)
      local = address.scheme == "http" && LOCAL_HOSTS.include?(address.hostname.to_s.downcase)
      # Anything else would carry the key in the clear.
      unless address.scheme == "https" || local
        raise ArgumentError, "The base URL must use https (http is only for a local address)."
      end
    end

    # Never the key: this is what an error message or a console prints.
    def inspect
      "#<#{self.class.name} base_url=#{@base_url.inspect} api_key=[redacted]>"
    end

    def request(method, path, query: nil, body: nil)
      # `nil` leaves a filter out; booleans are written as JSON writes them.
      sent = (query || {}).reject { |_, value| value.nil? }
      uri = URI.parse(@base_url + path)
      uri.query = URI.encode_www_form(sent) unless sent.empty?
      headers = {
        "Authorization" => "Bearer #{@api_key}",
        "User-Agent" => "wonkka-ruby/#{VERSION}",
        "Accept" => "application/json"
      }
      headers["Content-Type"] = "application/json" unless body.nil?
      # One key for every attempt of this call: a write that was applied but
      # whose answer was lost is answered again, never applied twice.
      headers["Idempotency-Key"] = SecureRandom.uuid unless method == "GET"
      payload = body.nil? ? nil : JSON.generate(body)

      attempt = 0
      loop do
        begin
          response = send_once(method, uri, headers, payload)
        rescue *UNANSWERED => error
          if attempt >= @max_retries
            raise ConnectionError, "The request to Wonkka got no answer (#{error.class})."
          end

          attempt += 1
          sleep(wait_before(attempt, nil))
          next
        end
        text = response.body.to_s.dup.force_encoding(Encoding::UTF_8)
        answer = parse(text)
        return answer if response.is_a?(Net::HTTPSuccess)

        refused = refusal(response, answer)
        again = RETRYABLE.include?(refused.status) || refused.code == "idempotency.in_progress"
        raise refused unless again && attempt < @max_retries

        attempt += 1
        sleep(wait_before(attempt, response["retry-after"]))
      end
    end

    private

    def send_once(method, uri, headers, payload)
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"
      http.open_timeout = @timeout
      http.read_timeout = @timeout
      http.write_timeout = @timeout if http.respond_to?(:write_timeout=)
      # Net::HTTP sends a read again by itself; the retries are counted here.
      http.max_retries = 0 if http.respond_to?(:max_retries=)
      request = VERBS.fetch(method).new(uri)
      headers.each { |name, value| request[name] = value }
      request.body = payload unless payload.nil?
      http.start { |connection| connection.request(request) }
    end

    # Seconds before retry number `attempt`: what the API asked, or a
    # growing wait.
    def wait_before(attempt, retry_after)
      asked =
        begin
          Float(retry_after) unless retry_after.nil?
        rescue ArgumentError, TypeError
          nil
        end
      return [asked, LONGEST_WAIT].min if asked && asked.finite? && asked >= 0

      ceiling = [0.5 * (2**(attempt - 1)), 8].min
      ceiling * (0.5 + rand / 2)
    end

    # The API answers JSON; a proxy in front of it may not.
    def parse(text)
      text.empty? ? nil : JSON.parse(text)
    rescue JSON::ParserError
      nil
    end

    def refusal(response, answer)
      answer = {} unless answer.is_a?(Hash)
      status = response.code.to_i
      Error.new(
        answer["code"] || "server.error",
        answer["message"] || "The request failed with status #{status}.",
        status,
        answer["request_id"] || response["x-request-id"],
        answer["issues"] || []
      )
    end
  end

  # Every item of a list, page after page. The pages are read as the
  # enumerator advances, so stopping early reads no more than needed.
  #
  #   Wonkka.paginate(client.products.method(:list), limit: 100).each do |product|
  #     puts product["name"]
  #   end
  #
  # @param list_method [#call] a `list` method of a resource
  # @param query [Hash] the filters of that method, as its keywords
  # @return [Enumerator<Hash>]
  def self.paginate(list_method, **query)
    Enumerator.new do |items|
      cursor = query[:cursor]
      loop do
        page = list_method.call(**query, cursor: cursor)
        page["data"].each { |item| items << item }
        # The events feed keeps its cursor on an empty page: nothing is left.
        break if page["next_cursor"].nil? || page["data"].empty?

        cursor = page["next_cursor"]
      end
    end
  end

  # The event of a webhook, once its signature is checked.
  #
  # @param body [String] the raw request body, before any parsing
  # @param headers [Hash, #each] the request's headers; names are matched
  #   whatever their case, and as Rack writes them (`HTTP_WEBHOOK_ID`)
  # @param secret [String] the endpoint's signing secret (`whsec_...`)
  # @param tolerance [Integer] how many seconds old, or ahead, it may be
  # @return [Hash] the event: `"id"`, `"type"`, `"data"`...
  # @raise [SignatureError] when the request does not come from Wonkka, was
  #   altered, or is older than `tolerance`
  def self.verify_webhook(body, headers, secret, tolerance: 300)
    raw = body.to_s.b
    found = {}
    headers.each do |name, value|
      found[name.to_s.downcase.sub(/\Ahttp_/, "").tr("_", "-")] = value.to_s
    end
    id = found["webhook-id"].to_s
    timestamp = found["webhook-timestamp"].to_s
    signatures = found["webhook-signature"].to_s
    if id.empty? || timestamp.empty? || signatures.empty?
      raise SignatureError, "The webhook is missing its signature headers."
    end
    unless timestamp.match?(/\A\d+\z/) && (Time.now.to_i - timestamp.to_i).abs <= tolerance
      raise SignatureError, "The webhook is too old."
    end

    # Packed by hand: `base64` is no longer a default gem on recent Rubies.
    key = secret.to_s.sub(/\Awhsec_/, "").unpack1("m")
    # An empty key would accept a signature anyone can compute.
    raise SignatureError, "The webhook secret is empty." if key.empty?

    digest = OpenSSL::HMAC.digest("SHA256", key, "#{id}.#{timestamp}.".b + raw)
    expected = [digest].pack("m0")
    matches = signatures.split(" ").any? do |signature|
      version, value = signature.split(",", 2)
      version == "v1" && secure_compare(value.to_s, expected)
    end
    raise SignatureError, "The webhook's signature does not match." unless matches

    begin
      JSON.parse(raw.force_encoding(Encoding::UTF_8))
    rescue JSON::ParserError
      raise SignatureError, "The webhook's body is not JSON."
    end
  end

  # Compares in the same time wherever the strings differ, so the time taken
  # tells nothing about the signature.
  def self.secure_compare(given, expected)
    return false unless given.bytesize == expected.bytesize

    difference = 0
    given.bytes.zip(expected.bytes) { |a, b| difference |= a ^ b }
    difference.zero?
  end
  private_class_method :secure_compare
end
