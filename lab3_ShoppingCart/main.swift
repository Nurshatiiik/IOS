//
//  main.swift
//  lab3_ShoppingCart
//
//  Created by nurshat serik on 16.10.2025.
//
import Foundation

// MARK: - Тесты

func runTests() {
    // Создаём 20 товаров
    let products = [
        Product(id: 1, name: "iPhone 15", price: 999.99, category: .electronics, description: "Latest Apple smartphone"),
        Product(id: 2, name: "MacBook Pro", price: 1899.99, category: .electronics, description: "Powerful laptop"),
        Product(id: 3, name: "AirPods Pro", price: 249.99, category: .electronics, description: "Noise cancelling earbuds"),
        Product(id: 4, name: "T-Shirt", price: 19.99, category: .clothing, description: "Cotton t-shirt"),
        Product(id: 5, name: "Jeans", price: 49.99, category: .clothing, description: "Denim jeans"),
        Product(id: 6, name: "Jacket", price: 99.99, category: .clothing, description: "Warm winter jacket"),
        Product(id: 7, name: "Pizza", price: 12.99, category: .food, description: "Delicious pepperoni pizza"),
        Product(id: 8, name: "Burger", price: 8.99, category: .food, description: "Beef burger with cheese"),
        Product(id: 9, name: "Pasta", price: 10.99, category: .food, description: "Italian pasta"),
        Product(id: 10, name: "Book: Swift for Beginners", price: 29.99, category: .books, description: "Learn Swift easily"),
        Product(id: 11, name: "Monitor", price: 199.99, category: .electronics, description: "24-inch display"),
        Product(id: 12, name: "Keyboard", price: 49.99, category: .electronics, description: "Mechanical keyboard"),
        Product(id: 13, name: "Sneakers", price: 79.99, category: .clothing, description: "Running shoes"),
        Product(id: 14, name: "Chocolate", price: 4.99, category: .food, description: "Dark chocolate bar"),
        Product(id: 15, name: "Headphones", price: 129.99, category: .electronics, description: "Over-ear headphones"),
        Product(id: 16, name: "Notebook", price: 5.99, category: .books, description: "Lined notebook"),
        Product(id: 17, name: "Pen", price: 1.99, category: .books, description: "Blue ink pen"),
        Product(id: 18, name: "Apple Watch", price: 399.99, category: .electronics, description: "Smartwatch"),
        Product(id: 19, name: "Sandwich", price: 6.99, category: .food, description: "Ham and cheese sandwich"),
        Product(id: 20, name: "Mug", price: 9.99, category: .clothing, description: "Ceramic coffee mug")
    ]

    let cart = ShoppingCart()

    // Добавляем товары
    cart.addItem(product: products[0], quantity: 1)
    cart.addItem(product: products[9], quantity: 2)
    cart.addItem(product: products[14], quantity: 1)
    cart.addItem(product: products[0], quantity: 1) // добавляем ещё один iPhone

    print("Subtotal: \(cart.subtotal)")
    print("Item count: \(cart.itemCount)")

    // Применяем скидку
    cart.discountCode = "SAVE10"
    print("Total with discount: \(cart.total)")

    // Удаляем один товар
    cart.removeItem(productId: products[9].id)

    // Проверяем ссылочный тип
    func modifyCart(_ cart: ShoppingCart) {
        cart.addItem(product: products[10], quantity: 1)
    }
    modifyCart(cart)
    print("After modifyCart, itemCount: \(cart.itemCount)")

    // Проверяем value type
    var item1 = CartItem(product: products[0], quantity: 1)
    var item2 = item1
    item2.updateQuantity(5)
    print("Item1 qty: \(item1.quantity), Item2 qty: \(item2.quantity)")

    // Создаём заказ
    let address = Address(street: "Main St 10", city: "Almaty", zipCode: "050000", country: "Kazakhstan")
    let order = Order(from: cart, shippingAddress: address)

    // Очищаем корзину
    cart.clearCart()

    // Проверяем, что заказ остался неизменным
    print("Order items count: \(order.itemCount)")
    print("Cart items count: \(cart.itemCount)")
}

// Запускаем тест
runTests()
