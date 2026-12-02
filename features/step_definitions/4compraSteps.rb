Cuando('abro el formulario {string}') do |boton|
  click_button(boton, exact: true)
end

Cuando('confirmo la compra con datos ficticios') do
  within '#orderModal' do
    fill_in 'name', with: 'Comprador de prueba'
    fill_in 'card', with: '0000000000000000'
    click_button 'Purchase', exact: true
  end
end

Cuando('acepto la confirmación de compra y vuelvo al carrito') do
  within '.sweet-alert.visible' do
    @titulo_compra = find('h2').text
    @detalle_compra = find('p').text
    click_button 'OK', exact: true
  end
  visit '/cart.html'
end

Entonces('la confirmación muestra {string} con un identificador y un importe de {string}') do |mensaje, importe|
  expect(@titulo_compra).to eq(mensaje)
  expect(@detalle_compra).to match(/Id:\s*\d+/)
  expect(@detalle_compra).to match(/Amount:\s*#{Regexp.escape(importe)}(?:\s|$)/)
end
