# Demoblaze Smoke Test

Suite de 60 casos BDD en español. Cucumber ejecuta los pasos escritos en Ruby y Capybara maneja Chrome mediante Selenium.

| Área | Escenarios |
| --- | ---: |
| Catálogo, filtros y ficha de producto | 24 |
| Inicio, persistencia y cierre de sesión | 11 |
| Agregar y gestionar productos del carrito | 14 |
| Compra y cancelación | 11 |
| **Total** | **60** |

## Relación con Trello

| Tarjeta | Cobertura del avance |
| --- | --- |
| SM-01 · Home | Carga del catálogo, paginación con Next, apertura de una ficha desde la segunda página y regreso a Home |
| SM-02 · Log in | Formulario, acceso válido, contraseña incorrecta, usuario inexistente, recuperación del acceso, campos vacíos y sesión al navegar |
| SM-03 · Categories | Filtros y cambios en ambos sentidos entre las tres categorías |
| SM-04 · Product Details | Nombre, comparación de precios entre catálogo y ficha, descripción e imagen |
| SM-05 · Add to cart | Agregar productos de las tres categorías |
| SM-06 · Cart | Precios por fila, combinaciones de productos, recálculo y persistencia al recargar o navegar |
| SM-07 · Place Order | Total en el formulario, compras de uno o varios productos, validación de campos obligatorios y cancelación |
| SM-08 · Log out | Cierre de sesión inmediato y comprobación tras recargar |

Cada fila de `Ejemplos` se ejecuta como un caso independiente. El avance conserva como observaciones exploratorias el comportamiento de `Previous` y de **Atrás** tras cerrar sesión.

## Preparar el entorno

Usa Ruby 3.4 o superior, Bundler, Google Chrome y conexión a internet. Selenium Manager obtiene el ChromeDriver compatible si hace falta.

Desde la raíz del proyecto, instala las dependencias.

```sh
bundle install
```

## Ejecutar los 60 casos

Usa una cuenta existente de DemoBlaze. En zsh, el segundo comando solicita la contraseña sin mostrarla en pantalla. Chrome se abre durante la ejecución.

```zsh
read 'DEMOBLAZE_USER?Usuario de Demoblaze: '
read -s 'DEMOBLAZE_PASSWORD?Contraseña de Demoblaze: '
echo
DEMOBLAZE_USER="$DEMOBLAZE_USER" DEMOBLAZE_PASSWORD="$DEMOBLAZE_PASSWORD" bundle exec cucumber --publish-quiet
unset DEMOBLAZE_USER DEMOBLAZE_PASSWORD
```

Para generar un reporte HTML de los 60 casos sin abrir una ventana, crea la carpeta con `mkdir -p reports`, antepone `HEADLESS=1` al comando que ejecuta Cucumber y añade `--format pretty --format html --out reports/smoke.html`. Abre `reports/smoke.html` al terminar.

## Ejecutar los 54 casos sin credenciales

```sh
bundle exec cucumber -p smoke
```

Para ejecutar solo los once casos de sesión, usa el comando con credenciales y añade `-p sesion`.

## Perfiles de ejecución

Los perfiles se definen en `cucumber.yml` y se activan con `-p <nombre>`.

| Perfil | Qué hace |
| --- | --- |
| *(sin perfil)* | Los 60 escenarios (11 necesitan credenciales) |
| `-p smoke` | Los 54 escenarios etiquetados `@smoke`, sin credenciales |
| `-p sesion` | Solo los 11 escenarios `@inicio_sesion` (requieren `DEMOBLAZE_USER` / `DEMOBLAZE_PASSWORD`) |
| `-p headless` | Todo sin abrir ventana de Chrome (`HEADLESS=1`) |
| `-p evidence` | Además guarda una captura después de cada paso (`EVIDENCE=1`) |
| `-p reporte` | Todo con reporte HTML en `reports/suite.html` |

Los perfiles se pueden combinar: `bundle exec cucumber -p smoke -p headless -p reporte`.

## Estructura del proyecto

```
cucumber.yml                     Perfiles de ejecución
features/
  *.feature                      5 features (60 escenarios en español)
  step_definitions/              4 archivos de pasos, delegan en los Page Objects
  support/
    env.rb                       Capybara + Chrome (headless opcional)
    hooks.rb                     BeforeAll/AfterAll, Before/After y AfterStep
    test_data.rb                 Precios y datos ficticios (no se leen de la UI)
    world_pages.rb               Expone los Page Objects a los steps
    pages/
      base_page.rb               Clase base (DSL de Capybara + matchers)
      home_page.rb               Catálogo, categorías y ficha de producto
      login_page.rb              Modal de login y estado de sesión
      cart_page.rb               Tabla del carrito y totales
      order_page.rb              Formulario de compra y confirmación
```

## Capturas y evidencia

- `After` guarda una captura de **cada** escenario en `reports/screenshots/<feature>/<línea>_<escenario>/` y la adjunta al reporte HTML.
- `AfterStep` con `-p evidence` añade `paso_01.png`, `paso_02.png`, … dentro de la misma carpeta.
- `AfterAll` imprime el resumen en consola y lo escribe en `reports/resumen.txt`.
- La carpeta `reports/` está en `.gitignore`: no se versiona.

Para dejar de adjuntar capturas, no uses `-p reporte` ni `-p evidence` con `--format html`; las capturas siempre se guardan en disco pero solo se adjuntan si hay un formatter que las muestre.

## Modo sin ventana (CI)

```sh
bundle exec cucumber -p smoke -p headless -p reporte
```

Abre `reports/suite.html` al terminar.

