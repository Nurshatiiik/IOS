//
//  CartItem.swift
//  lab3_ShoppingCart
//
//  Created by nurshat serik on 16.10.2025.
//
import Foundation

// MARK: - CartItem Struct
struct CartItem {
    let product: Product
    private(set) var quantity: Int

    // Подсчёт общей стоимости одного товара
    var subtotal: Double {
        product.price * Double(quantity)
    }

    // Обновляем количество товара
    mutating func updateQuantity(_ newQuantity: Int) {
        guard newQuantity > 0 else {
            print("Количество должно быть больше 0")
            return
        }
        quantity = newQuantity
    }

    // Увеличиваем количество
    mutating func increaseQuantity(by amount: Int) {
        guard amount > 0 else { return }
        quantity += amount
    }
}


