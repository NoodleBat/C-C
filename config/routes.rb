Rails.application.routes.draw do
resources :users
resources :visitors
resources :sessions, only: [ :new, :create, :destroy ]
resources :microposts

root to: "pages#home"

  get "/reg",  to: "users#new"

  # get "pages/home"get "pages/help"get "pages/about"get "pages/login"get "users/reg"get "pages/regonm"get "pages/regonmc"get "pages/contact"

  get "/home", to: "pages#home"
  get "/help", to: "pages#help"
  get "/about", to: "pages#about"
  get "/login", to: "pages#login"
  get "/reg", to: "users#reg"
  get "/regonm", to: "pages#regonm"
  get "/regonmc", to: "pages#regonmc"
  get "/contact", to: "pages#contact"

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
