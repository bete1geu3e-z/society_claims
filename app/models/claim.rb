class Claim < ApplicationRecord
  belongs_to :organization
  belongs_to :user

  enum :status, { submitted: 0, approved: 1, rejected: 2, revised: 3 }

  validates :title, presence: true
  validates :amount, numericality: { only_integer: true, greater_than: 0 }

  # Returns :ok, :already_decided, :self_approval or :not_enough_budget.
  # The amount is taken out of the society budget here, and nowhere else.
  def approve!(by_user)
    return :already_decided unless submitted? || revised?
    return :self_approval if user_id == by_user.id
    return :not_enough_budget if organization.balance < amount

    transaction do
      organization.update!(balance: organization.balance - amount)
      update!(status: :approved)
    end

    :ok
  end

  def reject!(by_user)
    return :already_decided unless submitted? || revised?
    return :self_approval if user_id == by_user.id

    update!(status: :rejected)
    :ok
  end

  # Only a rejected claim can be edited and sent back for review.
  def revise!(new_attributes)
    return false unless rejected?

    assign_attributes(new_attributes)
    self.status = :revised
    save
  end
end
