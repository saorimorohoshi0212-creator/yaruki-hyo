Rails.application.routes.draw do
  root "dashboard#index"

  resources :tasks do
    resources :task_completions, only: [:create, :destroy]
  end
  resources :expenses
  resources :monthly_budgets, only: [:edit, :update]
  resource :score_setting, only: [:edit, :update]

  get "months", to: "months#index"
  get "months/:year_month", to: "months#show", as: :month

  get "up" => "rails/health#show", as: :rails_health_check
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
