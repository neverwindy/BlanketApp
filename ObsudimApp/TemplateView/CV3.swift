//
//  CV3.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 23.09.2025.
//

import SwiftUI


//struct CustomSlider: View {
//    @State private var value: CGFloat = 0.5 // от 0.0 до 1.0
//    
//    var body: some View {
//        VStack {
//            GeometryReader { geometry in
//                let width = geometry.size.width
//                let handleWidth: CGFloat = 4
//                let handleHeight: CGFloat = 44
//                ZStack{
//                    HStack() {
//                        // Синяя заполненная часть
//                        CustomRoundedRectangle(topLeft: 16, topRight: 2, bottomLeft: 16, bottomRight: 2)
//                            .fill(Color.blue)
//                            .frame(width:(width * value) - handleWidth * 2 ,height: 16)
//                            .padding(.trailing,4)
//                        CustomRoundedRectangle(topLeft: 2, topRight: 16, bottomLeft: 2, bottomRight: 16)
//                            .fill(Color.gray.opacity(0.2))
//                            .frame(height: 16)
//                            .padding(.leading, 4)
//                    }
//                    .gesture(
//                        DragGesture()
//                            .onChanged { gesture in
//                                let newValue = min(max(gesture.location.x / width, 0), 1)
//                                value = newValue
//                            }
//                    )
//                    ZStack{
//                        Rectangle()
//                            .fill(Color.blue)
//                            .frame(width: handleWidth, height: handleHeight)
//                            .cornerRadius(2)
//                            .position(x: width * value, y: handleHeight/2)
//                    }
//                }
//            }
//            .frame(height: 44)
//        }
//        .frame(height: 80)
//    }
//}



struct CV3: View {
    @State private var sliderValue: CGFloat = 0.5
    @State var selectedTab = "Tests"
    
    var body: some View {
//        ZStack{
//            Rectangle()
//                .frame(width: .infinity,height: 100)
//                .foregroundStyle(.mainBtn)
//            if #available(iOS 26.0, *) {
//                Button(action: {}) {
//                    Label("Новая заметка", systemImage: "square.and.pencil")
//                        .frame(maxWidth: .infinity)
//                }
//                .glassEffect(.regular.tint(.mainBtn).interactive())
//
//                
//            } else {
//                // Fallback on earlier versions
//            }
//        }
        VStack{
//            CustomSlider(value: $sliderValue, fillColor: .red, backgroundColor: .gray, handleWidth: 4, handleHeight: 44, cornerRadius:16)
//            TabView(selection: $selectedTab){
//                Text("План")
//                    .tag("Plan")
//                    .tabItem {
//                        Image(systemName: "house.fill")
//                        Text("План")
//                    }
//                TheoryView()
//                    .tag("Theory")
//                    .tabItem {
//                        Image(systemName: "book.closed.fill")
//                        Text("Теория")
//                    }
//                Text("Практика")
//                    .tag("Practice")
//                    .tabItem {
//                        Image(systemName: "face.smiling.inverse")
//                        Text("Практика")
//                    }
//                MainTestsView()
//                    .tag("Tests")
//                    .tabItem{
//                        Image(systemName: "chart.bar.fill")
//                        Text("Тесты")
//                    }
//                
//            }
            
            Image(.header)
                .resizable()
                .scaledToFill()
                .frame(height: 189)
            Rectangle()
                .frame(height: 189)
                .foregroundStyle(.blue)
        }
    }
}

#Preview {
    CV3()
}


