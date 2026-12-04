# Demoblaze Smoke Test

![BDD](https://img.shields.io/badge/BDD-Cucumber-green)
![Gherkin](https://img.shields.io/badge/Gherkin-Feature%20Files-orange)
![Ruby](https://img.shields.io/badge/Ruby-3.4%2B-red)
![Cucumber](https://img.shields.io/badge/Cucumber-12-green)
![Capybara](https://img.shields.io/badge/Capybara-3.40-blue)
![Selenium](https://img.shields.io/badge/Selenium-WebDriver-brightgreen)
![Git](https://img.shields.io/badge/Git-Version%20Control-orange)

Suite de 80 casos BDD en español. Cucumber ejecuta los pasos escritos en Ruby y Capybara maneja Chrome mediante Selenium.

| Área | Escenarios |
| --- | ---: |
| Catálogo, filtros y ficha de producto | 31 |
| Inicio, persistencia y cierre de sesión | 12 |
| Registro, contacto e información | 9 |
| Agregar y gestionar productos del carrito | 16 |
| Compra y cancelación | 12 |
| **Total** | **80** |

## Relación con Trello

| Tarjeta | Cobertura del avance |
| --- | --- |
| SM-01 · Home | Carga del catálogo, paginación con Next y Previous, apertura de una ficha desde la segunda página y regreso a Home |
| SM-02 · Log in | Formulario, acceso válido, contraseña incorrecta, usuario inexistente, recuperación del acceso, campos vacíos y sesión al navegar |
| SM-03 · Categories | Filtros y cambios en ambos sentidos entre las tres categorías |
| SM-04 · Product Details | Nombre, comparación de precios entre catálogo y ficha, descripción e imagen |
| SM-05 · Add to cart | Agregar productos de las tres categorías |
| SM-06 · Cart | Precios por fila, combinaciones de productos, recálculo y persistencia al recargar o navegar |
| SM-07 · Place Order | Total en el formulario, compras de uno o varios productos, validación de campos obligatorios y cancelación |
| SM-08 · Log out | Cierre de sesión inmediato, comprobación tras recargar y estado al volver con Atrás (E52) |
| SM-09 · Sign up | Registro nuevo, usuario existente y campos obligatorios vacíos |
| SM-10 · Contact / About us | Envío y cierre del formulario de contacto; apertura y cierre de la ventana con el video |

Cada fila de `Ejemplos` se ejecuta como un caso independiente. El avance conserva como observaciones exploratorias el comportamiento de `Previous` y de **Atrás** tras cerrar sesión.

## Instalación y credenciales

```sh
bundle install        # requiere Ruby 3.4+ y Google Chrome (Selenium Manager descarga el driver)
bundle exec cucumber  # los 80 escenarios
```

Los escenarios de inicio de sesión necesitan una cuenta. Hay dos opciones:

- **No hacer nada (por defecto):** la primera vez que un escenario necesita credenciales, la suite registra una cuenta aleatoria (`qa_xxxxxxxxxxxx`) con *Sign up* en una sesión de Chrome aparte y la reutiliza durante toda la corrida. Se crea una cuenta nueva en cada ejecución.
- **Usar una cuenta propia:** define `DEMOBLAZE_USER` y `DEMOBLAZE_PASSWORD` antes de ejecutar (por ejemplo `DEMOBLAZE_USER=mi_usuario DEMOBLAZE_PASSWORD=mi_clave bundle exec cucumber -p sesion`). Si ambas existen, no se registra nada.

## Ejecutar por tarjeta de Trello

Todos los escenarios llevan una etiqueta `@SM-01` … `@SM-10`:

```sh
bundle exec cucumber --tags @SM-03
bundle exec cucumber --tags "@SM-02 or @SM-08" -p reporte
```

## Perfiles de ejecución

Los perfiles se definen en `cucumber.yml` y se activan con `-p <nombre>`:

| Perfil | Qué hace |
| --- | --- |
| *(sin perfil)* | Los 80 escenarios, sin configurar nada (los 3 `@bug_conocido` se omiten) |
| `-p smoke` | Los 70 escenarios etiquetados `@smoke` |
| `-p sesion` | Solo los 12 escenarios `@inicio_sesion` |
| `-p headless` | Todo sin abrir ventana de Chrome (`HEADLESS=1`) |
| `-p evidence` | Además guarda una captura después de cada paso (`EVIDENCE=1`) |
| `-p reporte` | Todo con reporte HTML en `reports/suite.html` |
| `-p bugs` | Solo los 3 escenarios `@bug_conocido` (E48, E49, E50): describen el comportamiento correcto y fallan mientras el defecto exista |

Los perfiles se pueden combinar: `bundle exec cucumber -p smoke -p headless -p reporte`.

### Ejemplos de uso

```sh
# Ejecutar los 70 casos @smoke (recomendado)
bundle exec cucumber -p smoke

# Ejecutar solo los 12 casos de sesión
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
  *.feature                      8 features (80 escenarios en español)
  step_definitions/              6 archivos de pasos, delegan en los Page Objects
  support/
    env.rb                       Capybara + Chrome (headless opcional)
    hooks.rb                     BeforeAll/AfterAll, Before/After y AfterStep
    test_data.rb                 Precios y datos de compra (no se leen de la UI)
    test_user.rb                 Cuenta de prueba: variables de entorno o registro automático
    world_pages.rb               Expone los Page Objects a los steps
    pages/
      base_page.rb               Clase base (DSL de Capybara + matchers)
      home_page.rb               Catálogo, categorías y ficha de producto
      login_page.rb              Modal de login y estado de sesión
      cart_page.rb               Tabla del carrito y totales
      order_page.rb              Formulario de compra y confirmación
      signup_page.rb             Modal de registro
      contact_page.rb            Formulario de contacto
      about_page.rb              Ventana About us con video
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
| `SignupPage` | Modal de registro y alertas |
| `ContactPage` / `AboutPage` | Formulario de contacto y ventana con el video |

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
