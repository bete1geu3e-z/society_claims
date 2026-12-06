module LoginHelper
  # Logs a user in through the real login form, so the session is set
  # exactly the way the application sets it.
  def login_as(user, password: "password")
    post login_path, params: { email: user.email, password: password }
  end
end
