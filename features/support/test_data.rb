# Precios y datos de compra fijados por el equipo, no leidos de la pantalla.
# Si la app mostrara un precio distinto, la prueba falla en lugar de repetir el error.
module TestData
  # Precios publicados en el catalogo de Demoblaze (categoria -> producto => precio)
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

  CATEGORIAS = %w[Phones Laptops Monitors].freeze

  # Datos ficticios para el formulario de compra
  COMPRA = {
    nombre: 'Comprador de prueba',
    tarjeta: '0000000000000000'
  }.freeze

  CLAVE_INCORRECTA = 'clave-incorrecta-para-la-prueba'

  def self.precio(producto)
    PRECIOS.fetch(producto) { raise ArgumentError, "Producto sin precio definido: #{producto}" }
  end

  # Total esperado del carrito: Demoblaze no cobra impuestos ni envio.
  def self.total(productos)
    productos.sum { |producto| precio(producto).to_i }.to_s
  end
end
