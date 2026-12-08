require_relative 'base_page'
require_relative '../test_data'

# Formulario de compra (Place Order) y su confirmación.
class OrderPage < BasePage
  MODAL = '#orderModal'.freeze
  SWEET_ALERT = '.sweet-alert.visible'.freeze
  NAME_FIELD = 'name'.freeze
  CARD_FIELD = 'card'.freeze
  TOTAL_LABEL = '#totalm'.freeze
  PURCHASE_BUTTON = 'Purchase'.freeze

  def open_form(button)
    click_button(button, exact: true)
  end

  def fill(name, card)
    within MODAL do
      fill_in NAME_FIELD, with: name
      fill_in CARD_FIELD, with: card
    end
  end

  def submit
    within MODAL do
      click_button PURCHASE_BUTTON, exact: true
    end
  end

  def submit_with(name, card)
    fill(name, card)
    submit
  end

  # Envía datos inválidos y devuelve el texto de la alerta de validación.
  def submit_with_alert(name, card)
    within MODAL do
      fill_in NAME_FIELD, with: name
      fill_in CARD_FIELD, with: card
      aceptando_alerta do
        click_button PURCHASE_BUTTON, exact: true
      end
    end
  end

  def submit_fake_data
    submit_with(TestData::COMPRA[:nombre], TestData::COMPRA[:tarjeta])
  end

  # Lee el título y el detalle de la confirmación, la descarta y vuelve al carrito.
  def confirm_and_return_to_cart
    data = {}
    within SWEET_ALERT do
      data[:titulo] = find('h2').text
      data[:detalle] = find('p').text
      click_button 'OK', exact: true
    end
    visit '/cart.html'
    data
  end

  # Reutiliza pulsar_tras_animacion de BasePage para esperar transiciones del modal Bootstrap.
  def close_form(button)
    pulsar_tras_animacion(MODAL, button)
  end

  def visible?
    has_css?(MODAL)
  end

  def hidden?
    has_no_css?(MODAL)
  end

  def has_no_confirmation?
    has_no_css?(SWEET_ALERT)
  end

  def has_total?(total_value)
    within MODAL do
      has_css?(TOTAL_LABEL, exact_text: "Total: #{total_value}")
    end
  end
end
