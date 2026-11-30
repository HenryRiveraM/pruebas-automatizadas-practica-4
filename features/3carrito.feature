# language: es
@smoke
Característica: Carrito de compras de Demoblaze

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  Escenario: Agregar un teléfono al carrito
    Cuando abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Entonces veo "Samsung galaxy s6" en el carrito
    Y el total del carrito es "360"

  Escenario: Eliminar el único producto del carrito
    Dado que abro "Samsung galaxy s6" desde la lista de productos
    Y agrego el producto al carrito
    Y abro el carrito
    Y veo "Samsung galaxy s6" en el carrito
    Cuando elimino "Samsung galaxy s6" del carrito
    Entonces el carrito queda vacío
