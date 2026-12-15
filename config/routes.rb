Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :gift_card_sales, only: %i[new create] do
    get :success, on: :collection
  end

  root "gift_card_sales#new"

  scope "accounts", as: :accounts do
    get "/",         to: "accounts#show",      as: :root
    get "messaging", to: "accounts#messaging", as: :messaging
  end
end
