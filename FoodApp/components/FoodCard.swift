//
//  FoodCard.swift
//  FoodApp
//
//  Created by Saif Ahmad on 11/12/26.
//

import SwiftUI

struct FoodCard: View {
    let food : Food
    var body: some View {
        VStack(alignment: .leading){
            Image(food.imageUrl.replacingOccurrences(of: ".png", with: ""))
                .resizable()
                .scaledToFill()
                .frame(height: 174)
                .frame(maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 36))
            
            Spacer()
                .frame(height: 4)
            
            Text(food.name)
                .font(.system(size: 18,weight: .semibold))
                .foregroundStyle(.font)
            Text(food.description)
                .font(.system(size: 12,weight: .light))
                .foregroundStyle(.font)
            Spacer()
                .frame(height: 25)
            Color.orangeBase
                .frame(height: 1)
            
        }
    }
}

#Preview {
    FoodCard(food: Food(id: 1, name: "Bruschetta.png", description: "Toasted rustic bread topped with ripe tomatoes, fresh basil, garlic, and extra virgin olive oil.", imageUrl: "Snacks_Bruschetta", foodCategory: FoodCategory.dessert, subcategory: FoodSubcategory.appetizer, price: 1, currentDiscount: 1))
}
