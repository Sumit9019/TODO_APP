Rails.application.routes.draw do
  devise_for :users
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :accounts  # Make sure this is at the top

  resources :todo_items
  root to: 'todo_items#index'

  # Catch-all route for invalid URLs
  match "*path", to: "application#page_not_found", via: :all
end
