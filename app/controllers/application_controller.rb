class ApplicationController < ActionController::API
  include Pundit::Authorization
  include Pagy::Backend

  # Necessário para o Devise funcionar em modo API pura
  respond_to :json

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized
  rescue_from ActiveRecord::RecordNotUnique, with: :record_not_unique

  # Cria uma sessão temporária em memória para evitar o DisabledSessionError
  def session
    @_session ||= {}
  end

  private

  # Pundit usa current_user por padrão — redireciona para o model correto
  def pundit_user
    current_usuario
  end

  def user_not_authorized
    render json: { error: "Não autorizado" }, status: :forbidden
  end

  def record_not_unique
    render json: { error: "Registro duplicado — já existe um registro com esse valor" }, status: :unprocessable_entity
  end
end
