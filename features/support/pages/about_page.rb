require_relative 'base_page'

# Ventana "About us" con el video de presentación.
class AboutPage < BasePage
  MODAL = '#videoModal'.freeze

  def open_modal(link)
    click_link(link, exact: true)
  end

  def has_video?
    within(MODAL) { has_css?('video', visible: :all) }
  end

  def close(button)
    pulsar_tras_animacion(MODAL, button)
  end

  def hidden?
    has_no_css?(MODAL)
  end
end
