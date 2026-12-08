require 'rspec/expectations'
require 'capybara/cucumber'
require 'selenium-webdriver'

# Carga los Page Objects, los datos de prueba y los helpers compartidos por los steps.
require_relative 'test_data'
require_relative 'test_user'
require_relative 'world_pages'
require_relative 'pages/base_page'
require_relative 'pages/home_page'
require_relative 'pages/product_page'
require_relative 'pages/login_page'
require_relative 'pages/cart_page'
require_relative 'pages/order_page'
require_relative 'pages/signup_page'
require_relative 'pages/contact_page'
require_relative 'pages/about_page'

World(RSpec::Matchers)
World(WorldPages)

Capybara.run_server = false
Capybara.app_host = 'https://www.demoblaze.com'
Capybara.default_max_wait_time = 15

# HEADLESS=1 corre sin ventana visible (perfiles -p headless / -p evidence)
HEADLESS = ENV['HEADLESS'] == '1'

Capybara.register_driver :chrome_testing do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('--window-size=1440,1000')
  options.add_argument('--headless=new') if HEADLESS
  # Evita que Chrome pida permisos que rompen los alerts de Demoblaze
  options.add_argument('--disable-notifications')
  options.add_argument('--disable-popup-blocking')
  # Devuelve el control al llegar el DOM, sin esperar imágenes lentas (evita Net::ReadTimeout).
  options.page_load_strategy = 'eager'

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

Capybara.default_driver = :chrome_testing
