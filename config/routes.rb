Rails.application.routes.draw do
  resources :usuarios

  resources :produtos # controller de produtos
  get "up" => "rails/health#show", as: :rails_health_check

end
