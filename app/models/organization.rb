class Organization < ApplicationRecord
  has_many :users
  has_many :claims

  validates :name, presence: true, uniqueness: true
  validates :balance, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
