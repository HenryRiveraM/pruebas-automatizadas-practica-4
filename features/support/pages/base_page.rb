# Clase base de todos los Page Objects: da acceso al DSL de Capybara y a los matchers de RSpec
class BasePage
  include Capybara::DSL
  include RSpec::Matchers

  private

  # Ejecuta un bloque dentro de un modal y devuelve su valor
  def within_modal(id, &block)
    within(id, &block)
  end

  # Acepta la alerta que la aplicacion abra al ejecutar el bloque
  def aceptando_alerta(pattern = nil, &block)
    accept_alert(pattern, &block)
  end
end
