# Do not log passwords or other sensitive values.
Rails.application.config.filter_parameters += %i[passw email secret token]
