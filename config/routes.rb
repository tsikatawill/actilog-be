Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "application#home"

  namespace :api do
    namespace :v1 do
      namespace :auth do
        resources :sessions, only: %i[create destroy]
      end
    end
  end
end
