Rails.application.routes.draw do
  # Ruta principal - muestra todas las tecnologías
  root "technologies#index"

  # Rutas de autenticación
  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  # Recursos RESTful
  resources :technologies do
    resources :commands, except: [:index]
    collection do
      get :search
    end
  end

  # Ruta global para buscar comandos
  get "search", to: "technologies#search"

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
end
