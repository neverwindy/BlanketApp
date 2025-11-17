//
//  TestResultView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 27.06.2025.
//

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        var int = UInt64()
        Scanner(string: hex).scanHexInt64(&int)

        let r, g, b: UInt64
        (r, g, b) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)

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
    var bgcolor: Color = .black
    var color: Color = .blue
    var height: CGFloat = 44

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: 10)
                    .fill(bgcolor)
                RoundedRectangle(cornerRadius: 10)
                    .fill(color)
                    .frame(width: CGFloat(value) * geometry.size.width)
            }
        }
        .frame(height: height)
    }
}


struct TestResultResponse: Codable {
    let test_id: String
    let result: [ScaleResult]
}

struct ScaleResult: Codable, Identifiable {
    var id: String { scale_id }
    let scale_id: String
    let scale_title: String
    let score: Int
    let max_score: Int
    let conclusion: String
    let color: String
    let user_recommendation: String
}

struct TestResultView: View {
    public var results: [Int] = [1, 2, 3, 4]
    public var testId: String = "ferferf"
    
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var isSent = false
    @State private var errorMessage: String?
    @State private var testResult: TestResultResponse?
    @State private var isLoading = true
    
    var body: some View {
        NavigationStack {
            ScrollView {
                header
                if let result = testResult {
                    resultSummary(result)
                    resultDetails(result)
                }
            }
        }
        .onAppear {
            Task { await sendResults() }
        }
    }
    
    // MARK: - Subviews
    
    private var header: some View {
        HStack {
            Text("Результат")
                .padding(.leading, 20)
                .padding(.bottom, 20)
                .font(.custom("Cygre-SemiBold", size: 40))
                .fontWeight(.bold)
                .foregroundStyle(.mainTitleFont)
            Spacer()
        }
    }
    
    private func resultSummary(_ result: TestResultResponse) -> some View {
        VStack {
            ForEach(result.result) { scale in
                VStack(alignment: .leading) {
                    ProgressBar(
                        value: Double(scale.score) / Double(scale.max_score),
                        bgcolor: Color(.mainFontBtn),
                        color: Color(hex: scale.color)
                    )
                    HStack {
                        Text(scale.scale_title)
                        Spacer()
                        Text("\(Int((Double(scale.score) / Double(scale.max_score)) * 100))%")
                    }
                }
                .padding(20)
            }
        }
        .padding(.horizontal, 20)
        .background(.foreignBtn)
        .cornerRadius(20)
        .padding(.bottom, 20)
    }
    
    private func resultDetails(_ result: TestResultResponse) -> some View {
        VStack {
            Text("ID результата: \(result.test_id)")
            ForEach(result.result) { scale in
                VStack(alignment: .leading) {
                    Text(scale.scale_title)
                        .font(.custom("SFPro-Bold", size: 18))
                        .padding(.vertical, 5)
                        .foregroundStyle(.titleFont)
                    Text(scale.conclusion)
                        .font(.custom("SFPro-Medium", size: 14))
                        .foregroundStyle(.titleFont)
                        .padding(.bottom, 30)
                    Text("Что делать дальше")
                        .padding(.bottom, 10)
                    Text(scale.user_recommendation)
                        .padding(.vertical, 10)
                        .padding(.horizontal, 16)
                        .background(.mainFontBtn)
                        .cornerRadius(8)
                }
                .background(.foreignBtn)
                .cornerRadius(20)
                .padding(.bottom, 30)
            }
        }
        .padding()
    }
    
    // MARK: - Network
    
    func sendResults() async {
        guard let url = URL(string: "https://сервер2.психолог.демо-стенд.рф/tests/result") else {
            errorMessage = "Неверный URL"
            return
        }
        
        let dateISO = ISO8601DateFormatter().string(from: Date())
        let payload: [String: Any] = [
            "test_id": testId,
            "date": dateISO,
            "results": results
        ]
        
        guard let jsonData = try? JSONSerialization.data(withJSONObject: payload) else {
            errorMessage = "Ошибка формирования JSON"
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(authViewModel.refreshToken, forHTTPHeaderField: "access_token")
        request.httpBody = jsonData
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let decoded = try JSONDecoder().decode(TestResultResponse.self, from: data)
            self.testResult = decoded
        } catch {
            errorMessage = "Ошибка: \(error.localizedDescription)"
        }
    }
}
