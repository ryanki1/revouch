Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  resources :gift_card_sales, only: %i[new create] do
    get :success, on: :collection
  end

  root "gift_card_sales#new"

  get "accounts", to: "accounts#show", as: :account
end
