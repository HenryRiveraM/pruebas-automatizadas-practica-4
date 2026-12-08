Cuando('abro el formulario {string}') do |boton|
  order_page.open_form(boton)
end

Cuando('confirmo la compra con datos ficticios') do
  order_page.submit_fake_data
end

Cuando('confirmo la compra con los siguientes datos:') do |table|
  datos = table.rows_hash
  order_page.submit_with(datos.fetch('nombre'), datos.fetch('tarjeta'))
end

Cuando('acepto la confirmación de compra y vuelvo al carrito') do
  self.confirmacion_compra = order_page.confirm_and_return_to_cart
end

Entonces('la confirmación muestra {string} con un identificador y un importe de {string}') do |mensaje, importe|
  expect(confirmacion_compra[:titulo]).to eq(mensaje)
  expect(confirmacion_compra[:detalle]).to match(/Id:\s*\d+/)
  expect(confirmacion_compra[:detalle]).to match(/Amount:\s*#{Regexp.escape(importe)}(?:\s|$)/)
end

Cuando('cierro el formulario con {string}') do |boton|
  order_page.close_form(boton)
end

Entonces('el formulario de compra se oculta') do
  expect(order_page).to be_hidden
end

Cuando('intento comprar con nombre {string} y tarjeta {string}') do |nombre, tarjeta|
  self.ultima_alerta = order_page.submit_with_alert(nombre, tarjeta)
end

Entonces('aparece el aviso de compra {string}') do |mensaje|
  expect(ultima_alerta).to eq(mensaje)
end

Entonces('el formulario de compra sigue visible') do
  expect(order_page).to be_visible
  expect(order_page).to have_no_confirmation
end

Entonces('el formulario muestra el total {string}') do |total|
  expect(order_page).to have_total(total)
end
