require_relative 'base_page'

# Ficha de detalle de un producto (prod.html): nombre, precio, descripción, imagen y agregar al carrito.
class ProductPage < BasePage
  NAME = '.name'.freeze
  PRICE = '.price-container'.freeze
  DESCRIPTION = '#more-information p'.freeze
  IMAGE = '#imgp img'.freeze
  ADD_TO_CART_LINK = 'Add to cart'.freeze

  def has_product_name?(name)
    has_css?(NAME, exact_text: name)
  end

  def has_price?(price)
    has_css?(PRICE, text: /\A#{Regexp.escape(price)}\s*\*includes tax\z/)
  end

  # Exige descripción con texto real e imagen con un `src` efectivamente cargado.
  def has_description_and_image?
    return false unless has_css?(DESCRIPTION, text: /\S/)
    return false unless has_css?("#{IMAGE}[src]")

    !find(IMAGE)[:src].to_s.strip.empty?
  end

  # Texto de la descripción de la ficha (espera a que llegue con contenido real).
  def description_text
    find(DESCRIPTION, text: /\S/).text
  end

  # Añade el producto que se está viendo en la ficha y acepta la alerta de confirmación.
  def add_to_cart
    aceptando_alerta(/\AProduct added\.?\z/) do
      click_link(ADD_TO_CART_LINK, exact: true)
    end
  end
end
