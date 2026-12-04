Dado('que abro la página de inicio de Demoblaze') do
  home_page.visit_home
end

Entonces('veo las categorías {string}, {string} y {string}') do |phones, laptops, monitors|
  expect(home_page).to have_categories(phones, laptops, monitors)
end

Cuando('(que )selecciono la categoría {string}') do |category|
  home_page.select_category(category)
end

Entonces('(que )veo {string} en la lista de productos') do |product|
  expect(home_page).to have_product(product)
end

Entonces('no veo {string} en la lista de productos') do |product|
  expect(home_page).to have_no_product(product)
end

Cuando('(que )abro {string} desde la lista de productos') do |product|
  home_page.open_product(product)
end

Entonces('veo {string} como nombre del producto') do |product|
  expect(home_page).to have_product_name(product)
end

Entonces('veo {string} como precio del producto') do |price|
  expect(home_page).to have_price(price)
end

Cuando('pulso el botón {string} del catálogo') do |button|
  home_page.press_catalog_button(button)
end

Cuando('regreso a Home') do
  home_page.go_home
end

Dado('(que )veo {string} como precio de {string} en el catálogo') do |price, product|
  TestData.verificar_precio(product, price)
  expect(home_page).to have_card_price(product, price)
end

Cuando('abro el catálogo desde {string}') do |enlace|
  home_page.visit_from_header(enlace)
end

Entonces('veo la descripción y la imagen del producto') do
  expect(home_page).to have_description_and_image
end
