//
//  food_model.swift
//  FoodApp
//
//  Created by Saif Ahmad on 05/12/26.
//

import Foundation


struct Food : Identifiable , Decodable , Hashable{
    let id : Int
    let name : String
    let description : String
    let imageUrl : String
    let foodCategory : FoodCategory
    let subcategory : FoodSubcategory
    let price : Double
    let currentDiscount : Double
    enum CodingKeys: String, CodingKey {
            case id
            case name
            case description
            case imageUrl
            case foodCategory = "category"
            case subcategory
            case price
            case currentDiscount
        }
    
    
    
    
    
}
