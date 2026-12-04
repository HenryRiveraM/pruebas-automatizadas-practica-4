require 'fileutils'

# Capturas por escenario, evidencia por paso y resumen de la corrida completa.
module SuiteEvidence
  ROOT = File.expand_path('../..', __dir__) # raíz del proyecto
  SCREENSHOTS_DIR = File.join(ROOT, 'reports', 'screenshots').freeze
  EVIDENCE_DIR = File.join(ROOT, 'reports', 'evidence').freeze
  SUMMARY_FILE = File.join(ROOT, 'reports', 'resumen.txt').freeze

  class << self
    attr_accessor :started_at, :results, :step_number, :feature_dir, :scenario_slug, :scenario_dir, :browser_used

    def enabled?
      ENV['EVIDENCE'] == '1'
    end

    # Nombre de carpeta legible y seguro para Windows a partir del título del escenario.
    def slugify(text)
      text.to_s.downcase.gsub(/[^a-z0-9]+/, '_').gsub(/\A_+|_+\z/, '')[0, 60]
    end

    def feature_dir_for(scenario)
      File.basename(scenario.location.file, '.feature')
    end
  end
end

# Arranque y cierre de la corrida: prepara las carpetas y publica el total.
BeforeAll do
  FileUtils.mkdir_p(SuiteEvidence::SCREENSHOTS_DIR)
  FileUtils.mkdir_p(SuiteEvidence::EVIDENCE_DIR)
  SuiteEvidence.started_at = Time.now
  SuiteEvidence.results = Hash.new(0)
  puts "== Inicio de la ejecución: #{SuiteEvidence.started_at.strftime('%H:%M:%S')} =="
end

AfterAll do
  elapsed = SuiteEvidence.started_at ? (Time.now - SuiteEvidence.started_at).round(1) : 0
  total = SuiteEvidence.results.values.sum
  resumen = SuiteEvidence.results.map { |estado, n| "#{estado}: #{n}" }.join(' | ')

  linea = "== Fin de la ejecución. #{total} escenarios (#{resumen}) en #{elapsed} s =="
  puts linea

  begin
    FileUtils.mkdir_p(File.dirname(SuiteEvidence::SUMMARY_FILE))
    File.write(SuiteEvidence::SUMMARY_FILE, [
      "Suite Demoblaze - #{SuiteEvidence.started_at&.strftime('%Y-%m-%d %H:%M:%S')}",
      linea,
      "Capturas: #{SuiteEvidence::SCREENSHOTS_DIR}",
      "Evidencia por paso: #{SuiteEvidence::EVIDENCE_DIR}",
      ''
    ].join("\n"))
    puts "== Resumen guardado en reports/resumen.txt =="
  rescue StandardError => e
    warn "No se pudo escribir el resumen: #{e.message}"
  end
end

# Por escenario: reserva la carpeta donde caerán sus imágenes.
Before do |scenario|
  @scenario_started_at = Time.now
  @step_number = 0

  SuiteEvidence.feature_dir = SuiteEvidence.feature_dir_for(scenario)
  SuiteEvidence.scenario_slug = SuiteEvidence.slugify(scenario.name)
  SuiteEvidence.step_number = 0
  SuiteEvidence.browser_used = false
  SuiteEvidence.scenario_dir = File.join(
    SuiteEvidence::SCREENSHOTS_DIR,
    SuiteEvidence.feature_dir,
    "#{format('%03d', scenario.location.line)}_#{SuiteEvidence.scenario_slug}"
  )
  FileUtils.mkdir_p(SuiteEvidence.scenario_dir)
end

# Cuenta de prueba: se registra (una vez por corrida) antes de los escenarios que la usan.
# Sin DEMOBLAZE_USER / DEMOBLAZE_PASSWORD, se crea una cuenta aleatoria con Sign up.
Before('@inicio_sesion or @SM-09') do
  login_page.asegurar_cuenta
end

# Escenarios de hallazgos conocidos: describen el comportamiento correcto y fallan mientras
# el defecto exista. Se omiten en la corrida normal y se ejecutan con -p bugs (BUGS=1).
Before('@bug_conocido') do
  skip_this_scenario unless ENV['BUGS'] == '1'
end

# Se ejecuta también cuando el escenario falla o queda omitido, y hace tres cosas:
# guarda la captura final y la adjunta al reporte, imprime estado y duración,
# y apaga Chrome para que el escenario siguiente no herede nada del anterior.
After do |scenario|
  estado = scenario.status.to_s.upcase
  SuiteEvidence.results[estado] += 1

  captura = File.join(
    SuiteEvidence.scenario_dir || SuiteEvidence::SCREENSHOTS_DIR,
    format('%s_%s_%s.png', SuiteEvidence.scenario_slug || 'escenario', estado, Time.now.strftime('%H%M%S'))
  )

  begin
    # Solo captura si el escenario llegó a ejecutar algún paso (y por tanto a abrir Chrome);
    # si no, `page` arrancaría un navegador solo para fotografiar una página en blanco.
    if SuiteEvidence.browser_used
      page.save_screenshot(captura)
      attach(captura, 'image/png') # aparece dentro del reporte HTML
    end
  rescue StandardError => e
    warn "Fallo al tomar la captura del escenario: #{e.message}"
  end

  duracion = @scenario_started_at ? (Time.now - @scenario_started_at).round(1) : 0
  puts "   [#{estado}] #{scenario.name} - #{duracion} s"

  # Session#quit es API pública: cierra Chrome y, si no se había abierto, no arranca uno.
  # Capybara crea un driver nuevo la próxima vez que el siguiente escenario use `page`.
  begin
    Capybara.current_session.quit
  rescue StandardError
    nil # el navegador ya estaba cerrado
  end
end

# Evidencia paso a paso. Solo con EVIDENCE=1, invocado como: -p evidence
AfterStep do
  SuiteEvidence.browser_used = true
  @step_number = (@step_number || 0) + 1
  next unless SuiteEvidence.enabled?

  begin
    dir = SuiteEvidence.scenario_dir || SuiteEvidence::EVIDENCE_DIR
    FileUtils.mkdir_p(dir)
    page.save_screenshot(File.join(dir, format('paso_%02d.png', @step_number)))
  rescue StandardError => e
    warn "Fallo al guardar la evidencia del paso: #{e.message}"
  end
end
