//
//  ProfileView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 18.02.2026.
//

import SwiftUI
import Charts

struct ProfileInfo: Codable{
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

struct WeekScoreResponse: Codable{
    let scores: [ScoreItem]
}

struct ScoreItem: Codable{
    let date: String
    let score: Int
}

struct ChartScore {
    let date: Date
    let score: Int
}

struct ScoreResponse: Codable{
    let score: Int
}



struct ProfileView: View {
    let total: Int = 40
    var progress: CGFloat {
        total == 0 ? 0 : CGFloat(completed) / CGFloat(total)
    }
    
    @State private var completed: Int = 0
    @State private var profile: ProfileInfo?
    @State private var chartScores: [ChartScore] = []

        
    
    var body: some View {
            ZStack{
                ScrollView(showsIndicators: false){
                    VStack(alignment: .leading, spacing: 0){
                        Image(.profileFiller)
                            .resizable()
                            .clipped()
                            .scaledToFill()
                            .frame(maxWidth: UIScreen.main.bounds.width, maxHeight: UIScreen.main.bounds.height/1.7)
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
                            Text(profile?.username ?? " ")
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
                            
                            Text("Непрерывная забота")
                                .padding(.top,5)
                                .font(.custom("Cygre-SemiBold", size: 20))
                                .foregroundStyle(.titleFont)
                            
                            CustomWeekChart(values: chartValues(from: chartScores), days: chartDays(from: chartScores))
                                .padding(.bottom, 80)
                        }
                        .padding(.horizontal, 20)
                        
                        
                    }
                }
                .ignoresSafeArea()
                .task {
                    if let cachedProfile = load(ProfileInfo.self, key: "profile"){
                        self.profile = cachedProfile
                    }
                    if let cachedScore = load(ScoreResponse.self, key: "score"){
                        self.completed = cachedScore.score
                    }
                    if let cachedWeek = load(WeekScoreResponse.self, key: "weekscore"){
                        let parsed = parseScores(cachedWeek)
                        self.chartScores = fillWeek(scores: parsed)
                    }
                    await fetchProfInfo()
                    await fetchScore()
                    await fetchWeekScores()
                    
                }
                .background(.mainBack)
            
        }
            .ignoresSafeArea()
            .toolbarBackground(.hidden, for: .navigationBar)

        
        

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
            save(response, key: "score")
            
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
                self.profile = response
            }
            save(response, key: "profile")
            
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
            
            save(response, key: "weekscore")
            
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
    
    func chartValues(from scores: [ChartScore]) -> [CGFloat] {
        scores.map { CGFloat($0.score) }
    }

    func chartDays(from scores: [ChartScore]) -> [String] {
        
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "EE" // П В С ...
        
        return scores.map {
            formatter.string(from: $0.date).uppercased()
        }
    }
    
    
}



#Preview {
    ProfileView()
}


