# Precios y datos de compra fijados por el equipo, nunca leídos de la pantalla.
# Actúan como oráculo: si la app mostrara un precio distinto, o si el valor del
# Gherkin estuviera mal escrito, la prueba falla en lugar de repetir el error.
module TestData
  # Precios publicados en el catálogo de Demoblaze, por nombre de producto.
  PRECIOS = {
    'Samsung galaxy s6'   => '360',
    'Nokia lumia 1520'    => '820',
    'Nexus 6'             => '650',
    'Sony vaio i5'        => '790',
    'Sony xperia z5'      => '320',
    'HTC One M9'          => '700',
    'Apple monitor 24'    => '400',
    'ASUS Full HD'        => '230',
    'Samsung galaxy s7'   => '800'
  }.freeze

  # Datos ficticios para el formulario de compra.
  COMPRA = {
    nombre: 'Comprador de prueba',
    tarjeta: '0000000000000000'
  }.freeze

  CLAVE_INCORRECTA = 'clave-incorrecta-para-la-prueba'

  def self.precio(producto)
    PRECIOS.fetch(producto) { raise ArgumentError, "Producto sin precio definido: #{producto}" }
  end

  # Compara un precio llegado del Gherkin ("$790", "790") con el de la tabla.
  # Levanta un error si el producto no está inventariado o si los valores discrepan.
  def self.verificar_precio(producto, precio_gherkin)
    esperado = precio_gherkin.to_s.delete('$')
    obtenido = precio(producto)

    return if obtenido == esperado

    raise ArgumentError,
          "Precio incoherente para #{producto}: Gherkin dice #{precio_gherkin}, catálogo dice #{obtenido}"
  end
end
