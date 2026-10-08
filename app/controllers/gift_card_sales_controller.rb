class GiftCardSalesController < ApplicationController
  before_action :set_active_merchants

  def new
    @merchant_query = params[:merchant_query].to_s
    @step = params[:step].presence || (params[:merchant_id].present? ? "value" : "merchant")
    @merchant = Merchant.active.find_by(id: params[:merchant_id]) if params[:merchant_id].present?
    @sale = GiftCardSale.new(status: "draft")

    if params[:balance_cents].present?
      @balance_cents = params[:balance_cents].to_i
    elsif params[:gift_card_sale].present? && params[:gift_card_sale][:balance_cents].present?
      @balance_cents = params[:gift_card_sale][:balance_cents].to_i
    else
      @balance_cents = 0
    end

    if @merchant.present? && @balance_cents.positive?
      @offer_cents = (@balance_cents * @merchant.offer_rate).round
    else
      @offer_cents = nil
    end

    if params[:gift_card_sale].present?
      @sale = GiftCardSale.new(gift_card_sale_params)
      @sale.merchant = @merchant if @merchant.present?
      @sale.balance_cents = @balance_cents if @balance_cents.positive?
      @sale.status = "draft"
    end

    @step = "merchant" unless %w[merchant value details].include?(@step)
  end

  def create
    @sale = GiftCardSale.new(gift_card_sale_params)
    @sale.merchant = Merchant.active.find_by(id: params[:gift_card_sale][:merchant_id]) if params[:gift_card_sale][:merchant_id].present?
    @sale.status = "submitted"

    if @sale.save
      flash[:notice] = "Sale saved!"
      redirect_to success_gift_card_sales_path
    else
      @merchant_query = params[:merchant_query].to_s
      @merchant = @sale.merchant
      @balance_cents = @sale.balance_cents
      @offer_cents = @sale.offer_cents
      @step = "details"
      @active_merchants = Merchant.active.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def success
  end

  private

  def set_active_merchants
    @active_merchants = Merchant.active.order(:name)
  end

  def gift_card_sale_params
    params.require(:gift_card_sale).permit(:merchant_id, :balance_cents, :seller_name, :seller_email, :status)
  end
end
