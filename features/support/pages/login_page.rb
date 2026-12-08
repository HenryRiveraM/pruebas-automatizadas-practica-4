require_relative 'base_page'
require_relative 'signup_page'
require_relative '../test_data'
require_relative '../test_user'

# Modal de inicio de sesión y estado de la sesión en la barra superior.
class LoginPage < BasePage
  MODAL = '#logInModal'.freeze
  USER_FIELD = 'loginusername'.freeze
  PASSWORD_FIELD = 'loginpassword'.freeze
  SUBMIT_BUTTON = 'Log in'.freeze
  WELCOME_LABEL = '#nameofuser'.freeze
  LOGIN_LINK_ID = '#login2'.freeze

  def open_modal
    find(LOGIN_LINK_ID).click
  end

  def submit_with(user, password)
    within MODAL do
      fill_in USER_FIELD, with: user
      fill_in PASSWORD_FIELD, with: password
      click_button SUBMIT_BUTTON
    end
  end

  # Envía credenciales y devuelve el texto de la alerta que devuelve la app.
  def submit_with_alert(user, password)
    within MODAL do
      fill_in USER_FIELD, with: user
      fill_in PASSWORD_FIELD, with: password
      aceptando_alerta do
        click_button SUBMIT_BUTTON
      end
    end
  end

  def submit_correct_credentials(user = TestUser.user)
    submit_with(user, TestUser.password)
  end

  def submit_wrong_password(user = TestUser.user)
    submit_with_alert(user, TestData::CLAVE_INCORRECTA)
  end

  # Asegura que la cuenta de prueba del equipo exista en Demoblaze (una vez por corrida).
  # Si ya fue registrada previamente, Demoblaze devuelve "This user already exist." y se reutiliza.
  def asegurar_cuenta
    TestUser.ensure_registered! { |user, password| registrar(user, password) }
  end

  def has_welcome_message?(expected_text, link = 'Log out')
    has_css?(WELCOME_LABEL, exact_text: expected_text) && has_link?(link, exact: true)
  end

  def has_no_welcome?
    has_no_css?(WELCOME_LABEL)
  end

  # El formulario está completo y ambos campos llegan limpios, sin datos precargados.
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

  def has_signup_option?
    has_link?('Sign up', exact: true)
  end

  def has_login_link?(text = 'Log in')
    has_link?(text, exact: true)
  end

  def has_no_logout_link?(text = 'Log out')
    has_no_link?(text, exact: true)
  end

  private

  def registrar(user, password)
    visit '/index.html'
    signup = SignupPage.new
    signup.open_modal
    mensaje = signup.submit_with_alert(user, password)
    validos = ['Sign up successful.', 'This user already exist.']
    raise "No se pudo preparar la cuenta de prueba #{user.inspect}: #{mensaje.inspect}" unless validos.include?(mensaje)
  ensure
    # Cierra este Chrome: el escenario abrirá uno limpio al visitar la página de inicio.
    Capybara.current_session.quit
  end
end
