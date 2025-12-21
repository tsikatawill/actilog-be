Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "application#home"

  namespace :api do
    namespace :v1 do
      resources :profile, only: %i[index show update]
      resources :activities do
        delete "images/:image_id", to: "activities#destroy_image", on: :member
        delete "images", to: "activities#destroy_all_images", on: :member
      end

      namespace :auth do
        post "login",  to: "sessions#create"
        delete "logout", to: "sessions#destroy"
      end
    end
  end
end
