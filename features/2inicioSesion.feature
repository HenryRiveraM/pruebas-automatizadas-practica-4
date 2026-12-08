# language: es
@smoke @inicio_sesion
Característica: Inicio y cierre de sesión en Demoblaze
  Como usuario registrado de Demoblaze
  Quiero iniciar sesión, mantener mi sesión activa y cerrarla de forma segura
  Para acceder a mi cuenta y evitar accesos no autorizados

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  @SM-02
  Escenario: Mostrar el formulario de inicio de sesión
    Cuando abro el formulario de inicio de sesión
    Entonces veo los campos de usuario y contraseña del formulario

  @SM-02
  Escenario: Iniciar sesión con credenciales válidas
    Cuando abro el formulario de inicio de sesión
    E inicio sesión con el usuario registrado "qa_equipo_demoblaze_ucb"
    Entonces veo el saludo "Welcome qa_equipo_demoblaze_ucb" y el enlace "Log out"

  @SM-02
  Esquema del escenario: Rechazar inicio de sesión con credenciales inválidas o incompletas
    Dado que abro el formulario de inicio de sesión
    Cuando envío el formulario con usuario "<usuario>" y contraseña "<clave>"
    Entonces aparece la alerta "<alerta>"
    Y veo "Log in" y no veo "Log out" ni el saludo

    Ejemplos:
      | usuario                  | clave                           | alerta                                 |
      | qa_equipo_demoblaze_ucb  | clave-incorrecta-para-la-prueba | Wrong password.                        |
      | usuario_inexistente_qa99 | clave-de-prueba                 | User does not exist.                   |
      |                          | clave-de-prueba                 | Please fill out Username and Password. |
      | qa_equipo_demoblaze_ucb  |                                 | Please fill out Username and Password. |
      |                          |                                 | Please fill out Username and Password. |

  @SM-02
  Escenario: Recuperar el acceso tras corregir la contraseña
    Dado que abro el formulario de inicio de sesión
    Y envío el formulario con usuario "qa_equipo_demoblaze_ucb" y contraseña "clave-incorrecta-para-la-prueba"
    Y aparece la alerta "Wrong password."
    Cuando inicio sesión con el usuario registrado "qa_equipo_demoblaze_ucb"
    Entonces veo el saludo "Welcome qa_equipo_demoblaze_ucb" y el enlace "Log out"

  @SM-02
  Escenario: Mantener la sesión al navegar al carrito
    Dado que abro el formulario de inicio de sesión
    E inicio sesión con el usuario registrado "qa_equipo_demoblaze_ucb"
    Y veo el saludo "Welcome qa_equipo_demoblaze_ucb" y el enlace "Log out"
    Cuando abro el carrito
    Entonces veo el título de productos del carrito
    Y veo el saludo "Welcome qa_equipo_demoblaze_ucb" y el enlace "Log out"

  @SM-08
  Escenario: Volver a mostrar el menú de visitante inmediatamente al cerrar sesión
    Dado que abro el formulario de inicio de sesión
    E inicio sesión con el usuario registrado "qa_equipo_demoblaze_ucb"
    Y veo el saludo "Welcome qa_equipo_demoblaze_ucb" y el enlace "Log out"
    Cuando cierro mi sesión
    Entonces veo "Log in" y no veo "Log out" ni el saludo
    Y veo la opción de registro

  @SM-08
  Escenario: Cerrar sesión y seguir como visitante después de recargar
    Dado que abro el formulario de inicio de sesión
    E inicio sesión con el usuario registrado "qa_equipo_demoblaze_ucb"
    Y veo el saludo "Welcome qa_equipo_demoblaze_ucb" y el enlace "Log out"
    Cuando cierro mi sesión
    Y recargo la página
    Entonces veo "Log in" y no veo "Log out" ni el saludo
    Y veo la opción de registro
