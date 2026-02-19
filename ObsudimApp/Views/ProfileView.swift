//
//  ProfileView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 18.02.2026.
//

import SwiftUI
import Charts

struct ProfileInfo: Decodable{
    let id: String
    let username: String
    let email: String
    let city: String
    let company: String
    let online: Bool
    let gender: String
    let birth_date: String
    let phone_number: String
    let description: String
    let is_active: Bool?
    let department: String?
    let face_to_face: String?
    let role_id: Int
}

struct WeekScoreResponse: Decodable{
    let scores: [ScoreItem]
}

struct ScoreItem: Decodable{
    let date: String
    let score: Int
}

struct ChartScore: Identifiable{
    let id = UUID()
    let date: Date
    let score: Int
}

struct ScoreResponse: Decodable{
    let score: Int
}

import SwiftUI
import Charts

struct WeekChartView: View {
    
    let scores: [ChartScore]
    
    var body: some View {
        VStack {
            Chart {
                
                ForEach(scores) { item in
                    
                    // Вертикальные линии
                    RuleMark(
                        x: .value("Day", item.date)
                    )
                    .foregroundStyle(Color.blue.opacity(0.2))
                    
                    // Заливка
                    AreaMark(
                        x: .value("Day", item.date),
                        y: .value("Score", item.score)
                    )
                    .interpolationMethod(.catmullRom)
                    .foregroundStyle(
                        LinearGradient(
                            colors: [
                                Color.blue.opacity(0.4),
                                Color.blue.opacity(0.1)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    
                    // Линия
                    LineMark(
                        x: .value("Day", item.date),
                        y: .value("Score", item.score)
                    )
                    .interpolationMethod(.catmullRom)
                    .lineStyle(StrokeStyle(lineWidth: 3))
                    .foregroundStyle(Color.blue)
                    
                    // Точки
                    PointMark(
                        x: .value("Day", item.date),
                        y: .value("Score", item.score)
                    )
                    .symbolSize(80)
                    .foregroundStyle(Color.blue)
                }
            }
            .frame(height: 180)
            .chartYAxis {
                AxisMarks(position: .leading)
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .day)) { value in
                    AxisValueLabel {
                        if let date = value.as(Date.self) {
                            Text(shortWeekday(date))
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.15))
        .cornerRadius(20)
        .padding()
        
    }
    
    func shortWeekday(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "EE"
        return formatter.string(from: date).uppercased()
    }
}


struct ProfileView: View {
    let total: Int = 40
    var progress: CGFloat {
        total == 0 ? 0 : CGFloat(completed) / CGFloat(total)
    }
    
    @State private var completed: Int = 0
    @State private var username: String = "User"
    @State private var chartScores: [ChartScore] = []

        
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack(alignment: .leading){
                    Image(.profileFiller)
                        .resizable()
                        .scaledToFit()
//                        .overlay(alignment: .bottom) {
//                            LinearGradient(
//                                stops: [
//                                    .init(color: .mainBack, location: 0),
//                                    .init(color: .mainBack.opacity(0.5), location: 0.5),
//                                    .init(color: .clear, location: 0.8)
//                                ],
//                                startPoint: .bottom,
//                                endPoint: .top
//                            )
//                            .frame(height: 100)
//                        }
                    VStack(alignment: .leading){
                        Text(username)
                            .padding(.top, 30)
                            .font(.custom("Cygre-Regular", size: 32))
                            .foregroundStyle(.titleFont)

                        Text("Ментальное здоровье")
                            .padding(.top,5)
                            .font(.custom("Cygre-SemiBold", size: 20))
                            .foregroundStyle(.titleFont)
  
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
                        .frame(height: 54)
                        Text("Нужно набрать ещё \(total - completed) очков")
                            .font(.custom("Cygre-SemiBold", size: 16))
                            .foregroundStyle(.titleFont)
                        
                        WeekChartView(scores:  chartScores)
                            .padding(.bottom, 80)
                    }
                    .padding(.horizontal, 20)
                    
                    
                }
            }
            .ignoresSafeArea()
            .task {
                await fetchScore()
                await fetchWeekScores()
                await fetchProfInfo()
            }

        }
        
        

    }
    
    func fetchScore() async {
        do{
            let response: ScoreResponse = try await APIClient.shared.request(
                endpoint: "gamification/current-score",
                method: "GET",
                responseType: ScoreResponse.self
            )
            await MainActor.run {
                self.completed = response.score
            }
            print("Score: ", response)
        }
        catch{
            print("Error", error)
        }
        
        

    }
    
    func fetchProfInfo() async {
        do{
            let response: ProfileInfo = try await APIClient.shared.request(
                endpoint: "auth/me",
                method: "GET",
                responseType: ProfileInfo.self
            )
            await MainActor.run {
                self.username = response.username
            }
            print("Score: ", response)
        }
        catch{
            print("Error", error)
        }
        
        

    }
    
    func parseScores(_ response: WeekScoreResponse) -> [ChartScore] {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        return response.scores.compactMap {
            guard let date = formatter.date(from: $0.date) else { return nil }
            return ChartScore(date: date, score: $0.score)
        }
    }


    
    func fetchWeekScores() async {
        do {
            let response: WeekScoreResponse = try await APIClient.shared.request(
                endpoint: "gamification/weekly-scores",
                method: "GET",
                responseType: WeekScoreResponse.self
            )
            
            let parsed = parseScores(response)
            
            await MainActor.run {
                chartScores = fillWeek(scores: parsed)
            }
            
        } catch {
            print(error)
        }
    }
    
    func fillWeek(scores: [ChartScore]) -> [ChartScore] {
        let calendar = Calendar.current
        let today = Date()
        
        return (0..<7).map { offset in
            let date = calendar.date(byAdding: .day, value: -6 + offset, to: today)!
            
            let score = scores.first {
                calendar.isDate($0.date, inSameDayAs: date)
            }?.score ?? 0
            
            return ChartScore(date: date, score: score)
        }
    }
    
    
}



#Preview {
    ProfileView()
}


