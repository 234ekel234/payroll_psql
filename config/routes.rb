Rails.application.routes.draw do
  # Employees routes
  resources :employees do
    # Employee-specific timesheets
    member do
      get :my_timesheets
    end

    # Nested timesheets for creating/viewing by employee
    resources :timesheets, only: [:index, :new, :create]
  end

  # Top-level timesheets (global view & management)
  resources :timesheets, only: [:index, :show, :edit, :update, :destroy] do
    collection do
      post :import_google
    end
  end

  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check

  # API namespace
  namespace :api do
    namespace :v1 do
      post 'timesheets/import_google', to: 'timesheets#import_google'
    end
  end

  # Root path (optional)
  # root "posts#index"
end
