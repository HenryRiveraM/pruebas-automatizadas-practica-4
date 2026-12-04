Cuando('(que )abro el formulario de registro') do
  signup_page.open_modal
end

Cuando('envío el registro con un usuario nuevo') do
  self.ultima_alerta = signup_page.submit_new_user
end

# Garantiza que la cuenta de prueba exista (la crea si hace falta) y la vuelve a registrar.
Cuando('envío el registro con un usuario que ya existe') do
  login_page.asegurar_cuenta
  self.ultima_alerta = signup_page.submit_with_alert(TestUser.user, TestUser.password)
end

Cuando('envío el registro con usuario {string} y contraseña {string}') do |usuario, clave|
  self.ultima_alerta = signup_page.submit_with_alert(usuario, clave)
end
