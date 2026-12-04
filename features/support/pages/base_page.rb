# Clase base de todos los Page Objects: aporta el DSL de Capybara y los matchers de RSpec.
class BasePage
  include Capybara::DSL
  include RSpec::Matchers

  private

  # Acepta la alerta que la aplicación abra al ejecutar el bloque y devuelve su texto.
  def aceptando_alerta(pattern = nil, &block)
    accept_alert(pattern, &block)
  end
end
