Rails.application.routes.draw do
  get "home/index"
  resources :products
  resources :usuarios
  get "up" => "rails/health#show", as: :rails_health_check
  root "home#index"
end
