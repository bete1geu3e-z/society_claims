class User < ApplicationRecord
  has_secure_password

  belongs_to :organization
  has_many :claims

  # member: submits claims. officer: also approves or rejects them.
  enum :role, { member: 0, officer: 1 }

  before_validation :clean_email

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 6 }, allow_nil: true

  private

  def clean_email
    self.email = email.to_s.strip.downcase
  end
end
