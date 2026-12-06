require "rails_helper"

RSpec.describe User, type: :model do
  let!(:organization) { Organization.create!(name: "Music Club", balance: 1000) }

  it "downcases and strips the email" do
    user = User.create!(organization: organization, name: "Mia", email: "  MIA@Music.HK ", password: "password")
    expect(user.email).to eq("mia@music.hk")
  end

  it "requires a unique email" do
    User.create!(organization: organization, name: "Mia", email: "mia@music.hk", password: "password")
    duplicate = User.new(organization: organization, name: "Other", email: "mia@music.hk", password: "password")

    expect(duplicate).not_to be_valid
  end

  it "defaults to the member role" do
    user = User.create!(organization: organization, name: "Mia", email: "mia@music.hk", password: "password")
    expect(user.role).to eq("member")
  end

  it "authenticates with the right password" do
    user = User.create!(organization: organization, name: "Mia", email: "mia@music.hk", password: "password")

    expect(user.authenticate("password")).to eq(user)
    expect(user.authenticate("wrong")).to be(false)
  end
end
