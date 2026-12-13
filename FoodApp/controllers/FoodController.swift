//
//  FoodController.swift
//  FoodApp
//
//  Created by Saif Ahmad on 05/12/26.
//

import Combine
import Foundation

final class FoodController: ObservableObject {
    @Published var food: [Food] = []
    @Published var selectedCategory: FoodCategory = .none
    private let foodRepo = FoodRepo()
    
    func setFoodCategory(newCategory: FoodCategory) {
        selectedCategory = newCategory
    }
    
    func getFoods() {
        do {
            food = try foodRepo.getFoods()
        }
        catch {
            print("unable to fetch")
        }
    }
}
