//
//  ShoppingCart.swift
//  lab3_ShoppingCart
//
//  Created by nurshat serik on 16.10.2025.
//
import Foundation

// MARK: - ShoppingCart Class
class ShoppingCart {
    private(set) var items: [CartItem] = []
    var discountCode: String?

    // Добавляем товар
    func addItem(product: Product, quantity: Int = 1) {
        if let index = items.firstIndex(where: { $0.product.id == product.id }) {
            var existingItem = items[index]
            existingItem.increaseQuantity(by: quantity)
            items[index] = existingItem
        } else {
            let newItem = CartItem(product: product, quantity: quantity)
            items.append(newItem)
        }
    }

    // Удаляем товар по ID
    func removeItem(productId: Int) {
        items.removeAll { $0.product.id == productId }
    }

    // Обновляем количество товара
    func updateItemQuantity(productId: Int, quantity: Int) {
        guard let index = items.firstIndex(where: { $0.product.id == productId }) else { return }
        if quantity <= 0 {
            removeItem(productId: productId)
        } else {
            var item = items[index]
            item.updateQuantity(quantity)
            items[index] = item
        }
    }

    // Очистить корзину
    func clearCart() {
        items.removeAll()
    }

    // Подсчёт итогов
    var subtotal: Double {
        items.reduce(0) { $0 + $1.subtotal }
    }

    var discountAmount: Double {
        guard let code = discountCode else { return 0 }
        switch code {
        case "SAVE10": return subtotal * 0.10
        case "SAVE20": return subtotal * 0.20
        default: return 0
        }
    }

    var total: Double {
        subtotal - discountAmount
    }

    var itemCount: Int {
        items.reduce(0) { $0 + $1.quantity }
    }

    var isEmpty: Bool {
        items.isEmpty
    }
}

