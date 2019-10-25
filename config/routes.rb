Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  devise_for :users
  devise_for :trainers

  resources :clients

  root 'clients#index'

  resources :trainers
  resources :training_session_plans, path: 'plans' do
    resource :notification, only: :create, controller: 'plans/notifications'
  end
  resources :training_sessions, only: :update
  resources :assessments
end
