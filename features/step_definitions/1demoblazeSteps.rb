Dado('que abro la página de inicio de Demoblaze') do
  visit '/index.html'
end

Entonces('veo las categorías {string}, {string} y {string}') do |phones, laptops, monitors|
  within '.list-group' do
    [phones, laptops, monitors].each do |category|
      expect(page).to have_link(category, exact: true)
    end
  end
end

Cuando('(que )selecciono la categoría {string}') do |category|
  within '.list-group' do
    click_link(category, exact: true)
  end
end

Entonces('(que )veo {string} en la lista de productos') do |product|
  within '#tbodyid' do
    expect(page).to have_link(product, exact: true)
  end
end

Entonces('no veo {string} en la lista de productos') do |product|
  within '#tbodyid' do
    expect(page).to have_no_link(product, exact: true)
  end
end

Cuando('(que )abro {string} desde la lista de productos') do |product|
  within '#tbodyid' do
    click_link(product, exact: true)
  end
end

Entonces('veo {string} como nombre del producto') do |product|
  expect(page).to have_css('.name', exact_text: product)
end

Entonces('veo {string} como precio del producto') do |price|
  expected_price = /\A#{Regexp.escape(price)}\s*\*includes tax\z/
  expect(page).to have_css('.price-container', text: expected_price)
end

Cuando('pulso el botón {string} del catálogo') do |button|
  click_button(button, exact: true)
end

Cuando('regreso a Home') do
  click_link('Home', href: 'index.html')
end

Dado('(que )veo {string} como precio de {string} en el catálogo') do |price, product|
  card = find('#tbodyid .card', text: product)
  expect(card).to have_css('h5', exact_text: price)
end

Cuando('abro el catálogo desde {string}') do |enlace|
  click_link(enlace, id: 'nava')
end

Entonces('veo la descripción y la imagen del producto') do
  expect(page).to have_css('#more-information p', text: /\S/)
  expect(page).to have_css('#imgp img[src]')
end
