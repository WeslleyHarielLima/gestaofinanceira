Rails.application.routes.draw do
  resources :transacoes, controller: "transacaos"
  resources :contas, controller: "conta"
  resources :categorias, controller: "categoria"
  devise_for :usuarios
  resources :frequencias, controller: "frequencia"
  resources :tipo_categorias, controller: "tipo_categoria"
  resources :tipo_contas, controller: "tipo_conta"
  resources :status_transacoes, controller: "status_transacaos"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
