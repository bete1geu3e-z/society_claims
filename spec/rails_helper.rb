require "spec_helper"

ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"

abort("The Rails environment is running in production mode!") if Rails.env.production?

require "rspec/rails"

# Hashing passwords is deliberately slow; tests do not need that cost.
ActiveModel::SecurePassword.min_cost = true

Dir[Rails.root.join("spec/support/**/*.rb")].sort.each { |file| require file }

ActiveRecord::Migration.maintain_test_schema!

RSpec.configure do |config|
  # Start from an empty database even if someone seeded the test database by
  # accident (for example with RAILS_ENV=test rails db:seed).
  config.before(:suite) do
    Claim.delete_all
    User.delete_all
    Organization.delete_all
  end

  config.use_transactional_fixtures = true
  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!

  config.include LoginHelper, type: :request
end
