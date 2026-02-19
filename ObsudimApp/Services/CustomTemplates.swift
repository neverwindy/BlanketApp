//
//  CustumTemplates.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 27.10.2025.
//

import Foundation

import SwiftUI


extension Color {
    init(hex: String) {
        let hex = hex
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")

        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)

        let r = (int >> 16) & 0xFF
        let g = (int >> 8) & 0xFF
        let b = int & 0xFF

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}

struct ProgressBar: View {
    var value: Double
    var bgcolor: Color
    var color: Color
    var height: CGFloat = 44

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(bgcolor)

                RoundedRectangle(cornerRadius: 10)
                    .fill(color)
                    .frame(width: geo.size.width * value)
            }
        }
        .frame(height: height)
    }
}

// MARK: - Скругленный квадрат

struct CustomRoundedRectangle: Shape {
    var topLeft: CGFloat = 0
    var topRight: CGFloat = 0
    var bottomLeft: CGFloat = 0
    var bottomRight: CGFloat = 0

    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let width = rect.size.width
        let height = rect.size.height
        
        let tr = min(min(topRight, height/2), width/2)
        let tl = min(min(topLeft, height/2), width/2)
        let bl = min(min(bottomLeft, height/2), width/2)
        let br = min(min(bottomRight, height/2), width/2)
        
        path.move(to: CGPoint(x: width / 2.0, y: 0))
        path.move(to: CGPoint(x: tl, y: 0))
        path.addLine(to: CGPoint(x: width - tr, y: 0))
        path.addArc(center: CGPoint(x: width - tr, y: tr),
                    radius: tr,
                    startAngle: Angle(degrees: -90),
                    endAngle: Angle(degrees: 0),
                    clockwise: false)
        
        path.addLine(to: CGPoint(x: width, y: height - br))
        path.addArc(center: CGPoint(x: width - br, y: height - br),
                    radius: br,
                    startAngle: Angle(degrees: 0),
                    endAngle: Angle(degrees: 90),
                    clockwise: false)
        
        path.addLine(to: CGPoint(x: bl, y: height))
        path.addArc(center: CGPoint(x: bl, y: height - bl),
                    radius: bl,
                    startAngle: Angle(degrees: 90),
                    endAngle: Angle(degrees: 180),
                    clockwise: false)
        
        path.addLine(to: CGPoint(x: 0, y: tl))
        path.addArc(center: CGPoint(x: tl, y: tl),
                    radius: tl,
                    startAngle: Angle(degrees: 180),
                    endAngle: Angle(degrees: 270),
                    clockwise: false)
        
        return path
    }
}

// MARK: - Slider

struct CustomSlider: View {
    @Binding var value: CGFloat
    
    var fillColor: Color = .blue
    var backgroundColor: Color = .gray.opacity(0.2)
    var handleWidth: CGFloat = 4
    var handleHeight: CGFloat = 44
    var cornerRadius: CGFloat = 16
    
    // Состояние перетаскивания
    @GestureState private var isDragging = false

    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            
            ZStack {
                // Заполненная и пустая части
                HStack() {
                    CustomRoundedRectangle(topLeft: cornerRadius, topRight: 2,
                                           bottomLeft: cornerRadius, bottomRight: 2)
                        .fill(fillColor)
                        .frame(width: (width * value) - handleWidth*1.5, height: 16)
                        .padding(.trailing, 4)
                    
                    CustomRoundedRectangle(topLeft: 2, topRight: cornerRadius,
                                           bottomLeft: 2, bottomRight: cornerRadius)
                        .fill(backgroundColor)
                        .frame(height: 16)
                }
                .gesture(
                    DragGesture()
                        .updating($isDragging) { _, state, _ in
                            state = true
                        }
                        .onChanged { gesture in
                            let newValue = min(max(gesture.location.x / width, 0), 1)
                            value = newValue
                        }
                )
                
                // Ползунок
                Rectangle()
                    .fill(fillColor)
                    .frame(
                        width: handleWidth * (isDragging ? 1.2 : 1.0), // увеличиваем ширину
                        height: handleHeight * (isDragging ? 1.2 : 1.0) // и высоту
                    )
                    .cornerRadius(4)
                    .position(x: width * value, y: handleHeight / 2)
                    .shadow(color: fillColor.opacity(isDragging ? 0.4 : 0.0), radius: 6, y: 2)
                    .animation(.spring(response: 0.3, dampingFraction: 0.7), value: isDragging)

            }
        }
        .frame(height: handleHeight)
    }
}

#Preview {
    CV3()
}
