# language: es
Característica: Hallazgos exploratorios pendientes de corregir
  # Cada escenario describe el comportamiento CORRECTO. Si fallan, el sitio tiene el defecto.
  # Llevan @bug_conocido: se omiten en las corridas normales y solo se ejecutan con
  #   bundle exec cucumber -p bugs
  # El resultado esperado de cada uno debe confirmarse con el equipo (ver diapositiva de hallazgos).

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  @SM-07 @bug_conocido
  Escenario: E50 · No permitir hacer un pedido con el carrito vacío
    Dado que abro el carrito
    Y el carrito queda vacío
    Cuando abro el formulario "Place Order"
    Entonces el formulario de compra se oculta

  @SM-04 @bug_conocido
  Escenario: E48 · La descripción del iPhone no contradice la capacidad de su nombre
    Dado que selecciono la categoría "Phones"
    Cuando abro "Iphone 6 32gb" desde la lista de productos
    Entonces la descripción no contradice la capacidad indicada en "Iphone 6 32gb"

  @SM-04 @bug_conocido
  Escenario: E49 · La descripción del monitor no contradice el tamaño de su nombre
    Dado que selecciono la categoría "Monitors"
    Cuando abro "Apple monitor 24" desde la lista de productos
    Entonces la descripción no contradice el tamaño en pulgadas indicado en "Apple monitor 24"
