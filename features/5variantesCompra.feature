# language: es
@smoke @SM-07
Característica: Variantes del proceso de compra

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  Esquema del escenario: Rechazar una compra cuando faltan datos obligatorios
    Dado que abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Y el total del carrito es "360"
    Cuando abro el formulario "Place Order"
    Y intento comprar con nombre "<nombre>" y tarjeta "<tarjeta>"
    Entonces aparece el aviso de compra "Please fill out Name and Creditcard."
    Y el formulario de compra sigue visible
    Y veo "Samsung galaxy s6" con precio "360" en el carrito

    Ejemplos:
      | nombre              | tarjeta          |
      |                     | 0000000000000000 |
      | Comprador de prueba |                  |
      |                     |                  |
