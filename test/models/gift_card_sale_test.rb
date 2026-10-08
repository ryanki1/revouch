require "test_helper"

class GiftCardSaleTest < ActiveSupport::TestCase
  test "blank email only triggers the required field error" do
    merchant = Merchant.create!(name: "Test Merchant", description: "Books", offer_rate: 0.8, active: true)
    sale = GiftCardSale.new(
      merchant: merchant,
      seller_name: "",
      seller_email: "",
      balance_cents: 5_000,
      status: "draft"
    )

    assert_not sale.valid?
    assert_includes sale.errors[:seller_name], "Name is required"
    assert_includes sale.errors[:seller_email], "Email is required"
    assert_not_includes sale.errors[:seller_email], "must be a valid email address"
  end

  test "email with invalid characters is rejected" do
    merchant = Merchant.create!(name: "Test Merchant", description: "Books", offer_rate: 0.8, active: true)
    sale = GiftCardSale.new(
      merchant: merchant,
      seller_name: "Kieran",
      seller_email: "kieran.ryan$wiinggniiw.de@wiinggniiw.de",
      balance_cents: 5_000,
      status: "draft"
    )

    assert_not sale.valid?
    assert_includes sale.errors[:seller_email], "must be a valid email address"
  end

  test "email without a domain suffix is rejected" do
    merchant = Merchant.create!(name: "Test Merchant", description: "Books", offer_rate: 0.8, active: true)
    sale = GiftCardSale.new(
      merchant: merchant,
      seller_name: "Kieran",
      seller_email: "contact@hotmail",
      balance_cents: 5_000,
      status: "draft"
    )

    assert_not sale.valid?
    assert_includes sale.errors[:seller_email], "must be a valid email address"
  end
end
