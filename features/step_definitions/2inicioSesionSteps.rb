Cuando('(que )abro el formulario de inicio de sesión') do
  login_page.open_modal
end

Cuando('(que )inicio sesión con el usuario registrado {string}') do |usuario|
  login_page.submit_correct_credentials(usuario)
end

Entonces('veo el saludo {string} y el enlace {string}') do |saludo, enlace|
  expect(login_page).to have_welcome_message(saludo, enlace)
end

Entonces('aparece la alerta {string}') do |mensaje|
  expect(ultima_alerta).to eq(mensaje)
end

Entonces('veo {string} y no veo {string} ni el saludo') do |inicio, cierre|
  expect(login_page).to have_login_link(inicio)
  expect(login_page).to have_no_logout_link(cierre)
  expect(login_page).to have_no_welcome
end

Entonces('veo los campos de usuario y contraseña del formulario') do
  expect(login_page).to have_form_fields
end

Cuando('cierro mi sesión') do
  login_page.logout
end

Cuando('recargo la página') do
  login_page.reload_page
end

Entonces('veo la opción de registro') do
  expect(login_page).to have_signup_option
end

Cuando('envío el formulario con usuario {string} y contraseña {string}') do |usuario, clave|
  self.ultima_alerta = login_page.submit_with_alert(usuario, clave)
end
