require 'rspec/expectations'
require 'capybara/cucumber'
require 'selenium-webdriver'

World(RSpec::Matchers)

Capybara.run_server = false
Capybara.app_host = 'https://www.demoblaze.com'
Capybara.default_max_wait_time = 15

Capybara.register_driver :chrome_testing do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('--window-size=1440,1000')
  options.add_argument('--headless') if ENV['HEADLESS'] == '1'

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

Capybara.default_driver = :chrome_testing
