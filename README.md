# Demoblaze Smoke Test

![BDD](https://img.shields.io/badge/BDD-Cucumber-green)
![Gherkin](https://img.shields.io/badge/Gherkin-Feature%20Files-orange)
![Ruby](https://img.shields.io/badge/Ruby-3.4%2B-red)
![Cucumber](https://img.shields.io/badge/Cucumber-12-green)
![Capybara](https://img.shields.io/badge/Capybara-3.40-blue)
![Selenium](https://img.shields.io/badge/Selenium-WebDriver-brightgreen)
![Git](https://img.shields.io/badge/Git-Version%20Control-orange)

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

## Perfiles de ejecución

Los perfiles se definen en `cucumber.yml` y se activan con `-p <nombre>`:

| Perfil | Qué hace |
| --- | --- |
| *(sin perfil)* | Los 60 escenarios (11 necesitan DEMOBLAZE_USER / DEMOBLAZE_PASSWORD) |
| `-p smoke` | Los 54 escenarios etiquetados `@smoke`, sin credenciales |
| `-p sesion` | Solo los 11 escenarios `@inicio_sesion` (requieren credenciales) |
| `-p headless` | Todo sin abrir ventana de Chrome (`HEADLESS=1`) |
| `-p evidence` | Además guarda una captura después de cada paso (`EVIDENCE=1`) |
| `-p reporte` | Todo con reporte HTML en `reports/suite.html` |

Los perfiles se pueden combinar: `bundle exec cucumber -p smoke -p headless -p reporte`.

### Ejemplos de uso

```sh
# Ejecutar los 54 casos sin credenciales (recomendado)
bundle exec cucumber -p smoke

# Ejecutar solo los 11 casos de sesión (requiere credenciales)
bundle exec cucumber -p sesion -p reporte

# Ejecutar todo sin ventana visible
bundle exec cucumber -p smoke -p headless

# Generar reporte HTML al terminar
bundle exec cucumber -p smoke -p headless -p reporte

# Captura después de cada paso
bundle exec cucumber -p smoke -p evidence
```

## Estructura del proyecto

```
cucumber.yml                     Perfiles de ejecución
features/
  *.feature                      5 features (60 escenarios en español)
  step_definitions/              4 archivos de pasos, delegan en los Page Objects
  support/
    env.rb                       Capybara + Chrome (headless opcional)
    hooks.rb                     BeforeAll/AfterAll, Before/After y AfterStep
    test_data.rb                 Precios y datos de compra (no se leen de la UI)
    world_pages.rb               Expone los Page Objects a los steps
    pages/
      base_page.rb               Clase base (DSL de Capybara + matchers)
      home_page.rb               Catálogo, categorías y ficha de producto
      login_page.rb              Modal de login y estado de sesión
      cart_page.rb               Tabla del carrito y totales
      order_page.rb              Formulario de compra y confirmación
```

## Capturas y evidencia

- `After` guarda una captura de **cada** escenario en `reports/screenshots/<feature>/` y la adjunta al reporte HTML.
- `AfterStep` con `-p evidence` añade `paso_01.png`, `paso_02.png`, … dentro de la misma carpeta.
- `AfterAll` imprime el resumen en consola y lo escribe en `reports/resumen.txt`.
- La carpeta `reports/` está en `.gitignore`: no se versiona.

## Modo sin ventana (CI)

```sh
bundle exec cucumber -p smoke -p headless -p reporte
```

Abre `reports/suite.html` al terminar.

## Page Objects

Los steps **delegan** en los Page Objects, manteniendo el texto Gherkin idéntico:

| Página | Responsabilidad |
| --- | --- |
| `HomePage` | Catálogo, categorías, ficha de producto, `add_to_cart` |
| `LoginPage` | Modal de login, credenciales, alertas, saludo |
| `CartPage` | Tabla del carrito, totales, borrado de filas |
| `OrderPage` | Formulario de compra, confirmación, cierre |

## Datos de prueba

Los precios y datos de compra están definidos en `features/support/test_data.rb` **fuera de la UI**, por lo que si la aplicación mostrara un precio incorrecto, la prueba lo detecta:

- Samsung galaxy s6 → 360
- Sony vaio i5 → 790
- Apple monitor 24 → 400
- Nokia lumia 1520 → 820
- Sony xperia z5 → 320
- HTC One M9 → 700
- ASUS Full HD → 230
- Samsung galaxy s7 → 800
- Nexus 6 → 650

Los datos ficticios para el formulario de compra: nombre: `Comprador de prueba`, tarjeta: `0000000000000000`.

## Lenguajes y tecnologías

- **Ruby 3.4+** - lenguaje de scripting
- **Cucumber 12** - BDD test framework
- **Capybara 3.40** - page objects y navegación
- **Selenium WebDriver** - control de Chrome
- **Git** - control de versiones
