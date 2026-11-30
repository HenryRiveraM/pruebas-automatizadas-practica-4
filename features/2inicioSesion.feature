# language: es
@inicio_sesion
Característica: Inicio de sesión en Demoblaze

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze
    Y abro el formulario de inicio de sesión

  Escenario: Iniciar sesión con credenciales válidas
    Cuando inicio sesión con mi usuario y contraseña correctos
    Entonces veo el saludo de bienvenida a mi usuario

  Escenario: Rechazar una contraseña incorrecta
    Cuando intento iniciar sesión con mi usuario y una contraseña incorrecta
    Entonces la tienda me mantiene como visitante

  @smoke
  Escenario: Mostrar el formulario de inicio de sesión
    Entonces veo los campos de usuario y contraseña del formulario

  Escenario: Mantener la sesión al navegar al carrito
    Dado que inicio sesión con mi usuario y contraseña correctos
    Y veo el saludo de bienvenida a mi usuario
    Cuando abro el carrito
    Entonces veo el título de productos del carrito
    Y veo el saludo de bienvenida a mi usuario

  Escenario: Cerrar sesión y seguir como visitante después de recargar
    Dado que inicio sesión con mi usuario y contraseña correctos
    Y veo el saludo de bienvenida a mi usuario
    Cuando cierro mi sesión
    Entonces la tienda me mantiene como visitante
    Cuando recargo la página
    Entonces la tienda me mantiene como visitante
    Y veo la opción de registro
