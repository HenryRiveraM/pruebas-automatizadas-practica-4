# Cuenta de prueba del equipo utilizada por los escenarios de sesión y registro duplicado.
#
# - Por defecto usa la cuenta explícita "qa_equipo_demoblaze_ucb", visible en los archivos
#   Gherkin para que las validaciones ("Welcome qa_equipo_demoblaze_ucb") sean precisas.
# - El hook Before('@inicio_sesion or @SM-09') garantiza que exista en Demoblaze una vez por corrida.
# - Opcionalmente puede sobreescribirse mediante DEMOBLAZE_USER y DEMOBLAZE_PASSWORD.
module TestUser
  DEFAULT_USER = 'qa_equipo_demoblaze_ucb'.freeze
  DEFAULT_PASSWORD = 'QaDemoblaze2026!'.freeze

  class << self
    def provided?
      !ENV['DEMOBLAZE_USER'].to_s.empty? && !ENV['DEMOBLAZE_PASSWORD'].to_s.empty?
    end

    def user
      credentials[:user]
    end

    def password
      credentials[:password]
    end

    # Garantiza que la cuenta esté registrada en Demoblaze (solo una vez por corrida).
    def ensure_registered!
      return if provided? || @registered

      raise @error if @error # ya falló una vez: no repetir el intento en cada escenario

      begin
        yield user, password
        @registered = true
      rescue StandardError => e
        @error = e
        raise
      end
    end

    private

    def credentials
      @credentials ||=
        if provided?
          { user: ENV['DEMOBLAZE_USER'], password: ENV['DEMOBLAZE_PASSWORD'] }
        else
          { user: DEFAULT_USER, password: DEFAULT_PASSWORD }
        end
    end
  end
end
