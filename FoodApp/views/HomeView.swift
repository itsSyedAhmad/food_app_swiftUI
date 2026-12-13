
import SwiftUI

struct HomeView: View {

    let onTapCategory: (FoodCategory) -> Void

    var body: some View {

        AppLayout(
            content: VStack(alignment: .leading, spacing: 0) {

                Text("Rise and shine! It's breakfast time")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.orangeBase)

                Spacer()
                    .frame(height: 48)

                HStack {
                    ForEach(
                        Array(FoodCategory.displayCases.enumerated()),
                        id: \.element
                    ) { item in

                        let index = item.offset
                        let category = item.element

                        CategoryItemCard(
                            category: category,
                            onTap: {
                                onTapCategory(category)
                            }
                        )

                        if index < FoodCategory.displayCases.count - 1 {
                            Spacer()
                        }
                    }
                }
                .frame(maxWidth: .infinity)

                Spacer()
                    .frame(height: 12)

                Spacer()
                    .frame(maxWidth: .infinity)
                    .frame(height: 1)
                    .background(.orangeBase)
            }
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .topLeading
            )
            .padding(
                EdgeInsets(
                    top: 44,
                    leading: 35,
                    bottom: 0,
                    trailing: 35
                )
            ),

            header: Text("Home View")
        )
    }
}

#Preview {
    HomeView(onTapCategory: { _ in })
}
