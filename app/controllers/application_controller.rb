class ApplicationController < ActionController::Base
  before_action :require_login

  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

  helper_method :current_user

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    return if current_user

    redirect_to login_path, alert: "Please log in first."
  end

  # Used for cross-society access and for actions the current role may not do.
  def render_not_found
    render file: Rails.root.join("public", "404.html"), status: 404, layout: false
  end
end
