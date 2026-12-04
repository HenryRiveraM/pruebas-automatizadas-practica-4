# language: es
@smoke
Característica: Catálogo de productos de Demoblaze
  Como comprador
  Quiero explorar el catálogo
  Para encontrar productos y consultar sus precios

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  @SM-01
  Escenario: Ver el catálogo de productos
    Cuando abro el catálogo desde "PRODUCT STORE"
    Entonces veo las categorías "Phones", "Laptops" y "Monitors"
    Y veo "Samsung galaxy s6" en la lista de productos

  @SM-03
  Escenario: Filtrar por laptops
    Dado que veo "Samsung galaxy s6" en la lista de productos
    Cuando selecciono la categoría "Laptops"
    Entonces veo "Sony vaio i5" en la lista de productos
    Y no veo "Samsung galaxy s6" en la lista de productos

  @SM-04
  Escenario: Ver la ficha y el precio de un producto
    Cuando abro "Samsung galaxy s6" desde la lista de productos
    Entonces veo "Samsung galaxy s6" como nombre del producto
    Y veo "$360" como precio del producto

  @SM-03
  Escenario: Filtrar por teléfonos
    Dado que veo "Sony vaio i5" en la lista de productos
    Cuando selecciono la categoría "Phones"
    Entonces no veo "Sony vaio i5" en la lista de productos
    Y veo "Samsung galaxy s6" en la lista de productos

  @SM-03
  Escenario: Filtrar por monitores
    Cuando selecciono la categoría "Monitors"
    Entonces veo "Apple monitor 24" en la lista de productos
    Y no veo "Samsung galaxy s6" en la lista de productos

  @SM-01
  Escenario: Avanzar a la siguiente página del catálogo
    Dado que veo "Samsung galaxy s6" en la lista de productos
    Cuando pulso el botón "Next" del catálogo
    Entonces veo "Apple monitor 24" en la lista de productos
    Y no veo "Samsung galaxy s6" en la lista de productos

  @SM-04
  Escenario: Verificar que el precio del catálogo coincida con el de la ficha
    Dado que veo "$360" como precio de "Samsung galaxy s6" en el catálogo
    Cuando abro "Samsung galaxy s6" desde la lista de productos
    Entonces veo "$360" como precio del producto

  @SM-01
  Escenario: Restablecer el catálogo desde Home
    Dado que selecciono la categoría "Monitors"
    Y veo "Apple monitor 24" en la lista de productos
    Cuando regreso a Home
    Entonces veo "Samsung galaxy s6" en la lista de productos
    Y veo "Sony vaio i5" en la lista de productos

  @SM-03
  Esquema del escenario: Cambiar entre categorías del catálogo
    Dado que selecciono la categoría "<origen>"
    Y veo "<anterior>" en la lista de productos
    Cuando selecciono la categoría "<destino>"
    Entonces veo "<nuevo>" en la lista de productos
    Y no veo "<anterior>" en la lista de productos

    Ejemplos:
      | origen   | anterior          | destino  | nuevo             |
      | Phones   | Samsung galaxy s6 | Laptops  | Sony vaio i5      |
      | Laptops  | Sony vaio i5      | Monitors | Apple monitor 24  |
      | Monitors | Apple monitor 24  | Phones   | Samsung galaxy s6 |

  @SM-04
  Esquema del escenario: Ver el nombre, precio, descripción e imagen de un producto
    Dado que selecciono la categoría "<categoria>"
    Cuando abro "<producto>" desde la lista de productos
    Entonces veo "<producto>" como nombre del producto
    Y veo "<precio>" como precio del producto
    Y veo la descripción y la imagen del producto

    Ejemplos:
      | categoria | producto         | precio |
      | Laptops   | Sony vaio i5     | $790   |
      | Monitors  | Apple monitor 24 | $400   |
      | Phones    | Nokia lumia 1520 | $820   |
      | Phones    | Nexus 6          | $650   |
      | Phones    | HTC One M9       | $700   |
      | Phones    | Sony xperia z5   | $320   |
      | Monitors  | ASUS Full HD     | $230   |

  @SM-01
  Escenario: Abrir un monitor desde la segunda página
    Dado que veo "Samsung galaxy s6" en la lista de productos
    Cuando pulso el botón "Next" del catálogo
    Y abro "Apple monitor 24" desde la lista de productos
    Entonces veo "Apple monitor 24" como nombre del producto
    Y veo "$400" como precio del producto

  @SM-01
  Escenario: Volver al inicio del catálogo desde la segunda página
    Dado que veo "Samsung galaxy s6" en la lista de productos
    Y pulso el botón "Next" del catálogo
    Y veo "Apple monitor 24" en la lista de productos
    Cuando abro el catálogo desde "PRODUCT STORE"
    Entonces veo "Samsung galaxy s6" en la lista de productos
    Y no veo "Apple monitor 24" en la lista de productos

  @SM-03
  Esquema del escenario: Cambiar a otra categoría desde un filtro aplicado
    Dado que veo "Samsung galaxy s6" en la lista de productos
    Y veo "Sony vaio i5" en la lista de productos
    Y selecciono la categoría "<origen>"
    Y veo "<anterior>" en la lista de productos
    Y no veo "<excluido>" en la lista de productos
    Cuando selecciono la categoría "<destino>"
    Entonces veo "<nuevo>" en la lista de productos
    Y no veo "<anterior>" en la lista de productos

    Ejemplos:
      | origen   | anterior          | excluido          | destino  | nuevo             |
      | Phones   | Samsung galaxy s6 | Sony vaio i5      | Monitors | Apple monitor 24  |
      | Laptops  | Sony vaio i5      | Samsung galaxy s6 | Phones   | Samsung galaxy s6 |
      | Monitors | Apple monitor 24  | Samsung galaxy s6 | Laptops  | Sony vaio i5      |

  @SM-04
  Esquema del escenario: Comparar el precio del catálogo con el de la ficha
    Dado que selecciono la categoría "<categoria>"
    Y veo "<precio>" como precio de "<producto>" en el catálogo
    Cuando abro "<producto>" desde la lista de productos
    Entonces veo "<producto>" como nombre del producto
    Y veo "<precio>" como precio del producto

    Ejemplos:
      | categoria | producto          | precio |
      | Phones    | Samsung galaxy s7 | $800   |
      | Phones    | Nexus 6           | $650   |
      | Phones    | HTC One M9        | $700   |
      | Laptops   | Sony vaio i5      | $790   |
      | Monitors  | Apple monitor 24  | $400   |
  #La paginación Previous no restaura correctamente el catálogo anterior.
  @SM-01
  Escenario: Volver a la primera página con el botón Previous
    Dado que veo "Samsung galaxy s7" en la lista de productos
    Y pulso el botón "Next" del catálogo
    Y veo "Apple monitor 24" en la lista de productos
    Cuando pulso el botón "Previous" del catálogo
    Entonces veo "Samsung galaxy s7" en la lista de productos
    Y no veo "Apple monitor 24" en la lista de productos
