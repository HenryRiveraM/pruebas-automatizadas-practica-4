# language: es
@smoke
Característica: Catálogo de productos de Demoblaze
  Como comprador
  Quiero explorar el catálogo
  Para encontrar productos y consultar sus precios

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  Escenario: Ver el catálogo de productos
    Entonces veo las categorías "Phones", "Laptops" y "Monitors"
    Y veo "Samsung galaxy s6" en la lista de productos

  Escenario: Filtrar por laptops
    Y veo "Samsung galaxy s6" en la lista de productos
    Cuando selecciono la categoría "Laptops"
    Entonces veo "Sony vaio i5" en la lista de productos
    Y no veo "Samsung galaxy s6" en la lista de productos

  Escenario: Ver la ficha y el precio de un producto
    Cuando abro "Samsung galaxy s6" desde la lista de productos
    Entonces veo "Samsung galaxy s6" como nombre del producto
    Y veo "$360" como precio del producto
