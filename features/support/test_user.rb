require 'securerandom'

# Cuenta usada por los escenarios que inician sesión.
#
# - Si DEMOBLAZE_USER y DEMOBLAZE_PASSWORD están definidas, se usan tal cual.
# - Si no, se genera una cuenta aleatoria y se registra UNA vez por corrida
#   (la primera vez que algún escenario necesita credenciales). Así los 60
#   escenarios corren sin configurar nada.
module TestUser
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

    # Registra la cuenta generada si hace falta. El bloque recibe (usuario, clave)
    # y solo se ejecuta una vez por corrida y solo si las variables no existen.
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
          { user: "qa_#{SecureRandom.hex(6)}", password: SecureRandom.hex(10) }
        end
    end
  end
end
