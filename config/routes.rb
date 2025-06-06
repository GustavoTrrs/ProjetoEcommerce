Rails.application.routes.draw do
  devise_for :users, 
             path: '',
             path_names: {
               sign_in: 'login',
               sign_out: 'logout'
             },
             controllers: {
               sessions: 'users/sessions'
             }

  # Rota de verificação de saúde da aplicação
  get "up" => "rails/health#show", as: :rails_health_check

  # Rotas para produtos
  resources :products

  # Rota raiz (você pode mudar depois)
  # root "posts#index"
end
