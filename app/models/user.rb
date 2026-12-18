class User < ApplicationRecord
  has_many :gift_card_notifications, dependent: :destroy

  normalizes :email_address, with: ->(email) { email.strip.downcase }
  normalizes :unconfirmed_email, with: ->(email) { email.strip.downcase.presence }

  validates :email_address,
            presence: true,
            uniqueness: true,
            format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true }
  validates :unconfirmed_email,
            format: { with: URI::MailTo::EMAIL_REGEXP },
            allow_nil: true
end
