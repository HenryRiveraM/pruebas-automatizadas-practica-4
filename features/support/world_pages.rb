# Acceso cómodo a los Page Objects y al estado que van dejando los steps.
module WorldPages
  def home_page;  @home_page  ||= HomePage.new;  end
  def login_page; @login_page ||= LoginPage.new; end
  def cart_page;  @cart_page  ||= CartPage.new;  end
  def order_page; @order_page ||= OrderPage.new; end

  # Texto de la alerta capturada por el último paso (inicio de sesión o compra).
  def ultima_alerta
    @ultima_alerta
  end

  def ultima_alerta=(valor)
    @ultima_alerta = valor
  end

  # Título y detalle de la confirmación de compra, guardados al aceptarla.
  def confirmacion_compra
    @confirmacion_compra ||= {}
  end
end
