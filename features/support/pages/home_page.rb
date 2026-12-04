require_relative 'base_page'

# Catalogo principal: categorias, lista de productos y ficha de producto
class HomePage < BasePage
  CATEGORIES = '.list-group'.freeze
  PRODUCT_LIST = '#tbodyid'.freeze
  PRODUCT_CARD = '#tbodyid .card'.freeze

  def visit_home
    visit '/index.html'
  end

  def visit_from_header(link_text)
    click_link(link_text, id: 'nava')
  end

  def go_home
    click_link('Home', href: 'index.html')
  end

  def has_categories?(*names)
    within CATEGORIES do
      names.all? { |name| has_link?(name, exact: true) }
    end
  end

  def select_category(name)
    within CATEGORIES do
      click_link(name, exact: true)
    end
  end

  def has_product?(name)
    within PRODUCT_LIST do
      has_link?(name, exact: true)
    end
  end

  def has_no_product?(name)
    within PRODUCT_LIST do
      has_no_link?(name, exact: true)
    end
  end

  def open_product(name)
    within PRODUCT_LIST do
      click_link(name, exact: true)
    end
  end

  def product_name
    find('.name').text
  end

  def has_product_name?(name)
    has_css?('.name', exact_text: name)
  end

  def has_price?(price)
    has_css?('.price-container', text: /\A#{Regexp.escape(price)}\s*\*includes tax\z/)
  end

  def has_card_price?(product, price)
    card = find(PRODUCT_CARD, text: product)
    card.has_css?('h5', exact_text: price)
  end

  def press_catalog_button(button)
    click_button(button, exact: true)
  end

  def has_description_and_image?
    has_css?('#more-information p', text: /\S/) && has_css?('#imgp img[src]')
  end

  # Agrega el producto que se esta viendo en la ficha y acepta la alerta
  def add_to_cart_from_detail
    aceptando_alerta(/\AProduct added\.?\z/) do
      click_link('Add to cart', exact: true)
    end
  end

  # Recorre el catalogo y agrega cada producto indicado
  def add_products_to_cart(*products)
    products.each do |product|
      visit_home
      open_product(product)
      add_to_cart_from_detail
    end
  end

  # Agrega un producto desde el catalogo y acepta la alerta de confirmacion
  def add_to_cart(product)
    visit_home
    open_product(product)
    add_to_cart_from_detail
  end
end
