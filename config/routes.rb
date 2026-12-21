Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :gift_card_sales, only: %i[new create] do
    get :success, on: :collection
  end

  root "gift_card_sales#new"

  scope "accounts", as: :accounts do
    get "/",         to: "accounts#show",      as: :root

    scope "messaging", as: :messaging do
      get    "/",             to: "accounts#messaging",              as: :root
      patch  "email",         to: "accounts#update_email",           as: :email
      patch  "communications", to: "accounts#update_communications", as: :communications
      post   "notifications", to: "accounts#create_notification",    as: :notifications
      delete "notifications/:id", to: "accounts#destroy_notification", as: :notification
    end
  end
end
