Dado('que abro la página de inicio de Demoblaze') do
  home_page.visit_home
end

Entonces('veo las siguientes categorías en el catálogo:') do |table|
  categorias = table.raw.flatten
  expect(home_page).to have_categories(*categorias)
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
  expect(product_page).to have_product_name(product)
end

Entonces('veo {string} como precio del producto') do |price|
  expect(product_page).to have_price(price)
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
  expect(product_page).to have_description_and_image
end

Cuando('regreso con el botón Atrás del navegador') do
  home_page.go_back
end

Entonces('la descripción no contradice la capacidad indicada en {string}') do |nombre|
  esperadas = nombre.scan(/(\d+)\s*gb/i).flatten
  expect(esperadas).not_to be_empty, "El nombre #{nombre.inspect} no indica una capacidad en GB"

  descritas = product_page.description_text.scan(/(\d+)\s*gb/i).flatten
  expect(descritas - esperadas).to be_empty,
                                   "#{nombre.inspect} indica #{esperadas.join('/')} GB pero la descripción menciona #{descritas.join('/')} GB"
end

Entonces('la descripción no contradice el tamaño en pulgadas indicado en {string}') do |nombre|
  esperada = nombre[/(\d+)\s*\z/, 1]
  expect(esperada).not_to be_nil, "El nombre #{nombre.inspect} no termina en un tamaño"

  descritas = product_page.description_text.scan(/(\d+(?:\.\d+)?)\s*[- ]?(?:inch(?:es)?|"|”|in\b)/i).flatten
  expect(descritas - [esperada]).to be_empty,
                                    "#{nombre.inspect} indica #{esperada} pulgadas pero la descripción menciona #{descritas.join('/')}"
end
