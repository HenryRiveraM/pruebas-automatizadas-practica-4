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
bundle exec cucumber --tags @smoke --publish-quiet
```

Para ejecutar solo los once casos de sesión, usa el comando con credenciales y añade `--tags @inicio_sesion`.
