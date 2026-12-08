# language: es
@smoke @SM-07
Característica: Compra de productos en Demoblaze
  Como comprador con productos en el carrito
  Quiero confirmar o cancelar un pedido desde el formulario de compra
  Para completar mi compra o volver al carrito sin perder mis productos

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze
    Y abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Y el total del carrito es "360"

  Escenario: Confirmar una compra con datos ficticios
    Cuando abro el formulario "Place Order"
    Y confirmo la compra con los siguientes datos:
      | campo   | valor               |
      | nombre  | Comprador de prueba |
      | tarjeta | 0000000000000000    |
    Y acepto la confirmación de compra y vuelvo al carrito
    Entonces la confirmación muestra "Thank you for your purchase!" con un identificador y un importe de "360 USD"
    Y el carrito queda vacío

  Escenario: Cancelar una compra desde el formulario
    Cuando abro el formulario "Place Order"
    Y cierro el formulario con "Close"
    Entonces el formulario de compra se oculta
    Y veo "Samsung galaxy s6" con precio "360" en el carrito
    Y el total del carrito es "360"
