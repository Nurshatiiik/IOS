//
//  Product.swift
//  lab3_ShoppingCart
//
//  Created by nurshat serik on 16.10.2025.
//import Foundation

// MARK: - Product Struct
struct Product {
    let id: Int
    let name: String
    let price: Double
    let category: Category
    let description: String

    // Категории товаров
    enum Category: String {
        case electronics, clothing, food, books
    }

    // Вывод цены в удобном виде
    var displayPrice: String {
        String(format: "$%.2f", price)
    }

    // Проверяем, что цена не отрицательная
    init(id: Int, name: String, price: Double, category: Category, description: String) {
        precondition(price > 0, "Цена должна быть положительной")
        self.id = id
        self.name = name
        self.price = price
        self.category = category
        self.description = description
    }
}


