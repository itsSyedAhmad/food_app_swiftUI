//
//  FoodRepo.swift
//  FoodApp
//
//  Created by Saif Ahmad on 05/12/26.
//

import Foundation

enum FoodError: Error {
    case dataNotFound
    case decodingFailed
}

final class FoodRepo {
    func getFoods() throws -> [Food] {
        print("........1")
        
        guard let fileUrl = Bundle.main.url(forResource: "foods", withExtension: "json") else {
            throw FoodError.dataNotFound
        }
        print("........2")
        
        let jsonData = try Data(contentsOf: fileUrl)
        
        do {
            let data = try JSONDecoder().decode([Food].self, from: jsonData)
            print("Successfully decoded:", data)
            for food in data {
                print(food)
            }
            
            return data

        } catch let DecodingError.dataCorrupted(context) {
            print("Data corrupted:", context.debugDescription)

        } catch let DecodingError.keyNotFound(key, context) {
            print("Missing key:", key.stringValue)
            print("Description:", context.debugDescription)

        } catch let DecodingError.typeMismatch(type, context) {
            print("Type mismatch:", type)
            print("Description:", context.debugDescription)

        } catch let DecodingError.valueNotFound(type, context) {
            print("Value not found:", type)
            print("Description:", context.debugDescription)

        } catch {
            print("Other error:", error.localizedDescription)
        }
        print("........3")
        return []
        
    }
}
