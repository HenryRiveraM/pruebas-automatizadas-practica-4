Cuando('(que )abro el formulario de registro') do
  signup_page.open_modal
end

Cuando('envío el registro con un usuario nuevo') do
  self.ultima_alerta = signup_page.submit_new_user
end

# La cuenta de prueba ya existe: el hook Before de @SM-09 garantiza su registro previo.
Cuando('envío el registro con el usuario existente {string}') do |usuario|
  self.ultima_alerta = signup_page.submit_with_alert(usuario, TestUser.password)
end

Cuando('envío el registro con usuario {string} y contraseña {string}') do |usuario, clave|
  self.ultima_alerta = signup_page.submit_with_alert(usuario, clave)
end
