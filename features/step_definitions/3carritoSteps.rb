Cuando('agrego el producto al carrito') do
  accept_alert(/\AProduct added\.?\z/) do
    click_link('Add to cart', exact: true)
  end
end

Cuando('abro el carrito') do
  click_link('Cart', exact: true)
end

Entonces('veo el título de productos del carrito') do
  expect(page).to have_css('h2', exact_text: 'Products')
end

Entonces('veo {string} en el carrito') do |product|
  expect(page).to have_css('#tbodyid td', exact_text: product)
end

Entonces('el total del carrito es {string}') do |total|
  expect(page).to have_css('#totalp', exact_text: total)
end

Cuando('elimino {string} del carrito') do |product|
  row = find('#tbodyid tr', text: product)
  row.click_link('Delete', exact: true)
end

Entonces('el carrito queda vacío') do
  expect(page).to have_no_css('#tbodyid tr')
end

Entonces('veo {string} con precio {string} en el carrito') do |producto, precio|
  fila = find('#tbodyid tr', text: producto)
  expect(fila).to have_css('td', exact_text: precio)
end

Cuando('(que )agrego {string} y {string} al carrito') do |primero, segundo|
  [primero, segundo].each do |producto|
    visit '/index.html'
    within '#tbodyid' do
      click_link(producto, exact: true)
    end
    accept_alert(/\AProduct added\.?\z/) do
      click_link('Add to cart', exact: true)
    end
  end
end

Entonces('no veo {string} en el carrito') do |producto|
  expect(page).to have_no_css('#tbodyid td', exact_text: producto)
end
