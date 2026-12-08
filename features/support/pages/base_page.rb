# Clase base de todos los Page Objects: aporta únicamente el DSL de Capybara.
# Siguiendo el patrón Page Object (Martin Fowler), las aserciones viven en los
# step definitions y nunca dentro de los Page Objects.
class BasePage
  include Capybara::DSL

  def reload_page
    refresh
  end

  def go_back
    page.go_back
  end

  private

  # Acepta la alerta que la aplicación abra al ejecutar el bloque y devuelve su texto.
  def aceptando_alerta(pattern = nil, &block)
    accept_alert(pattern, &block)
  end

  # Pulsa un botón de un modal de Bootstrap esperando antes a que terminen sus
  # animaciones, para no perder el clic mientras el modal todavía se mueve.
  def pulsar_tras_animacion(modal, boton)
    within modal do
      find_button(boton, exact: true)
      evaluate_async_script(<<~JS, modal)
        const selector = arguments[0];
        const done = arguments[arguments.length - 1];
        const el = document.querySelector(selector);
        const animations = el ? el.getAnimations({ subtree: true }) : [];
        Promise.allSettled(animations.map(a => a.finished)).then(() => done(true));
      JS
      click_button(boton, exact: true)
    end
  end
end
