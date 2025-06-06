class Users::SessionsController < Devise::SessionsController
  respond_to :json

  private

  def respond_with(resource, _opts = {})
    render json: {
      message: 'Login realizado com sucesso',
      token: current_token,
      user: {
        id: resource.id,
        email: resource.email,
        role: resource.role
      }
    }, status: :ok
  end

  def respond_to_on_destroy
    jwt_payload = JWT.decode(request.headers['Authorization'].split(' ').last, Rails.application.credentials.devise_jwt_secret_key || 'sua_chave_jwt')[0]
    current_user = User.find(jwt_payload['sub'])
    render json: { message: 'Logout com sucesso' }, status: :ok
  rescue
    render json: { message: 'Token inválido' }, status: :unauthorized
  end

  def current_token
    request.env['warden-jwt_auth.token']
  end
end
