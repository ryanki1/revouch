class GiftCardSale < ApplicationRecord
  belongs_to :merchant

  BALANCE_MIN_CENTS = 500   # £5
  BALANCE_MAX_CENTS = 50_000 # £500

  validates :seller_name, presence: { message: "Name is required" }
  validates :seller_email,
            presence: { message: "Email is required" },
            format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }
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
