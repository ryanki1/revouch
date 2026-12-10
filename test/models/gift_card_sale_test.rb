require "test_helper"

class GiftCardSaleTest < ActiveSupport::TestCase
  test "calculates and rounds the offer before validation" do
    merchant = Merchant.create!(name: "Test Merchant", description: "Books", offer_rate: 0.67, active: true)
    sale = GiftCardSale.new(
      merchant: merchant,
      seller_name: "Kieran",
      seller_email: "kieran@example.com",
      balance_cents: 5_001,
      status: "draft"
    )

    assert sale.valid?
    assert_equal 3_351, sale.offer_cents
  end

  test "rejects balances outside the allowed range" do
    merchant = Merchant.create!(name: "Test Merchant", description: "Books", offer_rate: 0.8, active: true)
    below_minimum = GiftCardSale.new(
      merchant: merchant,
      seller_name: "Kieran",
      seller_email: "kieran@example.com",
      balance_cents: GiftCardSale::BALANCE_MIN_CENTS - 1,
      status: "draft"
    )
    above_maximum = GiftCardSale.new(
      merchant: merchant,
      seller_name: "Kieran",
      seller_email: "kieran@example.com",
      balance_cents: GiftCardSale::BALANCE_MAX_CENTS + 1,
      status: "draft"
    )

    assert_not below_minimum.valid?
    assert_includes below_minimum.errors[:balance_cents], "must be between £5 and £500"
    assert_not above_maximum.valid?
    assert_includes above_maximum.errors[:balance_cents], "must be between £5 and £500"
  end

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
