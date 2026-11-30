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
