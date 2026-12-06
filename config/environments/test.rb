Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = ENV["CI"].present?

  config.public_file_server.enabled = true
  config.public_file_server.headers = { "cache-control" => "public, max-age=3600" }

  # Render the standard 404 page instead of a debug page, so request specs
  # can assert `have_http_status(:not_found)`.
  config.consider_all_requests_local = false
  config.action_dispatch.show_exceptions = :rescuable

  config.action_controller.perform_caching = false
  config.action_controller.allow_forgery_protection = false

  config.active_support.deprecation = :stderr
end
