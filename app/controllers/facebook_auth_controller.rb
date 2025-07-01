require "net/http"

class FacebookAuthController < ApplicationController
def facebook
  @user = User.from_omniauth(request.env["omniauth.auth"])

  if @user.persisted?
    sign_in_and_redirect @user, event: :authentication
  else
    render json: { error: "Não foi possível autenticar o usuário." }, status: :unauthorized
  end
end
end
