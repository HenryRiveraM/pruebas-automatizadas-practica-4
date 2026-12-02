# Demoblaze Smoke Test

Suite de 30 casos BDD en español. Cucumber ejecuta los pasos escritos en Ruby y Capybara maneja Chrome mediante Selenium.

| Área | Escenarios |
| --- | ---: |
| Catálogo, filtros y ficha de producto | 14 |
| Inicio, persistencia y cierre de sesión | 8 |
| Agregar y gestionar productos del carrito | 6 |
| Compra y cancelación | 2 |
| **Total** | **30** |

## Relación con Trello

| Tarjeta | Cobertura del avance |
| --- | --- |
| SM-01 · Home | Carga del catálogo, regreso a Home y paginación con Next |
| SM-02 · Log in | Formulario, acceso válido, contraseña incorrecta, campos vacíos y sesión al navegar |
| SM-03 · Categories | Filtros y cambios entre categorías |
| SM-04 · Product Details | Nombre, precio, descripción e imagen de productos |
| SM-05 · Add to cart | Agregar productos de las tres categorías |
| SM-06 · Cart | Precios por fila, suma, eliminación y recálculo |
| SM-07 · Place Order | Confirmación de compra con datos ficticios y cancelación |
| SM-08 · Log out | Cierre de sesión y comprobación tras recargar |

Cada fila de `Ejemplos` se ejecuta como un caso independiente. El avance conserva como observaciones exploratorias el comportamiento de `Previous` y de **Atrás** tras cerrar sesión.

## Preparar el entorno

Usa Ruby 3.4 o superior, Bundler, Google Chrome y conexión a internet. Selenium Manager obtiene el ChromeDriver compatible si hace falta.

Desde la raíz del proyecto, instala las dependencias.

```sh
bundle install
```

## Ejecutar los 30 casos

Usa una cuenta existente de DemoBlaze. En zsh, el segundo comando solicita la contraseña sin mostrarla en pantalla. Chrome se abre durante la ejecución.

```zsh
read 'DEMOBLAZE_USER?Usuario de Demoblaze: '
read -s 'DEMOBLAZE_PASSWORD?Contraseña de Demoblaze: '
echo
DEMOBLAZE_USER="$DEMOBLAZE_USER" DEMOBLAZE_PASSWORD="$DEMOBLAZE_PASSWORD" bundle exec cucumber --publish-quiet
unset DEMOBLAZE_USER DEMOBLAZE_PASSWORD
```

Para generar un reporte HTML de los 30 casos sin abrir una ventana, crea la carpeta con `mkdir -p reports`, antepone `HEADLESS=1` al comando que ejecuta Cucumber y añade `--format pretty --format html --out reports/smoke.html`. Abre `reports/smoke.html` al terminar.

## Ejecutar los 26 casos sin credenciales

```sh
bundle exec cucumber --tags @smoke --publish-quiet
```

Para ejecutar solo los ocho casos de sesión, usa el comando con credenciales y añade `--tags @inicio_sesion`.
