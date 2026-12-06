require "rails_helper"

RSpec.describe "Sessions", type: :request do
  let!(:organization) { Organization.create!(name: "Music Club", balance: 1000) }
  let!(:member) { User.create!(organization: organization, name: "Mia", email: "mia@music.hk", password: "password") }

  it "renders the login page" do
    get login_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include("Log in")
  end

  it "logs in with valid credentials" do
    post login_path, params: { email: member.email, password: "password" }

    expect(response).to redirect_to(claims_path)
    follow_redirect!
    expect(response.body).to include("Welcome back")
  end

  it "rejects invalid credentials" do
    post login_path, params: { email: member.email, password: "wrong" }

    expect(response).to have_http_status(422)
    expect(response.body).to include("Invalid email or password")
  end

  it "logs out" do
    login_as(member)
    delete logout_path

    expect(response).to redirect_to(login_path)
  end
end
