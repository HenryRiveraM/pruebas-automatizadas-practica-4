require 'securerandom'
require_relative 'base_page'

# Modal de registro (Sign up).
class SignupPage < BasePage
  MODAL = '#signInModal'.freeze
  USER_FIELD = 'sign-username'.freeze
  PASSWORD_FIELD = 'sign-password'.freeze
  SUBMIT_BUTTON = 'Sign up'.freeze

  def open_modal
    find('#signin2').click
  end

  # Envía el formulario y devuelve el texto de la alerta que muestra la aplicación.
  def submit_with_alert(user, password)
    within MODAL do
      fill_in USER_FIELD, with: user
      fill_in PASSWORD_FIELD, with: password
      aceptando_alerta { click_button SUBMIT_BUTTON, exact: true }
    end
  end

  # Usuario y contraseña aleatorios: cada corrida registra una cuenta distinta.
  def submit_new_user
    submit_with_alert("qa_#{SecureRandom.hex(6)}", SecureRandom.hex(10))
  end
end
