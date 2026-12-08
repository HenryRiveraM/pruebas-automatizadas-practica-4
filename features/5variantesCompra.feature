# language: es
@smoke @SM-07
Característica: Variantes del proceso de compra
  Como comprador
  Quiero validar distintos escenarios de compra con uno o varios productos y datos incompletos
  Para asegurar que el formulario calcule los totales correctamente y exija los campos obligatorios

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  Esquema del escenario: Rechazar una compra cuando faltan datos obligatorios
    Dado que abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Y el total del carrito es "360"
    Cuando abro el formulario "Place Order"
    E intento comprar con nombre "<nombre>" y tarjeta "<tarjeta>"
    Entonces aparece el aviso de compra "Please fill out Name and Creditcard."
    Y el formulario de compra sigue visible
    Y veo "Samsung galaxy s6" con precio "360" en el carrito

    Ejemplos:
      | nombre              | tarjeta          |
      |                     | 0000000000000000 |
      | Comprador de prueba |                  |
      |                     |                  |

  Esquema del escenario: Comprar un producto de la categoría elegida
    Dado que selecciono la categoría "<categoria>"
    Y abro "<producto>" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Y veo "<producto>" con precio "<precio>" en el carrito
    Cuando abro el formulario "Place Order"
    Y confirmo la compra con datos ficticios
    Y acepto la confirmación de compra y vuelvo al carrito
    Entonces la confirmación muestra "Thank you for your purchase!" con un identificador y un importe de "<precio> USD"
    Y el carrito queda vacío

    Ejemplos:
      | categoria | producto         | precio |
      | Phones    | Nexus 6          | 650    |
      | Laptops   | Sony vaio i5     | 790    |
      | Monitors  | Apple monitor 24 | 400    |

  Escenario: Comprar dos productos en un solo pedido
    Dado que agrego "Samsung galaxy s6" y "Sony vaio i5" al carrito
    Y abro el carrito
    Y el total del carrito es "1150"
    Cuando abro el formulario "Place Order"
    Y confirmo la compra con datos ficticios
    Y acepto la confirmación de compra y vuelvo al carrito
    Entonces la confirmación muestra "Thank you for your purchase!" con un identificador y un importe de "1150 USD"
    Y el carrito queda vacío

  Escenario: Mostrar el total del carrito en el formulario de compra
    Dado que agrego "Samsung galaxy s6" y "Sony vaio i5" al carrito
    Y abro el carrito
    Y el total del carrito es "1150"
    Cuando abro el formulario "Place Order"
    Entonces el formulario de compra sigue visible
    Y el formulario muestra el total "1150"

  Escenario: Cancelar un pedido con dos productos y conservar el total
    Dado que agrego "Samsung galaxy s6" y "Sony vaio i5" al carrito
    Y abro el carrito
    Y el total del carrito es "1150"
    Cuando abro el formulario "Place Order"
    Y cierro el formulario con "Close"
    Entonces el formulario de compra se oculta
    Y veo "Samsung galaxy s6" con precio "360" en el carrito
    Y veo "Sony vaio i5" con precio "790" en el carrito
    Y el total del carrito es "1150"
