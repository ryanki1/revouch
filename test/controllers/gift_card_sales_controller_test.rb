require "test_helper"

class GiftCardSalesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @merchant = Merchant.create!(name: "Local Bookshop", description: "Books", offer_rate: 0.8, active: true)
  end

  test "root page renders the sell flow in a turbo frame" do
    get "/"
    assert_response :success
    assert_select "turbo-frame[id=?]", "gift_card_sale_flow"
    assert_select "input[name=?]", "merchant_query"
  end

  test "value step shows the calculated offer for the selected merchant" do
    get "/", params: { step: "value", merchant_id: @merchant.id, balance_cents: 5000 }

    assert_response :success
    assert_select "input[name=?]", "balance_cents"
    assert_select ".offer-preview", text: /£40\.00|£40/
  end

  test "value step wires the stimulus controllers for live offer calculation and confirm modal" do
    get "/", params: { step: "value", merchant_id: @merchant.id, balance_cents: 5000 }

    assert_response :success
    assert_select "[data-controller~='offer-calculator']"
    assert_select "[data-controller~='offer-summary']"
    assert_select "[data-controller~='confirm-modal']", 0
    assert_select "[data-offer-summary-target='amount']"
    assert_select "[data-offer-calculator-offer-rate-value='0.8']"
  end

  test "confirmation modal buttons are only rendered on the details step" do
    get "/", params: { step: "value", merchant_id: @merchant.id, balance_cents: 5000 }

    assert_response :success
    assert_select "[data-confirm-modal-target='dialog']", 0

    get "/", params: { step: "details", merchant_id: @merchant.id, balance_cents: 5000 }

    assert_response :success
    assert_select "[data-controller~='confirm-modal']"
    assert_select "input[name='gift_card_sale[seller_name]'][required]"
    assert_select "input[name='gift_card_sale[seller_email]'][required][type='email']"
    assert_select "form[data-controller~='confirm-modal'][data-confirm-modal-offer-value='4000']"
    assert_select "p[data-confirm-modal-target='message']"
    assert_select "[data-confirm-modal-target='dialog'] button", 2
    assert_select "button[data-action='click->confirm-modal#close']", text: "Cancel"
    assert_select "[data-confirm-modal-target='dialog'] button[type='submit']", text: "Confirm"
  end
end
