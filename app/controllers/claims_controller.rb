class ClaimsController < ApplicationController
  before_action :set_claim, only: %i[show approve reject revise]
  before_action :require_officer, only: %i[approve reject]

  def index
    @claims = visible_claims.order(created_at: :desc)

    if Claim.statuses.key?(params[:status])
      @claims = @claims.where(status: params[:status])
    end
  end

  def show
  end

  def new
    @claim = Claim.new
  end

  def create
    @claim = current_user.claims.new(claim_params)
    @claim.organization = current_user.organization

    if @claim.save
      redirect_to claims_path, notice: "Claim submitted."
    else
      render :new, status: 422
    end
  end

  def approve
    case @claim.approve!(current_user)
    when :ok
      redirect_to @claim, notice: "Claim approved."
    when :self_approval
      redirect_to @claim, alert: "You cannot approve your own claim."
    when :not_enough_budget
      redirect_to @claim, alert: "The society does not have enough budget."
    else
      redirect_to @claim, alert: "This claim has already been decided."
    end
  end

  def reject
    case @claim.reject!(current_user)
    when :ok
      redirect_to @claim, notice: "Claim rejected."
    when :self_approval
      redirect_to @claim, alert: "You cannot reject your own claim."
    else
      redirect_to @claim, alert: "This claim has already been decided."
    end
  end

  def revise
    if @claim.revise!(claim_params)
      redirect_to @claim, notice: "Claim updated and resubmitted."
    else
      redirect_to @claim, alert: "This claim could not be updated."
    end
  end

  private

  def set_claim
    @claim = visible_claims.find(params[:id])
  end

  # Members see their own claims; officers see all claims of their society.
  # This is the only place that decides what a user is allowed to load.
  def visible_claims
    current_user.officer? ? current_user.organization.claims : current_user.claims
  end

  def require_officer
    raise ActiveRecord::RecordNotFound unless current_user.officer?
  end

  def claim_params
    params.require(:claim).permit(:title, :amount)
  end
end
