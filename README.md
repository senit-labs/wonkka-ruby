# Wonkka Ruby SDK

The official client for the [Wonkka API](https://wonkka.app/developers). It
uses only the standard library and runs on Ruby 2.6 and later.

```bash
gem install wonkka
```

```ruby
require "wonkka"

client = Wonkka::Client.new(ENV.fetch("WONKKA_API_KEY"))

orders = client.orders.list(status: "confirmed")["data"]
```

A key that starts with `wk_test_` talks to the sandbox: no money moves and no
real customer is written to.

Answers are the API's JSON as plain Hashes with string keys. What you send
is a Hash too; filters are keywords, and one left as `nil` is not sent.

```ruby
client.customers.sync("ext:C-1", { "name" => "Paula", "phone" => "+5493415550101" })
```

## Timeouts and retries

The client waits 30 seconds for each answer. A request that got no answer,
or one Wonkka could not serve (408, 429 or a 5xx), is sent again up to two
times, waiting a little longer each time or as long as the API asks.

```ruby
client = Wonkka::Client.new(ENV.fetch("WONKKA_API_KEY"), timeout: 10, max_retries: 0)
```

Every write carries an `Idempotency-Key` the client makes for it and repeats
on each retry, so a write whose answer was lost is never applied twice.

## Every page of a list

`Wonkka.paginate` returns an `Enumerator` that reads the pages as it
advances.

```ruby
Wonkka.paginate(client.products.method(:list), limit: 100).each do |product|
  puts product["name"]
end
```

## Errors

A request the API refuses raises a `Wonkka::Error`. Branch on its `code`,
which never changes; the `message` is for people. It also carries the
`status`, the `request_id` and, for input the API did not accept, the
`issues` (each with a `"path"` and a `"message"`).

```ruby
begin
  client.orders.progress(order_id, { "status" => "ready" })
rescue Wonkka::Error => error
  raise unless error.code == "order.cannot_move"
end
```

A request that never got an answer, once its retries ran out, raises a
`Wonkka::ConnectionError` instead: the network failed or `timeout` passed.

## Webhooks

`Wonkka.verify_webhook` checks the signature against the raw body and
returns the event. It raises `Wonkka::SignatureError` when the request does
not come from Wonkka, was altered, or is more than five minutes old
(`tolerance:` changes that).

```ruby
event = Wonkka.verify_webhook(
  request.raw_post,
  request.headers,
  ENV.fetch("WONKKA_WEBHOOK_SECRET")
)
order = event["data"] if event["type"] == "order.created"
```

## Types

The methods and the shapes of the Hashes are documented with YARD
(`Wonkka::Types`), so an editor or `yard doc` shows the keys of every answer.

The client is generated from the API's contract, so its methods and types
are always the ones the API answers with.
