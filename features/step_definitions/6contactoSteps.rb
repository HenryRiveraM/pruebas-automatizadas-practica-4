Cuando('abro el formulario de contacto') do
  contact_page.open_modal
end

Cuando('envío el mensaje con correo {string}, nombre {string} y texto {string}') do |correo, nombre, texto|
  self.ultima_alerta = contact_page.send_message(correo, nombre, texto)
end

Cuando('cierro el formulario de contacto con {string}') do |boton|
  contact_page.close(boton)
end

Entonces('el formulario de contacto se oculta') do
  expect(contact_page).to be_hidden
end

Cuando('abro la ventana {string}') do |enlace|
  about_page.open_modal(enlace)
end

Entonces('veo el reproductor de video') do
  expect(about_page).to have_video
end

Cuando('cierro la ventana de video con {string}') do |boton|
  about_page.close(boton)
end

Entonces('la ventana de video se oculta') do
  expect(about_page).to be_hidden
end
