Rails.application.routes.draw do
  # Checkout routes
  get "/checkout", to: "orders#new"
  post "/checkout", to: "orders#create"

  # Devise routes
  devise_for :users
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)

  # Public product pages
  resources :products, only: [:index, :show]

  # Cart routes
  resource :cart, only: [:show] do
    post "add/:product_id", to: "carts#add", as: "add_to"
    delete "remove/:product_id", to: "carts#remove", as: "remove_from"
  end

  # ✅ Add this to support order_path(order)
  resources :orders, only: [:show]

  # Homepage
  root to: "products#index"
end
