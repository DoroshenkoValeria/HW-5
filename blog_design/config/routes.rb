# config/routes.rb
# Rails Blog Routes Configuration

Rails.application.routes.draw do
  # Root route - blog homepage
  root 'pages#home'

  # Blog pages
  get 'home', to: 'pages#home'
  get 'posts', to: 'posts#index'
  get 'posts/:id', to: 'posts#show'
  get 'categories', to: 'categories#index'
  get 'categories/:slug', to: 'categories#show'
  get 'about', to: 'pages#about'
  get 'contact', to: 'pages#contact'

  # API routes for future enhancements
  namespace :api do
    namespace :v1 do
      resources :posts, only: [:index, :show]
      resources :categories, only: [:index, :show]
      resources :subscriptions, only: [:create]
    end
  end
end
