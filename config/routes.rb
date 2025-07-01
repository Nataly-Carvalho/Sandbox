Rails.application.routes.draw do
mount_devise_token_auth_for "User", at: "auth", controllers: {
  omniauth_callbacks: "facebook_auth"
}



  # Recurso de posts
  resources :posts

  # Endpoint de status da aplicação
  get "up" => "rails/health#show", as: :rails_health_check
end
