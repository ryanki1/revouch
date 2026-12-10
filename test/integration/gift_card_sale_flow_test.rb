require "test_helper"

class GiftCardSaleFlowTest < ActionDispatch::IntegrationTest
  setup do
    @merchant = Merchant.create!(name: "Local Bookshop", description: "Books", offer_rate: 0.8, active: true)
  end

  test "seller moves through the flow and submits a gift card sale" do
    get root_path
    assert_response :success
    assert_select "input[name='merchant_id'][value=?]", @merchant.id.to_s

    get root_path, params: { step: "value", merchant_id: @merchant.id }
    assert_response :success
    assert_select "input[name='balance_cents']"

    get root_path, params: { step: "details", merchant_id: @merchant.id, balance_cents: 5_000 }
    assert_response :success
    assert_select "input[name='gift_card_sale[seller_name]']"
    assert_select "input[name='gift_card_sale[seller_email]']"

    assert_difference -> { GiftCardSale.count }, 1 do
      post gift_card_sales_path, params: {
        gift_card_sale: {
          merchant_id: @merchant.id,
          balance_cents: 5_000,
          seller_name: "Kieran",
          seller_email: "kieran@example.com",
          status: "submitted"
        }
      }
    end

    assert_redirected_to success_gift_card_sales_path
    follow_redirect!

    assert_response :success
    assert_select "h1", "Sale submitted"
    assert_equal "Sale saved!", flash[:notice]
    assert_equal 4_000, GiftCardSale.last.offer_cents
    assert_equal "submitted", GiftCardSale.last.status
  end
end
