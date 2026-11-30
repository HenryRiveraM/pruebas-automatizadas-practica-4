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

Cuando('selecciono la categoría {string}') do |category|
  within '.list-group' do
    click_link(category, exact: true)
  end
end

Entonces('veo {string} en la lista de productos') do |product|
  within '#tbodyid' do
    expect(page).to have_link(product, exact: true)
  end
end

Entonces('no veo {string} en la lista de productos') do |product|
  within '#tbodyid' do
    expect(page).to have_no_link(product, exact: true)
  end
end

Cuando('abro {string} desde la lista de productos') do |product|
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
