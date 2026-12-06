require "rails_helper"

RSpec.describe "Claims", type: :request do
  let!(:music) { Organization.create!(name: "Music Club", balance: 1000) }
  let!(:drama) { Organization.create!(name: "Drama Society", balance: 500) }

  let!(:mia) { User.create!(organization: music, name: "Mia", email: "mia@music.hk", password: "password") }
  let!(:leo) { User.create!(organization: music, name: "Leo", email: "leo@music.hk", password: "password") }
  let!(:oscar) { User.create!(organization: music, name: "Oscar", email: "oscar@music.hk", password: "password", role: :officer) }
  let!(:dana) { User.create!(organization: drama, name: "Dana", email: "dana@drama.hk", password: "password", role: :officer) }

  let!(:mia_claim) { music.claims.create!(user: mia, title: "Sheet music", amount: 250) }
  let!(:oscar_claim) { music.claims.create!(user: oscar, title: "Laptop stand", amount: 50) }
  let!(:leo_claim) { music.claims.create!(user: leo, title: "Monitor cable", amount: 30) }

  describe "GET /claims" do
    it "redirects to the login page when nobody is logged in" do
      get claims_path
      expect(response).to redirect_to(login_path)
    end

    it "shows only the member's own claims" do
      login_as(mia)
      get claims_path

      expect(response.body).to include("Sheet music")
      expect(response.body).not_to include("Laptop stand")
      expect(response.body).not_to include("Monitor cable")
    end

    it "shows every claim of the officer's society" do
      login_as(oscar)
      get claims_path

      expect(response.body).to include("Sheet music")
      expect(response.body).to include("Laptop stand")
    end

    it "filters by status" do
      login_as(oscar)
      get claims_path, params: { status: "approved" }

      expect(response.body).to include("No claims found")
    end
  end

  describe "GET /claims/:id" do
    it "returns 404 for a claim of another society" do
      login_as(dana)
      get claim_path(mia_claim)

      expect(response).to have_http_status(:not_found)
    end

    it "returns 404 for another member's claim" do
      login_as(mia)
      get claim_path(leo_claim)

      expect(response).to have_http_status(:not_found)
    end

    it "shows the claim to its owner" do
      login_as(mia)
      get claim_path(mia_claim)

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Sheet music")
    end
  end

  describe "GET /claims/new" do
    it "renders the form" do
      login_as(mia)
      get new_claim_path

      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /claims" do
    it "creates a claim for the current user" do
      login_as(mia)

      expect do
        post claims_path, params: { claim: { title: "Poster", amount: 120 } }
      end.to change { mia.claims.count }.by(1)

      expect(response).to redirect_to(claims_path)
      expect(mia.claims.last.organization).to eq(music)
    end

    it "re-renders the form when the amount is not positive" do
      login_as(mia)
      post claims_path, params: { claim: { title: "Bad", amount: 0 } }

      expect(response).to have_http_status(422)
      expect(response.body).to include("must be greater than 0")
    end
  end

  describe "POST /claims/:id/approve" do
    it "returns 404 for a member" do
      login_as(mia)
      post approve_claim_path(mia_claim)

      expect(response).to have_http_status(:not_found)
    end

    it "approves the claim and reduces the budget" do
      login_as(oscar)

      expect do
        post approve_claim_path(mia_claim)
      end.to change { music.reload.balance }.by(-250)

      expect(mia_claim.reload.status).to eq("approved")
    end

    it "blocks self approval" do
      login_as(oscar)
      post approve_claim_path(oscar_claim)

      expect(music.reload.balance).to eq(1000)
      expect(response).to redirect_to(claim_path(oscar_claim))
      follow_redirect!
      expect(response.body).to include("cannot approve your own claim")
    end
  end

  describe "POST /claims/:id/reject" do
    it "rejects the claim" do
      login_as(oscar)
      post reject_claim_path(mia_claim)

      expect(mia_claim.reload.status).to eq("rejected")
    end
  end

  describe "PATCH /claims/:id/revise" do
    it "lets the claimant revise a rejected claim" do
      mia_claim.reject!(oscar)
      login_as(mia)

      patch revise_claim_path(mia_claim),
            params: { claim: { title: "Sheet music (revised)", amount: 200 } }

      expect(mia_claim.reload.status).to eq("revised")
      expect(mia_claim.amount).to eq(200)
    end
  end
end
