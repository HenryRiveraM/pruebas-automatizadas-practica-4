# language: es
@inicio_sesion
Característica: Inicio de sesión en Demoblaze

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  @SM-02
  Escenario: Iniciar sesión con credenciales válidas
    Cuando abro el formulario de inicio de sesión
    Y inicio sesión con mi usuario y contraseña correctos
    Entonces veo "Welcome" seguido de mi nombre de usuario y el enlace "Log out"

  @SM-02
  Escenario: Rechazar una contraseña incorrecta
    Cuando abro el formulario de inicio de sesión
    Y intento iniciar sesión con mi usuario y una contraseña incorrecta
    Entonces aparece la alerta "Wrong password."
    Y veo "Log in" y no veo "Log out" ni el saludo

  @SM-02 @smoke
  Escenario: Mostrar el formulario de inicio de sesión
    Cuando abro el formulario de inicio de sesión
    Entonces veo los campos de usuario y contraseña del formulario

  @SM-02
  Escenario: Mantener la sesión al navegar al carrito
    Dado que abro el formulario de inicio de sesión
    Y inicio sesión con mi usuario y contraseña correctos
    Y veo "Welcome" seguido de mi nombre de usuario y el enlace "Log out"
    Cuando abro el carrito
    Entonces veo el título de productos del carrito
    Y veo "Welcome" seguido de mi nombre de usuario y el enlace "Log out"

  @SM-08
  Escenario: Cerrar sesión y seguir como visitante después de recargar
    Dado que abro el formulario de inicio de sesión
    Y inicio sesión con mi usuario y contraseña correctos
    Y veo "Welcome" seguido de mi nombre de usuario y el enlace "Log out"
    Cuando cierro mi sesión
    Y recargo la página
    Entonces veo "Log in" y no veo "Log out" ni el saludo
    Y veo la opción de registro

  @SM-02 @smoke
  Esquema del escenario: Rechazar campos obligatorios vacíos al iniciar sesión
    Dado que abro el formulario de inicio de sesión
    Cuando envío el formulario con usuario "<usuario>" y contraseña "<clave>"
    Entonces aparece la alerta "Please fill out Username and Password."
    Y veo "Log in" y no veo "Log out" ni el saludo

    Ejemplos:
      | usuario          | clave          |
      |                  | clave-de-prueba |
      | usuario-de-prueba |                |
      |                  |                |

  @SM-02 @smoke
  Escenario: Rechazar el acceso de un usuario inexistente
    Dado que abro el formulario de inicio de sesión
    Cuando envío el formulario con un usuario inexistente
    Entonces aparece la alerta "User does not exist."
    Y veo "Log in" y no veo "Log out" ni el saludo

  @SM-02
  Escenario: Recuperar el acceso tras corregir la contraseña
    Dado que abro el formulario de inicio de sesión
    Y intento iniciar sesión con mi usuario y una contraseña incorrecta
    Y aparece la alerta "Wrong password."
    Cuando inicio sesión con mi usuario y contraseña correctos
    Entonces veo "Welcome" seguido de mi nombre de usuario y el enlace "Log out"

  @SM-08
  Escenario: Volver a mostrar el menú de visitante inmediatamente al cerrar sesión
    Dado que abro el formulario de inicio de sesión
    Y inicio sesión con mi usuario y contraseña correctos
    Y veo "Welcome" seguido de mi nombre de usuario y el enlace "Log out"
    Cuando cierro mi sesión
    Entonces veo "Log in" y no veo "Log out" ni el saludo
    Y veo la opción de registro

  @SM-08
  Escenario: E52 · No restaurar la sesión al volver con Atrás tras cerrar sesión
    Dado que abro el formulario de inicio de sesión
    Y inicio sesión con mi usuario y contraseña correctos
    Y veo "Welcome" seguido de mi nombre de usuario y el enlace "Log out"
    Y abro el carrito
    Y cierro mi sesión
    Cuando regreso con el botón Atrás del navegador
    Entonces veo "Log in" y no veo "Log out" ni el saludo
