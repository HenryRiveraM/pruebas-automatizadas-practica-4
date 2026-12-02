require 'securerandom'

Cuando('(que )abro el formulario de inicio de sesión') do
  find('#login2').click
end

Cuando('(que )inicio sesión con mi usuario y contraseña correctos') do
  within '#logInModal' do
    fill_in 'loginusername', with: ENV.fetch('DEMOBLAZE_USER')
    fill_in 'loginpassword', with: ENV.fetch('DEMOBLAZE_PASSWORD')
    click_button 'Log in'
  end
end

Cuando('intento iniciar sesión con mi usuario y una contraseña incorrecta') do
  within '#logInModal' do
    fill_in 'loginusername', with: ENV.fetch('DEMOBLAZE_USER')
    fill_in 'loginpassword', with: 'clave-incorrecta-para-la-prueba'
    @alerta_inicio_sesion = accept_alert do
      click_button 'Log in'
    end
  end
end

Entonces('veo {string} seguido de mi nombre de usuario y el enlace {string}') do |saludo, enlace|
  expect(page).to have_css('#nameofuser', exact_text: "#{saludo} #{ENV.fetch('DEMOBLAZE_USER')}")
  expect(page).to have_link(enlace, exact: true)
end

Entonces('aparece la alerta {string}') do |mensaje|
  expect(@alerta_inicio_sesion).to eq(mensaje)
end

Entonces('veo {string} y no veo {string} ni el saludo') do |inicio, cierre|
  expect(page).to have_link(inicio, exact: true)
  expect(page).to have_no_link(cierre, exact: true)
  expect(page).to have_no_css('#nameofuser')
end

Entonces('veo los campos de usuario y contraseña del formulario') do
  within '#logInModal' do
    expect(page).to have_field('loginusername', type: 'text')
    expect(page).to have_field('loginpassword', type: 'password')
    expect(page).to have_button('Log in', exact: true)
  end
end

Cuando('cierro mi sesión') do
  click_link('Log out', exact: true)
end

Cuando('recargo la página') do
  refresh
end

Entonces('veo la opción de registro') do
  expect(page).to have_link('Sign up', exact: true)
end

Cuando('envío el formulario con usuario {string} y contraseña {string}') do |usuario, clave|
  within '#logInModal' do
    fill_in 'loginusername', with: usuario
    fill_in 'loginpassword', with: clave
    @alerta_inicio_sesion = accept_alert do
      click_button 'Log in'
    end
  end
end

Cuando('envío el formulario con un usuario inexistente') do
  within '#logInModal' do
    fill_in 'loginusername', with: "usuario-inexistente-#{SecureRandom.hex(8)}"
    fill_in 'loginpassword', with: 'clave-de-prueba'
    @alerta_inicio_sesion = accept_alert do
      click_button 'Log in'
    end
  end
end
