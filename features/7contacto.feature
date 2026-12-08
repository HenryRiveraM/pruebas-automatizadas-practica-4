# language: es
@smoke @SM-10
Característica: Contacto e información en Demoblaze
  Como visitante de Demoblaze
  Quiero enviar mensajes de contacto y consultar la información de la empresa
  Para comunicarme con soporte y conocer más sobre la tienda

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  Escenario: Enviar un mensaje de contacto
    Cuando abro el formulario de contacto
    Y envío el formulario de contacto con los siguientes datos:
      | campo   | valor               |
      | correo  | prueba@example.com  |
      | nombre  | Comprador de prueba |
      | mensaje | Mensaje de prueba   |
    Entonces aparece la alerta "Thanks for the message!!"

  Escenario: Cerrar el formulario de contacto sin enviar
    Cuando abro el formulario de contacto
    Y cierro el formulario de contacto con "Close"
    Entonces el formulario de contacto se oculta

  Escenario: Mostrar el video de About us
    Cuando abro la ventana "About us"
    Entonces veo el reproductor de video

  Escenario: Cerrar la ventana de About us
    Cuando abro la ventana "About us"
    Y cierro la ventana de video con "Close"
    Entonces la ventana de video se oculta
