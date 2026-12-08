# language: es
@smoke
Característica: Carrito de compras de Demoblaze
  Como comprador
  Quiero agregar, consultar y eliminar productos de mi carrito de compras
  Para revisar los artículos seleccionados y verificar el monto total antes de pagar

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  @SM-05
  Escenario: Agregar un teléfono al carrito
    Cuando abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Entonces veo "Samsung galaxy s6" en el carrito
    Y el total del carrito es "360"

  @SM-06
  Escenario: Eliminar el único producto del carrito
    Dado que abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Y veo "Samsung galaxy s6" en el carrito
    Cuando elimino "Samsung galaxy s6" del carrito
    Entonces el carrito queda vacío

  @SM-05
  Esquema del escenario: Agregar al carrito un producto de la categoría elegida
    Dado que selecciono la categoría "<categoria>"
    Cuando abro "<producto>" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Entonces veo "<producto>" con precio "<precio>" en el carrito
    Y el total del carrito es "<precio>"

    Ejemplos:
      | categoria | producto         | precio |
      | Laptops   | Sony vaio i5     | 790    |
      | Monitors  | Apple monitor 24 | 400    |

  
  @SM-06
  Escenario: Sumar los precios de varios productos mediante una tabla
    Cuando agrego los siguientes productos al carrito:
      | producto          | precio |
      | Samsung galaxy s6 | 360    |
      | Sony vaio i5      | 790    |
    Y abro el carrito
    Entonces veo los siguientes productos en el carrito:
      | producto          | precio |
      | Samsung galaxy s6 | 360    |
      | Sony vaio i5      | 790    |
    Y el total del carrito es "1150"


  @SM-06
  Escenario: Recalcular el total cuando se elimina un producto
    Dado que agrego "Samsung galaxy s6" y "Sony vaio i5" al carrito
    Y abro el carrito
    Y el total del carrito es "1150"
    Cuando elimino "Samsung galaxy s6" del carrito
    Entonces veo "Sony vaio i5" con precio "790" en el carrito
    Y no veo "Samsung galaxy s6" en el carrito
    Y el total del carrito es "790"

  @SM-05
  Esquema del escenario: Confirmar que el producto seleccionado se agrega al carrito
    Dado que selecciono la categoría "<categoria>"
    Y abro "<producto>" desde la lista de productos
    Cuando agrego el producto al carrito
    Y abro el carrito
    Entonces veo "<producto>" con precio "<precio>" en el carrito
    Y el total del carrito es "<precio>"

    Ejemplos:
      | categoria | producto         | precio |
      | Phones    | Nokia lumia 1520 | 820    |
      | Phones    | Sony xperia z5   | 320    |
      | Monitors  | ASUS Full HD     | 230    |

  @SM-06
  Esquema del escenario: Conservar ambos productos y sumar sus precios
    Dado que abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y regreso a Home
    Cuando selecciono la categoría "<categoria>"
    Y abro "<producto>" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Entonces veo "Samsung galaxy s6" con precio "360" en el carrito
    Y veo "<producto>" con precio "<precio>" en el carrito
    Y el total del carrito es "<total>"

    Ejemplos:
      | categoria | producto         | precio | total |
      | Phones    | Nokia lumia 1520 | 820    | 1180  |
      | Monitors  | Apple monitor 24 | 400    | 760   |
      | Monitors  | ASUS Full HD     | 230    | 590   |

  @SM-06
  Escenario: Conservar el carrito al recargar
    Dado que agrego "Samsung galaxy s6" y "Sony vaio i5" al carrito
    Y abro el carrito
    Y el total del carrito es "1150"
    Cuando recargo la página
    Entonces veo "Samsung galaxy s6" con precio "360" en el carrito
    Y veo "Sony vaio i5" con precio "790" en el carrito
    Y el total del carrito es "1150"

  @SM-06
  Escenario: Conservar el carrito al navegar a Home y regresar
    Dado que agrego "Samsung galaxy s6" y "Sony vaio i5" al carrito
    Y abro el carrito
    Y el total del carrito es "1150"
    Cuando regreso a Home
    Y veo "Samsung galaxy s6" en la lista de productos
    Y abro el carrito
    Entonces veo "Samsung galaxy s6" con precio "360" en el carrito
    Y veo "Sony vaio i5" con precio "790" en el carrito
    Y el total del carrito es "1150"

  @SM-06
  Escenario: Eliminar un producto y conservar los otros dos
    Dado que agrego "Samsung galaxy s6", "Sony vaio i5" y "Nokia lumia 1520" al carrito
    Y abro el carrito
    Y el total del carrito es "1970"
    Cuando elimino "Sony vaio i5" del carrito
    Entonces veo "Samsung galaxy s6" con precio "360" en el carrito
    Y veo "Nokia lumia 1520" con precio "820" en el carrito
    Y no veo "Sony vaio i5" en el carrito
    Y el total del carrito es "1180"

  @SM-06
  Escenario: Agregar dos veces el mismo producto
    Cuando agrego "Samsung galaxy s6" y "Samsung galaxy s6" al carrito
    Y abro el carrito
    Entonces veo "Samsung galaxy s6" en el carrito
    Y el total del carrito es "720"
