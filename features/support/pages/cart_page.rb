require_relative 'base_page'

# Página del carrito: tabla de productos, totales y borrado de filas.
class CartPage < BasePage
  TABLE = '#tbodyid'.freeze
  ROWS = '#tbodyid tr'.freeze
  CELLS = '#tbodyid td'.freeze
  TOTAL = '#totalp'.freeze

  def open
    click_link('Cart', exact: true)
  end

  def visit_cart
    visit '/cart.html'
  end

  # No se llama has_title?: el matcher have_title de Capybara exige un argumento y lo tapa.
  def has_products_heading?
    has_css?('h2', exact_text: 'Products')
  end

  def has_product?(product)
    has_css?(CELLS, exact_text: product)
  end

  def has_no_product?(product)
    has_no_css?(CELLS, exact_text: product)
  end

  def has_product_with_price?(product, price)
    row = find_product_row(product)
    row.has_css?('td', exact_text: price)
  end

  def has_total?(total_value)
    has_css?(TOTAL, exact_text: total_value)
  end

  def delete(product)
    row = find_product_row(product)
    row.click_link('Delete', exact: true)
  end

  # Vacío de verdad: ni filas, ni celdas, ni total visible.
  def empty?
    has_no_css?(ROWS) && has_no_css?(CELLS) && has_no_css?(TOTAL)
  end

  private

  def find_product_row(product)
    xpath = "//tbody[@id='tbodyid']/tr[td[normalize-space(.)=#{xpath_literal(product)}]]"
    find(:xpath, xpath)
  end

  def xpath_literal(value)
    value = value.to_s

    return "'#{value}'" unless value.include?("'")
    return %("#{value}") unless value.include?('"')

    parts = value.split("'")
    "concat(#{parts.map { |part| "'#{part}'" }.join(%q{, "'", })})"
  end
end
