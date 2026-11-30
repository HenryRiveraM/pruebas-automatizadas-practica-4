# Demoblaze Smoke Test

Primer avance del proyecto de automatización. Los escenarios y los textos de sus pasos están en español. Cucumber ejecuta los pasos escritos en Ruby y Capybara maneja Chrome mediante Selenium.

## Escenarios

1. **Ver el catálogo.** Comprueba que se muestran las tres categorías y el Samsung Galaxy S6.
2. **Filtrar por laptops.** Comprueba que aparece la Sony Vaio i5 y que el Samsung Galaxy S6 sale de la lista.
3. **Abrir la ficha de un producto.** Comprueba el nombre y el precio de $360 del Samsung Galaxy S6.

## Ejecución

Usa Ruby 3.4 o superior, Bundler, Google Chrome y conexión a internet. Selenium Manager obtiene el ChromeDriver compatible si hace falta.

Desde la raíz del proyecto, instala las dependencias y ejecuta las pruebas con Chrome visible.

```sh
bundle install
bundle exec cucumber --tags @smoke --publish-quiet
```

Para generar un reporte local sin abrir una ventana de Chrome, ejecuta lo siguiente y luego abre `reports/smoke.html`.

```sh
mkdir -p reports
HEADLESS=1 bundle exec cucumber --tags @smoke --format pretty --format html --out reports/smoke.html --publish-quiet
```

## Pruebas de inicio de sesión

Estas pruebas verifican que una cuenta existente pueda iniciar sesión y que Demoblaze rechace una contraseña incorrecta. Lee tus credenciales desde la terminal. En zsh, la contraseña se captura sin mostrarla en pantalla.

```zsh
read 'DEMOBLAZE_USER?Usuario de Demoblaze: '
read -s 'DEMOBLAZE_PASSWORD?Contraseña de Demoblaze: '
echo
DEMOBLAZE_USER="$DEMOBLAZE_USER" DEMOBLAZE_PASSWORD="$DEMOBLAZE_PASSWORD" bundle exec cucumber --tags @inicio_sesion --publish-quiet
unset DEMOBLAZE_USER DEMOBLAZE_PASSWORD
```

Para ejecutar también el catálogo, cambia la etiqueta del comando a `--tags '@smoke or @inicio_sesion'`.
