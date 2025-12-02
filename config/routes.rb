Rails.application.routes.draw do
  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check

  # Devise authentication routes
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }

  # Root route - redirects based on authentication
  root to: 'home#index'

  # Products routes (protected - requires authentication)
  resources :products

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
end