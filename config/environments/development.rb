Rails.application.configure do
  # Reload code on every request in development.
  config.enable_reloading = true
  config.eager_load = false

  # Show the full error page in development.
  config.consider_all_requests_local = true
  config.server_timing = true

  config.action_controller.perform_caching = false
  config.cache_store = :null_store

  config.active_support.deprecation = :log

  config.active_record.migration_error = :page_load
  config.active_record.verbose_query_logs = true

  config.action_dispatch.show_exceptions = :rescuable
end
