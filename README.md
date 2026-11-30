# Demoblaze Smoke Test

Suite de 15 escenarios BDD en español. Cucumber ejecuta los pasos escritos en Ruby y Capybara maneja Chrome mediante Selenium.

| Área | Escenarios |
| --- | ---: |
| Catálogo, filtros y ficha de producto | 8 |
| Inicio, persistencia y cierre de sesión | 5 |
| Agregar y eliminar productos del carrito | 2 |
| **Total** | **15** |

## Preparar el entorno

Usa Ruby 3.4 o superior, Bundler, Google Chrome y conexión a internet. Selenium Manager obtiene el ChromeDriver compatible si hace falta.

Desde la raíz del proyecto, instala las dependencias.

```sh
bundle install
```

## Ejecutar los 15 escenarios

Usa una cuenta existente de DemoBlaze. En zsh, el segundo comando solicita la contraseña sin mostrarla en pantalla. Chrome se abre durante la ejecución.

```zsh
read 'DEMOBLAZE_USER?Usuario de Demoblaze: '
read -s 'DEMOBLAZE_PASSWORD?Contraseña de Demoblaze: '
echo
DEMOBLAZE_USER="$DEMOBLAZE_USER" DEMOBLAZE_PASSWORD="$DEMOBLAZE_PASSWORD" bundle exec cucumber --publish-quiet
unset DEMOBLAZE_USER DEMOBLAZE_PASSWORD
```

Para generar un reporte HTML de los 15 escenarios sin abrir una ventana, crea la carpeta con `mkdir -p reports`, antepone `HEADLESS=1` al comando que ejecuta Cucumber y añade `--format pretty --format html --out reports/smoke.html`. Abre `reports/smoke.html` al terminar.

## Ejecutar los 11 escenarios sin credenciales

```sh
bundle exec cucumber --tags @smoke --publish-quiet
```

Para ejecutar solo los cinco escenarios de sesión, usa el comando con credenciales y añade `--tags @inicio_sesion`.
