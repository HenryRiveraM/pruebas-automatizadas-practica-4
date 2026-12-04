# language: es
@smoke @SM-10
Característica: Contacto e información en Demoblaze

  Antecedentes:
    Dado que abro la página de inicio de Demoblaze

  Escenario: Enviar un mensaje de contacto
    Cuando abro el formulario de contacto
    Y envío el mensaje con correo "prueba@example.com", nombre "Comprador de prueba" y texto "Mensaje de prueba"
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
