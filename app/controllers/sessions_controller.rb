class SessionsController < ApplicationController
  skip_before_action :require_login, only: %i[new create]

  def new
  end

  def create
    user = User.find_by(email: params[:email].to_s.strip.downcase)

    if user&.authenticate(params[:password])
      reset_session
      session[:user_id] = user.id
      redirect_to claims_path, notice: "Welcome back, #{user.name}."
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: 422
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Logged out."
  end
end
