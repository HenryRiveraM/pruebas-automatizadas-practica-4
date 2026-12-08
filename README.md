# Demoblaze Smoke Test — Automatización BDD + Page Object Model

![BDD](https://img.shields.io/badge/BDD-Cucumber-green)
![Gherkin](https://img.shields.io/badge/Gherkin-Feature%20Files-orange)
![POM](https://img.shields.io/badge/Pattern-Page%20Object%20Model-blueviolet)
![Ruby](https://img.shields.io/badge/Ruby-3.4%2B-red)
![Cucumber](https://img.shields.io/badge/Cucumber-12-green)
![Capybara](https://img.shields.io/badge/Capybara-3.40-blue)
![Selenium](https://img.shields.io/badge/Selenium-WebDriver-brightgreen)
![Git](https://img.shields.io/badge/Git-Version%20Control-orange)

Suite de **80 escenarios BDD en español** (76 escenarios activos de Smoke Test + 4 hallazgos exploratorios `@bug_conocido`) sobre [Demoblaze](https://www.demoblaze.com), implementada con **Cucumber, Ruby, Capybara, Selenium WebDriver** y el patrón **Page Object Model (POM)**.

**Equipo:** Isabella Montes · Henry Rivera · Lucas Rodriguez

| Área | Archivo `.feature` | Escenarios |
| --- | --- | ---: |
| Catálogo, filtros y ficha de producto | `1demoblaze.feature` | 29 |
| Inicio, persistencia y cierre de sesión | `2inicioSesion.feature` | 11 |
| Agregar y gestionar productos del carrito | `3carrito.feature` | 16 |
| Compra y cancelación (flujo base) | `4compra.feature` | 2 |
| Variantes de compra y validaciones | `5variantesCompra.feature` | 9 |
| Registro de usuarios | `6registro.feature` | 5 |
| Contacto e información (About us) | `7contacto.feature` | 4 |
| Hallazgos exploratorios (`@bug_conocido`) | `8hallazgos.feature` | 4 |
| **Total** | **8 features** | **80** |

## Criterios para la selección del Smoke Test

Los casos automatizados fueron seleccionados aplicando los cuatro criterios de automatización vistos en clase:

| Criterio | Aplicación en Demoblaze | Cobertura (Trello) |
| --- | --- | --- |
| **Criticality** (Criticidad / alto riesgo) | Flujos críticos del negocio: acceso al catálogo, inicio/cierre de sesión, carrito y confirmación de compra con cálculo correcto de montos. | `@SM-01`, `@SM-02`, `@SM-05`, `@SM-06`, `@SM-07`, `@SM-08` |
| **Repetitiveness** (Repetitividad) | Validaciones que deben ejecutarse en cada despliegue: filtros por categoría, transiciones entre categorías, alertas de campos vacíos y validaciones de login/registro. | `@SM-02`, `@SM-03`, `@SM-07`, `@SM-09` |
| **Tedious** (Tedioso manualmente) | Comparar precios entre tarjetas del catálogo, ficha de producto y filas del carrito para múltiples artículos, además de probar todas las combinaciones de campos vacíos. | `@SM-04`, `@SM-05`, `@SM-06`, `@SM-07`, `@SM-09` |
| **Time Consuming** (Alto consumo de tiempo) | Recorrer flujos completos de extremo a extremo (navegar → filtrar → abrir ficha → agregar varios productos → validar tabla → comprar → verificar carrito vacío) y validar persistencia tras recargas. | `@SM-01`, `@SM-06`, `@SM-07`, `@SM-08`, `@SM-10` |

## Relación con Trello

| Tarjeta | Cobertura automatizada |
| --- | --- |
| SM-01 · Home | Carga del catálogo, menú de categorías (DataTable), paginación con `Next` y `Previous`, apertura de ficha desde segunda página y regreso a `Home` |
| SM-02 · Log in | Formulario, acceso válido con usuario explícito, `Scenario Outline` unificado de credenciales inválidas/vacías, recuperación tras error y sesión al navegar |
| SM-03 · Categories | `Scenario Outline` unificado de filtros por categoría y las 6 transiciones posibles entre `Phones`, `Laptops` y `Monitors` |
| SM-04 · Product Details | `Scenario Outline` con nombre, precio, descripción e imagen y comparación de precios catálogo vs. ficha (contra `TestData`) |
| SM-05 · Add to cart | Agregar productos de las tres categorías al carrito |
| SM-06 · Cart | Precios por fila en la tabla HTML, combinaciones de productos, recálculo al eliminar, duplicados y persistencia al recargar o navegar |
| SM-07 · Place Order | Total en el formulario, compras con DataTable y datos ficticios, validación de campos obligatorios y cancelación |
| SM-08 · Log out | Cierre de sesión inmediato, comprobación tras recargar y hallazgo de no restauración al volver con **Atrás** (`@E52` en `@bug_conocido`) |
| SM-09 · Sign up | Registro nuevo, rechazo de usuario existente explícito y validación de campos obligatorios vacíos |
| SM-10 · Contact / About us | Envío de contacto mediante DataTable, cierre de modal, visualización y cierre del video *About us* |

## Mejoras técnicas realizadas (Entrega Final — Opción B)

1. **Descripciones BDD completas:** Todos los 8 archivos `.feature` incluyen su historia de usuario en formato `Como ... / Quiero ... / Para ...`.
2. **Unificación de escenarios y eliminación de duplicados:**
   - En `1demoblaze.feature`, los filtros individuales, cambios de categoría y comprobaciones de ficha/precio se unificaron en `Esquema del escenario` (`Scenario Outline`) sin perder ningún caso.
   - En `2inicioSesion.feature`, los 5 casos de credenciales inválidas o incompletas se unificaron en un único `Esquema del escenario`.
3. **Validaciones precisas con usuario explícito:** Los escenarios de sesión y registro duplicado nombran explícitamente la cuenta `qa_equipo_demoblaze_ucb` y validan el saludo exacto `"Welcome qa_equipo_demoblaze_ucb"` y los textos de enlace `"Log in"` / `"Log out"`.
4. **Uso de DataTables expresivas y patrón Given-When-Then estricto:** Se incorporaron tablas de datos en pasos de `1demoblaze.feature`, `4compra.feature` y `7contacto.feature`, se corrigió el patrón G-W-T en `3carrito.feature` y se movieron códigos internos (`@E48`, `@E49`, `@E50`, `@E52`) a etiquetas.
5. **Patrón Page Object Model (Martin Fowler + Selenium POM):**
   - Separación por página/componente real de la AUT: `HomePage` (`index.html`) separada de `ProductPage` (`prod.html`), más `LoginPage`, `CartPage`, `OrderPage`, `SignupPage`, `ContactPage` y `AboutPage`.
   - `BasePage` provee únicamente el DSL de Capybara y utilidades comunes (`reload_page`, `go_back`, `aceptando_alerta`, `pulsar_tras_animacion`) **sin incluir aserciones** (`RSpec::Matchers` permanece exclusivamente en los `step_definitions`).
   - Cero selectores CSS ni llamadas directas a `page` en los archivos `step_definitions`.

## Instalación y ejecución

```sh
bundle install        # requiere Ruby 3.4+ y Google Chrome (Selenium Manager descarga ChromeDriver)
bundle exec cucumber -p smoke
```

### Cuenta de prueba

- **Por defecto:** los escenarios de sesión utilizan la cuenta explícita `qa_equipo_demoblaze_ucb`. El hook `Before('@inicio_sesion or @SM-09')` garantiza una vez por corrida que la cuenta esté registrada en Demoblaze (si ya existe, la reutiliza).
- **Cuenta personalizada (opcional):** define `DEMOBLAZE_USER` y `DEMOBLAZE_PASSWORD` antes de ejecutar si deseas usar otra cuenta.

### Ejecutar por tarjeta de Trello

Todos los escenarios llevan una etiqueta `@SM-01` … `@SM-10`:

```sh
bundle exec cucumber --tags @SM-03
bundle exec cucumber --tags "@SM-02 or @SM-08" -p reporte
```

### Perfiles de ejecución (`cucumber.yml`)

| Perfil | Qué hace |
| --- | --- |
| *(sin perfil)* | Los 80 escenarios (los 4 `@bug_conocido` se omiten automáticamente) |
| `-p smoke` | Los **76 escenarios `@smoke`** (cubre SM-01 a SM-10) |
| `-p sesion` | Solo los escenarios `@inicio_sesion` (11 activos + `@E52` omitido) |
| `-p headless` | Ejecuta Chrome sin ventana visible (`HEADLESS=1`) |
| `-p evidence` | Guarda captura después de cada paso (`EVIDENCE=1`) |
| `-p reporte` | Genera reporte HTML con capturas adjuntas en `reports/suite.html` |
| `-p bugs` | Ejecuta los **4 escenarios `@bug_conocido`** (`@E48`, `@E49`, `@E50`, `@E52`): describen el comportamiento esperado y fallan mientras el defecto exista |

Los perfiles se pueden combinar:

```sh
bundle exec cucumber -p smoke -p headless -p reporte
```

## Estructura del proyecto (Page Object Model)

```text
cucumber.yml                     Perfiles de ejecución
features/
  *.feature                      8 features (80 escenarios BDD en español)
  step_definitions/              6 archivos de pasos: solo lógica de prueba y aserciones (0 selectores)
  support/
    env.rb                       Configuración de Capybara + Chrome (normal y headless)
    hooks.rb                     BeforeAll, Before (global y por tags), After, AfterStep, AfterAll
    test_data.rb                 Oráculo de precios y datos de compra (independientes de la UI)
    test_user.rb                 Gestión de cuenta de prueba explícita (qa_equipo_demoblaze_ucb)
    world_pages.rb               Inyección de instancias de Page Objects en el World de Cucumber
    pages/
      base_page.rb               Clase base POM (DSL Capybara, alertas y esperas de animación; sin aserciones)
      home_page.rb               Catálogo (index.html): categorías, tarjetas y paginación
      product_page.rb            Ficha de producto (prod.html): nombre, precio, descripción, imagen y Add to cart
      login_page.rb              Modal de login y barra de estado de sesión
      cart_page.rb               Tabla del carrito (#tbodyid tr/td), totales y borrado de filas
      order_page.rb              Modal Place Order, validación de total y confirmación SweetAlert
      signup_page.rb             Modal de registro (Sign up)
      contact_page.rb            Modal de contacto
      about_page.rb              Modal About us con reproductor de video
```

## Capturas y evidencia

- `After` guarda una captura al finalizar **cada** escenario en `reports/screenshots/<feature>/` y la adjunta al reporte HTML (`reports/suite.html`).
- `AfterStep` con `-p evidence` guarda `paso_01.png`, `paso_02.png`, … por paso.
- `AfterAll` imprime el resumen en consola y lo escribe en `reports/resumen.txt`.
- La carpeta `reports/` está en `.gitignore` para no versionar artefactos generados.

## Oráculo de datos (`features/support/test_data.rb`)

Los precios esperados se mantienen fuera de la UI para evitar falsos positivos:

- Samsung galaxy s6 → `$360` · Sony vaio i5 → `$790` · Apple monitor 24 → `$400`
- Nokia lumia 1520 → `$820` · Sony xperia z5 → `$320` · HTC One M9 → `$700`
- ASUS Full HD → `$230` · Samsung galaxy s7 → `$800` · Nexus 6 → `$650`

## Lenguajes y tecnologías

- **Ruby 3.4+** · **Cucumber 12** · **Capybara 3.40** · **Selenium WebDriver 4** · **RSpec Expectations** · **Git**
