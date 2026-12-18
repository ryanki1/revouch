class Merchant < ApplicationRecord
  has_many :gift_card_sales
  has_many :gift_card_notifications, dependent: :destroy

  validates :name, presence: true
  validates :offer_rate, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 1 }

  scope :active, -> { where(active: true) }
end
