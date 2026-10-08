class GiftCardSale < ApplicationRecord
  belongs_to :merchant

  BALANCE_MIN_CENTS = 500   # £5
  BALANCE_MAX_CENTS = 50_000 # £500
  VALID_EMAIL_REGEX = /\A[A-Za-z0-9._%+\-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\z/

  validates :seller_name, presence: { message: "Name is required" }
  validates :seller_email,
            presence: { message: "Email is required" },
            format: {
              with: VALID_EMAIL_REGEX,
              message: "must be a valid email address",
              unless: ->(sale) { sale.seller_email.blank? }
            }
  validates :balance_cents,
            presence: true,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: BALANCE_MIN_CENTS,
              less_than_or_equal_to: BALANCE_MAX_CENTS,
              message: "must be between £5 and £500"
            }
  validates :status, inclusion: { in: %w[draft submitted] }

  before_validation :calculate_offer

  private

  def calculate_offer
    return unless balance_cents.present? && merchant.present?
    self.offer_cents = (balance_cents * merchant.offer_rate).round
  end
end
