# frozen_string_literal: true

Devise.setup do |config|
  # ==> Configuração de Segurança e Mailer
  config.mailer_sender = 'suporte@gestaofinanceira.com'

  # ==> Configuração do ORM
  require 'devise/orm/active_record'

  # ==> Configurações de Autenticação
  config.case_insensitive_keys = [:email]
  config.strip_whitespace_keys = [:email]

  # ==> CONFIGURAÇÕES PARA MODO API (O Pulo do Gato)
  
  # 1. Impede o Devise de tentar salvar o usuário em Cookies/Sessão
  config.skip_session_storage = [:http_auth, :params_auth]

  # 2. Permite que o formato JSON seja aceito e não redirecione para HTML
  config.navigational_formats = ['*/*', :html, :turbo_stream, :json]

  # 3. Status de erro para API (Rails 8+)
  config.responder.error_status = :unprocessable_content
  config.responder.redirect_status = :see_other

  # ==> Configurações de Senha e Validação
  config.stretches = Rails.env.test? ? 1 : 12
  config.reconfirmable = true
  config.password_length = 6..128
  config.email_regexp = /\A[^@\s]+@[^@\s]+\z/

  # ==> Configurações de Logout
  config.sign_out_via = :delete
  config.expire_all_remember_me_on_sign_out = true

  # ==> Configuração de Recuperação de Senha
  config.reset_password_within = 6.hours

  # ==> JWT Configuration
  config.jwt do |jwt|
    jwt.secret = Rails.application.credentials.secret_key_base || 'fallback_secret_for_dev'
    jwt.dispatch_requests = [
      ['POST', %r{^/usuarios/sign_in$}]
    ]
    jwt.revocation_requests = [
      ['DELETE', %r{^/usuarios/sign_out$}]
    ]
    jwt.expiration_time = 24.hours.to_i
  end
end