# language: es
@smoke @SM-07
Característica: Compra de productos en Demoblaze

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze
    Y abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Y el total del carrito es "360"

  Escenario: Confirmar una compra con datos ficticios
    Cuando abro el formulario "Place Order"
    Y confirmo la compra con datos ficticios
    Y acepto la confirmación de compra y vuelvo al carrito
    Entonces la confirmación muestra "Thank you for your purchase!" con un identificador y un importe de "360 USD"
    Y el carrito queda vacío
