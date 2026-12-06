require_relative "boot"

require "rails"
require "active_support/railtie"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"

# Load the gems listed in the Gemfile.
Bundler.require(*Rails.groups)

module SocietyClaims
  class Application < Rails::Application
    # Use the defaults of the Rails version we are on.
    config.load_defaults 7.1

    # All timestamps are stored in UTC and shown in Hong Kong time.
    config.time_zone = "Hong Kong"
    config.active_record.default_timezone = :utc

    config.i18n.default_locale = :en
    config.generators.system_tests = nil
  end
end
