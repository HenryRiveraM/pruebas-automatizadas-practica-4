# language: es
Característica: Hallazgos exploratorios pendientes de corregir
  Como miembro del equipo de calidad
  Quiero verificar automáticamente los hallazgos detectados durante las pruebas exploratorias
  Para confirmar cuando los defectos del sitio sean corregidos

  # Cada escenario describe el comportamiento esperado. Si fallan, el defecto sigue presente.
  # Llevan @bug_conocido: se omiten en las corridas normales y solo se ejecutan con:
  #   bundle exec cucumber -p bugs

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  @SM-07 @E50 @bug_conocido
  Escenario: No permitir hacer un pedido con el carrito vacío
    Dado que abro el carrito
    Y el carrito queda vacío
    Cuando abro el formulario "Place Order"
    Entonces el formulario de compra se oculta

  @SM-04 @E48 @bug_conocido
  Escenario: La descripción del iPhone no contradice la capacidad de su nombre
    Dado que selecciono la categoría "Phones"
    Cuando abro "Iphone 6 32gb" desde la lista de productos
    Entonces la descripción no contradice la capacidad indicada en "Iphone 6 32gb"

  @SM-04 @E49 @bug_conocido
  Escenario: La descripción del monitor no contradice el tamaño de su nombre
    Dado que selecciono la categoría "Monitors"
    Cuando abro "Apple monitor 24" desde la lista de productos
    Entonces la descripción no contradice el tamaño en pulgadas indicado en "Apple monitor 24"

  @SM-08 @inicio_sesion @E52 @bug_conocido
  Escenario: No restaurar la sesión al volver con Atrás tras cerrar sesión
    Dado que abro el formulario de inicio de sesión
    E inicio sesión con el usuario registrado "qa_equipo_demoblaze_ucb"
    Y veo el saludo "Welcome qa_equipo_demoblaze_ucb" y el enlace "Log out"
    Y abro el carrito
    Y veo el título de productos del carrito
    Y cierro mi sesión
    Y veo "Log in" y no veo "Log out" ni el saludo
    Cuando regreso con el botón Atrás del navegador
    Entonces veo "Log in" y no veo "Log out" ni el saludo
