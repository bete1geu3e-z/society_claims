require "simplecov"

SimpleCov.start do
  add_filter "/spec/"
  add_filter "/features/"
  add_filter "/config/"
  add_filter "/db/"
  add_filter "/vendor/"

  # The course project asks for at least 80% coverage of the application code.
  # Enforced in CI (and only there), so running one spec file while doing TDD
  # does not fail because of the global percentage.
  minimum_coverage 80 if ENV["CI"]
end

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups
end
