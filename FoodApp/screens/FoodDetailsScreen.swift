//
//  FoodDetailsScreen.swift
//  FoodApp
//
//  Created by Saif Ahmad on 13/12/26.
//

import SwiftUI

struct FoodDetailsScreen: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        AppLayout(content: Text("FoodDetailsScreen"), header: headerView, headerHeight: 97)
            .navigationBarBackButtonHidden(true)
    }

    var headerView: some View {
        VStack(alignment: .leading) {
            Spacer()
            HStack(spacing: 0) {
                Image("BackArrowRed")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .onTapGesture {
                        dismiss()
                    }

                Text("foodname")
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.bottom, 32)
    }
}

#Preview {
    FoodDetailsScreen()
}
