require_relative 'base_page'
require_relative '../test_data'

# Formulario de compra (Place Order) y su confirmación.
class OrderPage < BasePage
  MODAL = '#orderModal'.freeze
  SWEET_ALERT = '.sweet-alert.visible'.freeze
  NAME_FIELD = 'name'.freeze
  CARD_FIELD = 'card'.freeze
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
    fill(TestData::COMPRA[:nombre], TestData::COMPRA[:tarjeta])
    submit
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

  # Espera a que terminen las transiciones del modal antes de pulsar, para no
  # perder el clic cuando la animación todavía está en curso.
  def close_form(button)
    within MODAL do
      find_button(button, exact: true)
      evaluate_async_script(<<~JS)
        const done = arguments[0];
        const modal = document.querySelector('#orderModal');
        const transitions = modal.getAnimations({ subtree: true });
        Promise.allSettled(transitions.map(t => t.finished)).then(() => done(true));
      JS
      click_button(button, exact: true)
    end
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
      has_css?('#totalm', exact_text: "Total: #{total_value}")
    end
  end
end
