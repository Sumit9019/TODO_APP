Rails.application.routes.draw do
  devise_for :users
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :accounts  # Make sure this is at the top
  
   resources :todo_items
   root to: 'todo_items#index'

  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
 end
