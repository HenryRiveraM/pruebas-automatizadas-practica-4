require_relative 'base_page'

# Formulario de contacto (enlace Contact de la barra superior).
class ContactPage < BasePage
  MODAL = '#exampleModal'.freeze

  def open_modal
    click_link('Contact', exact: true)
  end

  # Envía el mensaje y devuelve el texto de la alerta de confirmación.
  def send_message(email, name, message)
    within MODAL do
      fill_in 'recipient-email', with: email
      fill_in 'recipient-name', with: name
      fill_in 'message-text', with: message
      aceptando_alerta { click_button 'Send message', exact: true }
    end
  end

  def close(button)
    pulsar_tras_animacion(MODAL, button)
  end

  def visible?
    has_css?(MODAL)
  end

  def hidden?
    has_no_css?(MODAL)
  end
end
