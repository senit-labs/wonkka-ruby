# frozen_string_literal: true

require_relative "lib/wonkka/version"

Gem::Specification.new do |spec|
  spec.name = "wonkka"
  spec.version = Wonkka::VERSION
  spec.summary = "The official client for the Wonkka API."
  spec.description = "Products, customers, orders, bookings, classes and memberships of a " \
                     "Wonkka workspace, and the verification of its webhooks. Standard library only."
  spec.authors = ["Wonkka"]
  spec.homepage = "https://wonkka.app/developers"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.6"
  spec.metadata = {
    "documentation_uri" => "https://wonkka.app/developers",
    "source_code_uri" => "https://github.com/senit-labs/wonkka-ruby"
  }
  spec.files = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]
end
