Rails.application.routes.draw do
  devise_for :users

  resources :posts, only: [:index, :create, :edit, :update, :destroy] do
     resources :likes, only: [:create, :destroy]
  end


  resources :likes, only: [:destroy]

  root "posts#index"



end
