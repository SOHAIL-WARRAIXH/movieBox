Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health check on the master key
  # config/routes.rb
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "home#index"
  
  resources :movies, only: [:index, :show] do
    member do
      get :play
    end
    collection do
      get :search
    end
  end
end
