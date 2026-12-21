class AccountsController < ApplicationController
  before_action :set_current_user
  before_action :set_notification, only: :destroy_notification

  def show
  end

  def messaging
    @notifications = @current_user.gift_card_notifications.includes(:merchant)
    @merchants = Merchant.active.order(:name)
  end

  def update_email
    if @current_user.update(email_address: params[:email])
      redirect_to accounts_messaging_root_path, notice: "Email address updated."
    else
      redirect_to accounts_messaging_root_path, alert: @current_user.errors.full_messages.to_sentence
    end
  end

  def update_communications
    if @current_user.update(newsletter_opt_in: params[:newsletter_opt_in] == "1",
                            informational_opt_in: params[:informational_opt_in] == "1")
      redirect_to accounts_messaging_root_path, notice: "Communications preferences saved."
    else
      redirect_to accounts_messaging_root_path, alert: @current_user.errors.full_messages.to_sentence
    end
  end

  def create_notification
    notification = @current_user.gift_card_notifications.build(notification_params)
    if notification.save
      redirect_to accounts_messaging_root_path, notice: "Notification added."
    else
      redirect_to accounts_messaging_root_path, alert: notification.errors.full_messages.to_sentence
    end
  end

  def destroy_notification
    if @notification.destroy
      redirect_to accounts_messaging_root_path, notice: "Notification removed."
    else
      redirect_to accounts_messaging_root_path, alert: "Could not remove notification."
    end
  end

  private

  def set_current_user
    @current_user = User.first
  end

  def set_notification
    @notification = @current_user.gift_card_notifications.find(params[:id])
  end

  def notification_params
    params.permit(:merchant_id, :value_mode, :exact_cents, :min_cents, :max_cents, :once_only)
  end
end
