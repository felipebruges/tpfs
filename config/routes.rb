Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users
  devise_for :trainers

  resources :clients

  root 'clients#index'

  resources :trainers
  resources :training_session_plans
  resources :training_sessions, only: :update
  resources :assessments
end
