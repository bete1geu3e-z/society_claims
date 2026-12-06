require "rails_helper"

RSpec.describe Claim, type: :model do
  let!(:organization) { Organization.create!(name: "Music Club", balance: 1000) }
  let!(:member) { User.create!(organization: organization, name: "Mia", email: "mia@music.hk", password: "password") }
  let!(:officer) { User.create!(organization: organization, name: "Oscar", email: "oscar@music.hk", password: "password", role: :officer) }

  def build_claim(attributes = {})
    organization.claims.new({ user: member, title: "Sheet music", amount: 250 }.merge(attributes))
  end

  it "is valid with a title and an amount" do
    expect(build_claim).to be_valid
  end

  it "requires a title" do
    claim = build_claim(title: "")
    expect(claim).not_to be_valid
  end

  it "requires a positive amount" do
    claim = build_claim(amount: 0)
    expect(claim).not_to be_valid
  end

  describe "#approve!" do
    it "approves the claim and reduces the budget" do
      claim = build_claim
      claim.save!

      expect(claim.approve!(officer)).to eq(:ok)
      expect(claim.reload.status).to eq("approved")
      expect(organization.reload.balance).to eq(750)
    end

    it "refuses a second approval" do
      claim = build_claim
      claim.save!
      claim.approve!(officer)

      expect(claim.approve!(officer)).to eq(:already_decided)
      expect(organization.reload.balance).to eq(750)
    end

    it "refuses self approval" do
      own = organization.claims.create!(user: officer, title: "Laptop stand", amount: 50)

      expect(own.approve!(officer)).to eq(:self_approval)
      expect(organization.reload.balance).to eq(1000)
    end

    it "refuses to spend more than the budget" do
      claim = build_claim(amount: 2000)
      claim.save!

      expect(claim.approve!(officer)).to eq(:not_enough_budget)
      expect(organization.reload.balance).to eq(1000)
      expect(claim.reload.status).to eq("submitted")
    end
  end

  describe "#reject!" do
    it "rejects the claim" do
      claim = build_claim
      claim.save!

      expect(claim.reject!(officer)).to eq(:ok)
      expect(claim.reload.status).to eq("rejected")
    end
  end

  describe "#revise!" do
    it "revises a rejected claim" do
      claim = build_claim
      claim.save!
      claim.reject!(officer)

      expect(claim.revise!(title: "Sheet music (revised)", amount: 200)).to be_truthy
      expect(claim.reload.status).to eq("revised")
      expect(claim.amount).to eq(200)
    end

    it "does not revise a submitted claim" do
      claim = build_claim
      claim.save!

      expect(claim.revise!(title: "Nope")).to be(false)
    end
  end
end
