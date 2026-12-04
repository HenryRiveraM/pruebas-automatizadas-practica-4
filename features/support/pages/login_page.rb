require 'securerandom'
require_relative 'base_page'
require_relative '../test_data'
require_relative '../test_user'

# Modal de inicio de sesión y estado de la sesión en la barra superior.
class LoginPage < BasePage
  MODAL = '#logInModal'.freeze
  USER_FIELD = 'loginusername'.freeze
  PASSWORD_FIELD = 'loginpassword'.freeze
  SUBMIT_BUTTON = 'Log in'.freeze

  def open_modal
    find('#login2').click
  end

  def submit_with(user, password)
    within MODAL do
      fill_in USER_FIELD, with: user
      fill_in PASSWORD_FIELD, with: password
      click_button SUBMIT_BUTTON
    end
  end

  # Envía credenciales inválidas y devuelve el texto de la alerta que devuelve la app.
  def submit_with_alert(user, password)
    within MODAL do
      fill_in USER_FIELD, with: user
      fill_in PASSWORD_FIELD, with: password
      aceptando_alerta do
        click_button SUBMIT_BUTTON
      end
    end
  end

  def submit_correct_credentials
    asegurar_cuenta
    submit_with(TestUser.user, TestUser.password)
  end

  def submit_wrong_password
    asegurar_cuenta
    submit_with_alert(TestUser.user, TestData::CLAVE_INCORRECTA)
  end

  # Registra la cuenta de prueba (Sign up) en una sesión de Chrome aparte, para no
  # tocar el formulario que el escenario ya tenga abierto. Solo ocurre una vez por
  # corrida y solo si no se definieron DEMOBLAZE_USER y DEMOBLAZE_PASSWORD.
  def asegurar_cuenta
    TestUser.ensure_registered! { |user, password| registrar(user, password) }
  end

  def submit_unknown_user
    submit_with_alert("usuario-inexistente-#{SecureRandom.hex(8)}", 'clave-de-prueba')
  end

  def has_welcome?(greeting, user, link)
    has_css?('#nameofuser', exact_text: "#{greeting} #{user}") && has_link?(link, exact: true)
  end

  def has_no_welcome?
    has_no_css?('#nameofuser')
  end

  # El formulario está completo y ambos campos llegan limpios, sin datos precargados.
  # find_field busca por id/nombre, igual que has_field?; find lo interpretaría como CSS.
  def has_form_fields?
    within MODAL do
      tiene_usuario = has_field?(USER_FIELD, type: 'text')
      tiene_clave = has_field?(PASSWORD_FIELD, type: 'password')
      tiene_boton = has_button?(SUBMIT_BUTTON, exact: true)
      usuario_vacio = tiene_usuario && find_field(USER_FIELD).value.strip.empty?
      clave_vacia = tiene_clave && find_field(PASSWORD_FIELD).value.strip.empty?

      tiene_usuario && tiene_clave && tiene_boton && usuario_vacio && clave_vacia
    end
  end

  def logout
    click_link('Log out', exact: true)
  end

  def reload_page
    refresh
  end

  def has_signup_option?
    has_link?('Sign up', exact: true)
  end

  def has_login_link?
    has_link?('Log in', exact: true)
  end

  def has_no_logout_link?
    has_no_link?('Log out', exact: true)
  end

  private

  def registrar(user, password)
    Capybara.using_session(:registro) do
      begin
        visit '/index.html'
        find('#signin2').click
        mensaje = nil
        within '#signInModal' do
          fill_in 'sign-username', with: user
          fill_in 'sign-password', with: password
          mensaje = aceptando_alerta { click_button 'Sign up', exact: true }
        end
        return if mensaje == 'Sign up successful.'

        raise "No se pudo registrar la cuenta de prueba: #{mensaje.inspect}"
      ensure
        Capybara.current_session.quit
      end
    end
  end
end
