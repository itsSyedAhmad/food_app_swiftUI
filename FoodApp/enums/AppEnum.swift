//
//  AppEnum.swift
//  FoodApp
//
//  Created by Saif Ahmad on 15/11/26.
//

import Foundation

enum MainTab: CaseIterable , Decodable {
    case home
    case menu
    case favorites
    case orders
    case help

    var title: String {
        switch self {
        case .home: return "Home"
        case .menu: return "Menu"
        case .favorites: return "Favorites"
        case .orders: return "My Orders"
        case .help: return "Help"
        }
    }

    var icon: String {
        switch self {
        case .home: return "house"
        case .menu: return "fork.knife"
        case .favorites: return "heart"
        case .orders: return "receipt"
        case .help: return "questionmark.circle"
        }
    }
}

enum FoodCategory: String , CaseIterable, Hashable , Decodable {
    case snacks = "Snacks"
        case meal = "Meal"
        case vegan = "Vegan"
        case dessert = "Dessert"
        case drinks = "Drinks"
        case none = "none"
    var title: String {
        switch self {
        case .snacks:
            return "Snacks"
        case .meal:
            return "Meal"
        case .vegan:
            return "Vegan"
        case .dessert:
            return "Desert"
        case .drinks:
            return "Drinks"
        case .none:
            return "none"
        }
    }
    var icon: String {
        switch self {
        case .snacks:
            return "snacks"
        case .meal:
            return "meals"
        case .vegan:
            return "vegan"
        case .dessert:
            return "dessert"
        case .drinks:
            return "drinks"
        case .none:
            return "none"
        }
    }

    static var displayCases: [FoodCategory] {
        allCases.filter { $0 != .none }
    }
}

import Foundation

enum FoodSubcategory: String, CaseIterable, Codable {
    case bruschetta = "Bruschetta"
        case springRolls = "Spring Rolls"
        case crepes = "Crepes"
        case wings = "Wings"
        case skewers = "Skewers"
        case salmon = "Salmon"
        case mexican = "Mexican"
        case bakedPotato = "Baked Potato"
        case appetizer = "Appetizer"
        case sushi = "Sushi"
        case pizza = "Pizza"
        case chicken = "Chicken"
        case curry = "Curry"
        case burger = "Burger"
        case cheese = "Cheese"
        case freshPrawn = "Fresh Prawn"
        case ceviche = "Ceviche"
        case padThai = "Pad Thai"
        case beanBurger = "Bean Burger"
        case lasagna = "Lasagna"
        case mushroom = "Mushroom"
        case risotto = "Risotto"
        case broccoli = "Broccoli"
        case hummus = "Hummus"
        case quinoa = "Quinoa"
        case salad = "Salad"
        case macarons = "Macarons"
        case cupcakes = "Cupcakes"
        case iceCream = "Ice Cream"
        case flan = "Flan"
        case cheesecake = "Cheesecake"
        case chocolateDessert = "Chocolate Dessert"
        case chocolateCake = "Chocolate Cake"
        case brownie = "Brownie"
        case coffee = "Coffee"
        case cocktail = "Cocktail"
        case juice = "Juice"
        case milkshake = "Milkshake"
        case wine = "Wine"
        case pinaColada = "Pina Colada"
        case mojito = "Mojito"
        case craftBeer = "Craft Beer"
        case iceTea = "Ice Tea"

    // Equivalent to fromJson()
    static func fromJson(_ value: String) -> FoodSubcategory? {
        return FoodSubcategory.allCases.first {
            $0.label == value
        }
    }

    // Equivalent to the Dart label extension
    var label: String {
        let result = rawValue.reduce(into: "") { output, character in
            if character.isUppercase {
                output += " "
            }
            output.append(character)
        }

        return result.capitalized
    }
}

