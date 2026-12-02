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

Cuando('cierro el formulario con {string}') do |boton|
  within '#orderModal' do
    find_button(boton, exact: true)
    page.evaluate_async_script(<<~JS)
      const done = arguments[0];
      const modal = document.querySelector('#orderModal');
      const transitions = modal.getAnimations({ subtree: true });
      Promise.allSettled(transitions.map(transition => transition.finished)).then(() => done(true));
    JS
    click_button(boton, exact: true)
  end
end

Entonces('el formulario de compra se oculta') do
  expect(page).to have_no_css('#orderModal')
end

Cuando('intento comprar con nombre {string} y tarjeta {string}') do |nombre, tarjeta|
  within '#orderModal' do
    fill_in 'name', with: nombre
    fill_in 'card', with: tarjeta
    @alerta_compra = accept_alert do
      click_button 'Purchase', exact: true
    end
  end
end

Entonces('aparece el aviso de compra {string}') do |mensaje|
  expect(@alerta_compra).to eq(mensaje)
end

Entonces('el formulario de compra sigue visible') do
  expect(page).to have_css('#orderModal')
  expect(page).to have_no_css('.sweet-alert.visible')
end

Entonces('el formulario muestra el total {string}') do |total|
  within '#orderModal' do
    expect(page).to have_css('#totalm', exact_text: "Total: #{total}")
  end
end
