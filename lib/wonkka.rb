# frozen_string_literal: true

# The official client for the Wonkka API (https://wonkka.app/developers).
#
#   client = Wonkka::Client.new(ENV.fetch("WONKKA_API_KEY"))
#   client.products.list(limit: 100)
#
# Answers are the API's JSON as plain Hashes with string keys; the modules of
# {Wonkka::Types} document their shapes.
module Wonkka
end

require_relative "wonkka/version"
require_relative "wonkka/runtime"
require_relative "wonkka/types"
require_relative "wonkka/resources"
