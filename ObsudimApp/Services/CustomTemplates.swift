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

struct CustomWeekChart: View {
    
    var values: [CGFloat] = [40,20,10,0,40,40,30]
    var days = ["ПН","ВТ","СР","ЧТ","ПТ","СБ","ВС"]
    var yLabels: [CGFloat] = [0,20,40]
    let leftPadding: CGFloat = 28
    
    let maxValue: CGFloat = 40
    
    var body: some View {
        VStack(spacing: 12) {
            
            GeometryReader { geo in
                
                let width = geo.size.width - leftPadding - (leftPadding*1.5)
                let height = geo.size.height
                let startX = leftPadding*1.5
                let stepX = width / CGFloat(values.count - 1)
            
                ZStack {
                    
                    // MARK: Horizontal grid lines
                    
                    ForEach(yLabels, id: \.self) { value in
                        
                        let y = height - (value / maxValue) * height
                        
                        Path { path in
                            path.move(to: CGPoint(x: startX-(width/20), y: y))
                            path.addLine(to: CGPoint(x: startX + width + (width/20), y: y))
                        }
                        .stroke(Color.white, lineWidth: 2)
                    }
                    
                    // MARK: Chisla sleva
                    
                    ForEach(yLabels, id: \.self) { value in
                        
                        let y = height - (value / maxValue) * height
                        
                        Text("\(Int(value))")
                            .font(.custom("Cygre-SemiBold", size: 14))
                            .foregroundColor(.titleFont)
                            .position(x: 12, y: y-5)
                    }
                    
                    // MARK: Vertical grid lines
                    ForEach(values.indices, id:\.self) { i in
                        Path { path in
                            let x = startX + CGFloat(i) * stepX
                            path.move(to: CGPoint(x: x, y: height))
                            path.addLine(to: CGPoint(x: x, y: height - (values[i] / maxValue) * height))
                        }
                        .stroke(Color.blue.opacity(0.25), lineWidth: 2)
                    }
                    
                    
                    // MARK: Area fill
                    Path { path in
                        
                        for i in values.indices {
                            let x = startX + CGFloat(i) * stepX
                            let y = height - (values[i] / maxValue) * height
                            
                            if i == 0 {
                                path.move(to: CGPoint(x: x, y: y))
                            } else {
                                path.addLine(to: CGPoint(x: x, y: y))
                            }
                        }
                        
                        path.addLine(to: CGPoint(x: width + startX, y: height))
                        path.addLine(to: CGPoint(x: startX, y: height))
                        path.closeSubpath()
                        
                    }
                    .fill(
                        .mainBtn.opacity(0.3)
//                        LinearGradient(
//                            colors: [
//                                Color.blue.opacity(0.35),
//                                Color.blue.opacity(0.1)
//                            ],
//                            startPoint: .top,
//                            endPoint: .bottom
//                        )
                    )
                    
                    
                    // MARK: Line
                    Path { path in
                        
                        for i in values.indices {
                            let x = startX + CGFloat(i) * stepX
                            let y = height - (values[i] / maxValue) * height
                            
                            if i == 0 {
                                path.move(to: CGPoint(x: x, y: y))
                            } else {
                                path.addLine(to: CGPoint(x: x, y: y))
                            }
                        }
                    }
                    .stroke(.mainBtn, style: StrokeStyle(lineWidth: 4))
                    
                    
                    // MARK: Points
                    ForEach(values.indices, id:\.self) { i in
                        
                        let x = startX + CGFloat(i) * stepX
                        let y = height - (values[i] / maxValue) * height
                        
                        Circle()
                            .fill(.mainTitleFont)
                            .frame(width: 10, height: 10)
                            .position(x: x, y: y)
                    }
                }
            }
            .frame(height: 70)
            .padding(.leading, 15)
            .padding(.trailing, 10)
            
            
            // MARK: Days labels
            GeometryReader { geo in
                
                let width = geo.size.width - leftPadding - (leftPadding*1.5)
                let stepX = width / CGFloat(days.count - 1)
                let startX = leftPadding*1.5
                
                ZStack {
                    
                    ForEach(days.indices, id:\.self) { i in
                        
                        let x = startX + CGFloat(i) * stepX
                        
                        Text(days[i])
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.titleFont)
                            .position(x: x, y: 10)
                    }
                }
            }
            .padding(.horizontal, 11)
            .frame(height: 20)
        }
        .padding(.top, 20)
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(.foreignBtn)
        )
    }
}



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



struct CustomInputField: View {
    var placeholder: String = ""
    var text : String = ""
   @State var vartext: String = ""
    var secure: Bool = false
    
    
    var body: some View {
        ZStack{
            Rectangle()
                .cornerRadius(20)
                .frame(maxWidth: .infinity,maxHeight: 52)
                .padding(.horizontal,5)
                .foregroundStyle(Color(.foreignBtn))
            if vartext.isEmpty {
                HStack {
                    Text(placeholder)
                        .frame(height: 52)
                        .padding(.leading,16)
                        .font(.custom("SFPro-Medium", size: 14))
                        .foregroundStyle(Color(.notSelectedTab))
                    Spacer()
                }
            }
            if secure {
                SecureField("", text: $vartext)
                    .frame(maxWidth: .infinity,maxHeight: 52)
                    .padding(.leading,16)
                    .font(.custom("SFPro-Medium", size: 14))
            }
            else {
                TextField("", text: $vartext)
                    .frame(maxWidth: .infinity,maxHeight: 52)
                    .padding(.leading,16)
                    .font(.custom("SFPro-Medium", size: 14))
            }
            
        }
    }
}

struct GamifcationScale: View {
    let total: Int = 40
    
    @State var completed: Int = 0
    
    var progress: CGFloat {
        total == 0 ? 0 : CGFloat(completed) / CGFloat(total)
    }
    
    
    
    var body: some View {
        GeometryReader{ geo in
            let fullWidth = geo.size.width
            let filledWidth = fullWidth * progress
            let remainingWidth = fullWidth - filledWidth
            
            ZStack(alignment: .leading){
                Rectangle()
                    .frame(height: 54)
                    .cornerRadius(28)
                    .foregroundStyle(
                        completed <= 10 ? .red.opacity(0.5) :
                            completed <= 20 ? .yellow.opacity(0.5) :
                            completed <= 40 ? .green.opacity(0.5) :
                                .gray.opacity(0.5)
                        
                    )
                ZStack{
                    Rectangle()
                        .frame(height: 54)
                        .frame(width: progress == 0 ? geo.size.width/5 : filledWidth)
                        .cornerRadius(28)
                        .foregroundStyle(
                            completed <= 10 ? .red :
                                completed <= 20 ? .yellow :
                                completed <= 40 ? .green :
                                    .gray
                            
                        )
                    Text("\(completed)")
                        .font(.custom("Cygre-SemiBold", size: 24))
                        .padding(.bottom,4)
                }
                Text("\(total)")
                    .frame(width: remainingWidth)
                    .position(
                        x: filledWidth + remainingWidth / 2,
                        y: (geo.size.height / 2) - 2
                    )
                    .font(.custom("Cygre-SemiBold", size: 24))
                
                
            }
        }
    }
}
struct MoodScale: View {
    @State var moodValue: CGFloat = 0.5
    
    var moodLabel: String {
        switch moodValue {
        case 0..<0.2: return "ужасно"
        case 0.2..<0.4: return "плохо"
        case 0.4..<0.6: return "нормально"
        case 0.6..<0.8: return "хорошо"
        default: return "превосходно"
        }
    }
    
    var body: some View {
        VStack {
            CustomSlider(value: $moodValue, fillColor: .mainBtn, backgroundColor: .mainBack, handleWidth: 4, handleHeight: 44, cornerRadius:16)
            
            Text(moodLabel)
                .padding(10)
                .font(.custom("Cygre-SemiBold", size: 12))
                .foregroundColor(.mainFontBtn)
                .background(.mainBtn)
                .cornerRadius(12)
        }
    }
}




#Preview {
    CV3()
}
