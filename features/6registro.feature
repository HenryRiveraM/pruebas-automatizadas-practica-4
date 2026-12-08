# language: es
@smoke @SM-09
Característica: Registro de usuarios en Demoblaze
  Como visitante de Demoblaze
  Quiero registrar una cuenta nueva con mis credenciales
  Para poder iniciar sesión y utilizar la tienda como usuario registrado

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze
    Y abro el formulario de registro

  Escenario: Registrar un usuario nuevo
    Cuando envío el registro con un usuario nuevo
    Entonces aparece la alerta "Sign up successful."

  Escenario: Rechazar el registro de un usuario que ya existe
    Cuando envío el registro con el usuario existente "qa_equipo_demoblaze_ucb"
    Entonces aparece la alerta "This user already exist."

  Esquema del escenario: Rechazar un registro con campos obligatorios vacíos
    Cuando envío el registro con usuario "<usuario>" y contraseña "<clave>"
    Entonces aparece la alerta "Please fill out Username and Password."

    Ejemplos:
      | usuario           | clave           |
      |                   | clave-de-prueba |
      | usuario-de-prueba |                 |
      |                   |                 |
