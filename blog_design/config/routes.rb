Rails.application.routes.draw do
  root "pages#home"

  get "home", to: "pages#home"
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"

  resources :categories, only: [:index, :show]

  resources :posts do
    resources :comments, only: [:create, :destroy]
    resources :likes, only: [:create, :destroy]
  end

  namespace :api do
    namespace :v1 do
      resources :posts, only: [:index, :show]
      resources :categories, only: [:index, :show]
      resources :subscriptions, only: [:create]
    end
  end
end
