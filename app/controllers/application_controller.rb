# app/controllers/application_controller.rb
class ApplicationController < ActionController::API
  include Pundit

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def user_not_authorized(exception)
    render json: { error: "Acesso não autorizado: #{exception.policy.class} #{exception.query}" }, status: :forbidden
  end
end

