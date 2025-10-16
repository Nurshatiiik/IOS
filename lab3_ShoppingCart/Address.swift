//
//  Address.swift
//  lab3_ShoppingCart
//
//  Created by nurshat serik on 16.10.2025.
//
import Foundation

// MARK: - Address Struct
struct Address {
    let street: String
    let city: String
    let zipCode: String
    let country: String

    var formattedAddress: String {
        """
        \(street)
        \(city), \(zipCode)
        \(country)
        """
    }
}

