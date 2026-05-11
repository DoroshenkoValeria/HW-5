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
end
