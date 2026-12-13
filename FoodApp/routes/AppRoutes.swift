//
//  AppRoutes.swift
//  FoodApp
//
//  Created by Saif Ahmad on 13/12/26.
//

import Foundation
import SwiftUI

@Observable
final class AppRoutes {
    
    var menuPath = NavigationPath()
    
    func showFoodDetails( food : Food){
        menuPath.append(MenuRoute.foodDetails(food: food))
        
        
    }
    

    
}

enum MenuRoute: Hashable {
    case foodDetails(food : Food)
    
}
