ENV["RAILS_ENV"] ||= "test"

require_relative "../../config/environment"
require "cucumber/rails"

# Hashing passwords is deliberately slow; scenarios do not need that cost.
ActiveModel::SecurePassword.min_cost = true

Capybara.default_driver = :rack_test

# Each scenario starts from an empty database, so the numbers in the
# scenarios are always exact.
Before do
  Claim.delete_all
  User.delete_all
  Organization.delete_all
end
