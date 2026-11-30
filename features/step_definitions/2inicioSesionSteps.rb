Cuando('abro el formulario de inicio de sesión') do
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
    accept_alert('Wrong password.') do
      click_button 'Log in'
    end
  end
end

Entonces('veo el saludo de bienvenida a mi usuario') do
  expect(page).to have_css('#nameofuser', exact_text: "Welcome #{ENV.fetch('DEMOBLAZE_USER')}")
  expect(page).to have_link('Log out', exact: true)
end

Entonces('la tienda me mantiene como visitante') do
  expect(page).to have_css('#login2', exact_text: 'Log in')
  expect(page).to have_no_css('#logout2')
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
