# Acceso cómodo a los Page Objects y al estado que van dejando los steps.
module WorldPages
  def home_page;    @home_page    ||= HomePage.new;    end
  def product_page; @product_page ||= ProductPage.new; end
  def login_page;   @login_page   ||= LoginPage.new;   end
  def cart_page;    @cart_page    ||= CartPage.new;    end
  def order_page;   @order_page   ||= OrderPage.new;   end
  def signup_page;  @signup_page  ||= SignupPage.new;  end
  def contact_page; @contact_page ||= ContactPage.new; end
  def about_page;   @about_page   ||= AboutPage.new;   end

  # Texto de la alerta capturada por el último paso (inicio de sesión, registro, compra o contacto).
  attr_accessor :ultima_alerta

  # Título y detalle de la confirmación de compra, guardados al aceptarla.
  def confirmacion_compra
    @confirmacion_compra ||= {}
  end

  attr_writer :confirmacion_compra
end
