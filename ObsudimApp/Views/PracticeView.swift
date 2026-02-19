//
//  PracticeView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 21.10.2025.
//

import SwiftUI

struct PracticeView: View {
    @State private var selectedDate = Date()
    @State private var noteText = ""
    @State private var moodValue: CGFloat = 0.5
    @State private var displayedMonth = Date()
    
    init() {
            UIScrollView.appearance().bounces = false
        }
    
    var body: some View {
        ZStack(){
            ScrollView(){
                VStack{
                    VStack() {
                        // MARK: - Календарь
                        CalendarHeaderView(selectedDate: $selectedDate)
                        
                        // MARK: - Кнопки
                        HStack() {
                            Button(action: {}) {
                                Label("Настроение", systemImage: "plus")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(PrimaryButtonStyle())
                            
                            NavigationLink(destination: NoteScreen()){
                                Label("Новая заметка", systemImage: "square.and.pencil")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(PrimaryButtonStyle())
                        }
                        .padding(.horizontal)
                    }
                    .padding(.top, 100)
                    .padding(.bottom, 30)
                    .background(.mainBtn)
                    .ignoresSafeArea(edges: .bottom)
                    
                    // MARK: - Заметки
                    VStack(alignment: .leading) {
                        Text("Заметки")
                            .font(.custom("Cygre-SemiBold", size: 20))
                            .foregroundStyle(.titleFont)
                            .padding(.bottom, 10)
                        
//                        TextField("Напишите, как прошёл день", text: $noteText)
//                            .textFieldStyle(.)
                        Text("Напишите, как прошёл день")
                            .font(.custom("SFPro-Regular", size: 16))
                            .foregroundStyle(.foreignFontBtn)
                            .frame(maxWidth: .infinity, minHeight: 52)
                            .background(.foreignBtn)
                            .cornerRadius(28)
                    }
                    .background(.mainBack)
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    // MARK: - Настроение
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Настроение")
                            .font(.custom("Cygre-SemiBold", size: 20))
                            .foregroundStyle(.titleFont)
                            .padding(.bottom, 10)
                        
                        VStack {
//                            Slider(value: $moodValue, in: 0...1)
//                                .accentColor(.blue)
                            
                            CustomSlider(value: $moodValue, fillColor: .mainBtn, backgroundColor: .mainBack, handleWidth: 4, handleHeight: 44, cornerRadius:16)
                            
                            Text(moodLabel)
                                .padding(10)
                                .font(.custom("Cygre-SemiBold", size: 12))
                                .foregroundColor(.mainFontBtn)
                                .background(.mainBtn)
                                .cornerRadius(12)
                        }
                        .padding(16)
                        .background(.foreignBtn)
                        .cornerRadius(28)
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    Spacer()
                }
                .background(.mainBack)
            }
            VStack{
                HStack{
                    Button(action: {}) {
                        Image(systemName: "chevron.left")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 20)
                            .foregroundColor(.white)
                            .padding(.horizontal, 25)
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    
                    Spacer()
                    Button(action: {}){
                        Text(DateFormatter.monthYearFormatter.string(from:  displayedMonth).uppercased())
                            .padding(.horizontal, 30)
                            .font(.custom("Cygre-Bold", size: 16))
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    
            
                    //                Spacer()
                    //
                    //                Button(action: { changeMonth(by: 1) }) {
                    //                    Image(systemName: "chevron.right")
                    //                        .foregroundColor(.white)
                    //                }
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
                .background(.mainBtn)
                Spacer()
            }
        }
        .background(.mainFontBtn)
    }


    // MARK: - Текст для настроения
    var moodLabel: String {
        switch moodValue {
        case 0..<0.2: return "ужасно"
        case 0.2..<0.4: return "плохо"
        case 0.4..<0.6: return "нормально"
        case 0.6..<0.8: return "хорошо"
        default: return "превосходно"
        }
    }
}

// MARK: - Верхний блок календаря
struct CalendarHeaderView: View {
    @Binding var selectedDate: Date
    @State private var displayedMonth = Date()
    
    var body: some View {
        VStack() {
            
            CalendarGrid(selectedDate: $selectedDate, displayedMonth: displayedMonth)
        }
        .background(.mainBtn)
    }
    
    private func changeMonth(by value: Int) {
        if let newMonth = Calendar.current.date(byAdding: .month, value: value, to: displayedMonth) {
            displayedMonth = newMonth
        }
    }
    
}

extension DateFormatter {
    static var monthYearFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "LLLL yyyy"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter
    }
    static var DateTimeYearFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy H:mm"
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.timeZone = .current
        return formatter
    }
}

// MARK: - Сетка календаря
struct CalendarGrid: View {
    @Binding var selectedDate: Date
    let displayedMonth: Date
    
    var body: some View {
        let days = makeDays()
        let columns = Array(repeating: GridItem(.flexible()), count: 7)
        
        LazyVGrid(columns: columns, spacing: 10) {
            ForEach(["ПН", "ВТ", "СР", "ЧТ", "ПТ", "СБ", "ВС"], id: \.self) { day in
                Text(day)
                    .font(.custom("Cygre-Bold", size: 18))
                    .foregroundColor(.white.opacity(0.8))
            }
            
            ForEach(days, id: \.self) { day in
                if day == Date.distantPast {
                    Color.clear
                        .frame(height: 30)
                } else {
                    Button {
                        selectedDate = day
                    } label: {
                        Text("\(Calendar.current.component(.day, from: day))")
                            .frame(maxWidth: .infinity, minHeight: 30)
                            .font(.custom("SFPro-Medium", size: 18))
                            .padding(6)
                            .background(Calendar.current.isDate(day, inSameDayAs: selectedDate) ? Color.white : Color.clear)
                            .foregroundColor(Calendar.current.isDate(day, inSameDayAs: selectedDate) ? .mainBtn : .white)
                            .clipShape(Circle())
                            
                    }
                }
            }
        }
    }
    
    private func makeDays() -> [Date] {
        let calendar = Calendar.current
        guard let monthInterval = calendar.dateInterval(of: .month, for: displayedMonth) else { return [] }
        
        var days: [Date] = []
        var current = monthInterval.start
        
        // День недели первого дня месяца (1 = воскресенье, 2 = понедельник и т.д.)
        let weekday = calendar.component(.weekday, from: current)
        
        // Сдвигаем так, чтобы неделя начиналась с понедельника
        let weekdayOffset = (weekday + 5) % 7  // делает понедельник = 0
        
        // Добавляем пустые "заглушки" до начала месяца
        for _ in 0..<weekdayOffset {
            days.append(Date.distantPast) // фиктивные даты
        }
        
        // Добавляем реальные дни месяца
        while current < monthInterval.end {
            days.append(current)
            current = calendar.date(byAdding: .day, value: 1, to: current)!
        }
        
        return days
    }
}

// MARK: - Кнопка стиля
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        if #available(iOS 26.0, *) {
            configuration.label
                .font(.system(size: 15, weight: .medium))
                .padding(.vertical,20)
                .background(.mainTitleFont.opacity(configuration.isPressed ? 0.8 : 1))
                .cornerRadius(30)
                .foregroundColor(.mainFontBtn)
                .shadow(color: Color.black.opacity(0.9), radius: 0, x: 0, y: 0)
                .glassEffect(.regular.interactive())
        } else {
            configuration.label
                .font(.system(size: 15, weight: .medium))
                .padding(.vertical, 20)
                .background(.mainTitleFont.opacity(configuration.isPressed ? 0.8 : 1))
                .cornerRadius(30)
                .foregroundColor(.mainFontBtn)
                .shadow(color: Color.black.opacity(0.9), radius: 0, x: 0, y: 0)
        }
    }
}


#Preview {
    PracticeView()
}

