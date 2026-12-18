class GiftCardNotification < ApplicationRecord
  belongs_to :user
  belongs_to :merchant

  enum :value_mode, { any: "any", exact: "exact", range: "range" }, prefix: :value

  validates :merchant_id,
            uniqueness: { scope: :user_id, message: "already has a notification" }
  validates :exact_cents,
            presence: true,
            numericality: { only_integer: true, greater_than: 0 },
            if: :value_exact?
  validates :min_cents, :max_cents,
            presence: true,
            numericality: { only_integer: true, greater_than: 0 },
            if: :value_range?
  validate :min_not_above_max, if: :value_range?

  before_validation :clear_unused_amounts

  private

  def clear_unused_amounts
    self.exact_cents = nil unless value_exact?
    self.min_cents = self.max_cents = nil unless value_range?
  end

  def min_not_above_max
    return if min_cents.blank? || max_cents.blank? || min_cents <= max_cents

    errors.add(:max_cents, "must be at least the minimum value")
  end
end
