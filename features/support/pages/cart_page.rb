require_relative 'base_page'

# Pagina del carrito: tabla de productos, totales y borrado
class CartPage < BasePage
  TABLE = '#tbodyid'.freeze
  ROWS = '#tbodyid tr'.freeze
  TOTAL = '#totalp'.freeze

  def open
    click_link('Cart', exact: true)
  end

  def visit_cart
    visit '/cart.html'
  end

  def has_title?
    has_css?('h2', exact_text: 'Products')
  end

  def has_product?(product)
    has_css?('#tbodyid td', exact_text: product)
  end

  def has_no_product?(product)
    has_no_css?('#tbodyid td', exact_text: product)
  end

  def has_product_with_price?(product, price)
    row = find(ROWS, text: product)
    row.has_css?('td', exact_text: price)
  end

  def total
    find(TOTAL).text
  end

  def has_total?(total_value)
    has_css?(TOTAL, exact_text: total_value)
  end

  def delete(product)
    row = find(ROWS, text: product)
    row.click_link('Delete', exact: true)
  end

  def empty?
    has_no_css?(ROWS)
  end
end
