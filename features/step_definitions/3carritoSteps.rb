Cuando('agrego el producto al carrito') do
  home_page.add_to_cart_from_detail
end

Cuando('(que )abro el carrito') do
  cart_page.open
end

Entonces('veo el título de productos del carrito') do
  expect(cart_page).to have_products_heading
end

Entonces('veo {string} en el carrito') do |product|
  expect(cart_page).to have_product(product)
end

Entonces('el total del carrito es {string}') do |total|
  expect(cart_page).to have_total(total)
end

Cuando('elimino {string} del carrito') do |product|
  cart_page.delete(product)
end

Entonces('el carrito queda vacío') do
  expect(cart_page).to be_empty
end

Entonces('veo {string} con precio {string} en el carrito') do |producto, precio|
  TestData.verificar_precio(producto, precio)
  expect(cart_page).to have_product_with_price(producto, precio)
end

Cuando('(que )agrego {string} y {string} al carrito') do |primero, segundo|
  home_page.add_products_to_cart(primero, segundo)
end

Entonces('no veo {string} en el carrito') do |producto|
  expect(cart_page).to have_no_product(producto)
end

Cuando('(que )agrego {string}, {string} y {string} al carrito') do |primero, segundo, tercero|
  home_page.add_products_to_cart(primero, segundo, tercero)
end



Cuando('agrego los siguientes productos al carrito:') do |tabla|
  productos = tabla.hashes

  productos.each do |fila|
    TestData.verificar_precio(
      fila.fetch('producto'),
      fila.fetch('precio')
    )
  end

  home_page.add_products_to_cart(
    *productos.map { |fila| fila.fetch('producto') }
  )
end

Entonces('veo los siguientes productos en el carrito:') do |tabla|
  tabla.hashes.each do |fila|
    producto = fila.fetch('producto')
    precio = fila.fetch('precio')

    TestData.verificar_precio(producto, precio)

    expect(cart_page).to have_product_with_price(producto, precio)
  end
end
