require_relative 'base_page'
require_relative 'product_page'

# Catálogo principal (index.html): categorías del menú lateral, tarjetas y paginación.
class HomePage < BasePage
  CATEGORIES = '.list-group'.freeze
  # Categorías filtrables de verdad: el menú también contiene el título "CATEGORIES",
  # que no es un filtro y por eso queda fuera de esta selección.
  CATEGORY_LINKS = '.list-group a#itemc'.freeze
  PRODUCT_LIST = '#tbodyid'.freeze
  PRODUCT_CARD = '#tbodyid .card'.freeze

  def visit_home
    visit '/index.html'
  end

  # Enlace del logo de la barra superior, que vuelve al catálogo completo.
  def visit_from_header(link_text)
    click_link(link_text, id: 'nava')
  end

  def go_home
    click_link('Home', href: 'index.html')
  end

  # Exige que el menú ofrezca exactamente esas categorías filtrables: ni falta
  # ninguna, ni sobra ninguna otra. Un filtro que aparezca o desaparezca falla aquí.
  def has_categories?(*names)
    visibles = all(CATEGORY_LINKS).map { |link| link.text.strip }
    names.all? { |name| visibles.include?(name) } && (visibles - names).empty?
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

  # Abre un producto desde el catálogo y devuelve su ProductPage (navegación POM).
  def open_product(name)
    within PRODUCT_LIST do
      click_link(name, exact: true)
    end
    ProductPage.new
  end

  # Precio tal como aparece en la tarjeta del catálogo, sin abrir la ficha.
  def has_card_price?(product, price)
    card = find(PRODUCT_CARD, text: product)
    card.has_css?('h5', exact_text: price)
  end

  def press_catalog_button(button)
    click_button(button, exact: true)
  end

  # Recorre el catálogo y agrega cada producto indicado, delegando en ProductPage.
  def add_products_to_cart(*products)
    products.each do |product|
      visit_home
      product_page = open_product(product)
      product_page.add_to_cart
    end
  end
end
