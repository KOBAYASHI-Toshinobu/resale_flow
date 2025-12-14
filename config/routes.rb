Rails.application.routes.draw do
  resources :item_categories do
    resources :item_kinds do
      resource :item_attribute_definition, only: [:show, :edit, :update, :destroy]
    end
  end

  # Note: controllers will use Current.tenant; you may pass subdomain in params or set X-Subdomain header for requests during development.

  # resources :item_kinds, only: [] do
  #   resource :item_attribute_definition, only: [:show, :new, :create, :edit, :update, :destroy]
  # end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
