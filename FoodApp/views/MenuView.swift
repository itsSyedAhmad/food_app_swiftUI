
import SwiftUI

struct MenuView: View {

    @EnvironmentObject private var foodController: FoodController

    @Environment(AppRoutes.self) private var router

    var body: some View {

        @Bindable var router = router

        NavigationStack(path: $router.menuPath) {

            AppLayout(
                content: VStack(spacing: 0) {

                    GeometryReader { p in

                        HStack(spacing: 0) {

                            ForEach(
                                Array(FoodCategory.displayCases.enumerated()),
                                id: \.element
                            ) { item in

                                let index = item.offset
                                let category = item.element

                                HStack {
                                    CategoryItemCard(
                                        category: category,
                                        onTap: {
                                            foodController.setFoodCategory(
                                                newCategory: category
                                            )
                                        }
                                    )
                                }
                                .frame(maxHeight: .infinity)
                                .frame(
                                    maxWidth: p.size.width / 5,
                                    alignment: .topLeading
                                )
                                .padding(
                                    EdgeInsets(
                                        top: 11,
                                        leading: 9,
                                        bottom: 0,
                                        trailing: 0
                                    )
                                )
                                .background(
                                    foodController.selectedCategory == category
                                    ? .whiteBase : .clear
                                )
                                .clipShape(CurvedTabShape(radius: 30))
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 120, alignment: .topLeading)
                        .padding(
                            EdgeInsets(
                                top: 15,
                                leading: 35,
                                bottom: 0,
                                trailing: 35
                            )
                        )
                        .background(.orangeBase)
                    }
                    .frame(height: 135)

                    Color.white
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.whiteBase)
                        .clipShape(
                            UnevenRoundedRectangle(
                                topLeadingRadius: 30,
                                topTrailingRadius: 30
                            )
                        )
                        .overlay {

                            ScrollView {
                                VStack {

                                    ForEach(foodController.food) { food in

                                        FoodCard(food: food)
                                            .padding(.top, 25)
                                            .onTapGesture {
                                                router.showFoodDetails(food: food)
                                            }
                                    }
                                    .padding(.horizontal, 36)
                                }
                            }
                        }
                }
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity,
                    alignment: .topLeading
                )
                .background(.orangeBase),

                header: Text("Menu View")
            )
            .navigationDestination(for: MenuRoute.self) { route in

                switch route {

                case .foodDetails(food: let food):
                    FoodDetailsScreen()
                }
            }
        }
    }
}

struct CurvedTabShape: Shape {

    var radius: CGFloat = 30

    func path(in rect: CGRect) -> Path {

        let w = rect.width
        let h = rect.height
        let r = min(radius, w / 2)

        var path = Path()

        // Top-left
        path.move(to: CGPoint(x: r, y: 0))

        // Top edge
        path.addLine(to: CGPoint(x: w - r, y: 0))

        // Top-right rounded corner
        path.addQuadCurve(
            to: CGPoint(x: w, y: r),
            control: CGPoint(x: w, y: 0)
        )

        // Right vertical side
        path.addLine(to: CGPoint(x: w, y: h))

        // Bottom edge
        path.addLine(to: CGPoint(x: 0, y: h))

        // Left vertical side
        path.addLine(to: CGPoint(x: 0, y: r))

        // Top-left rounded corner
        path.addQuadCurve(
            to: CGPoint(x: r, y: 0),
            control: CGPoint(x: 0, y: 0)
        )

        path.closeSubpath()

        return path
    }
}

#Preview {

    @Previewable @State  var selectedCategory: FoodCategory = .none

    @Previewable @StateObject  var foodController = FoodController()

    MenuView()
        .environmentObject(foodController)
        .environment(AppRoutes())
        .onAppear {
            foodController.getFoods()
        }
}
