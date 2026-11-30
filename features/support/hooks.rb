After do
  # Close Chrome before Capybara resets the session for the next scenario.
  Capybara.current_session.driver.quit
end
