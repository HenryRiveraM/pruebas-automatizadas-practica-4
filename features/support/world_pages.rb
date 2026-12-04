# Acceso comodo a los Page Objects y al estado que van dejando los steps.
module WorldPages
  def home_page;  @home_page  ||= HomePage.new;  end
  def login_page; @login_page ||= LoginPage.new; end
  def cart_page;  @cart_page  ||= CartPage.new;  end
  def order_page; @order_page ||= OrderPage.new; end

  # Alerta capturada por el ultimo paso (inicio de sesion o compra)
  def ultima_alerta
    @ultima_alerta
  end

  def ultima_alerta=(valor)
    @ultima_alerta = valor
  end

  # Titulo y detalle de la confirmacion de compra
  def confirmacion_compra
    @confirmacion_compra ||= {}
  end
end
