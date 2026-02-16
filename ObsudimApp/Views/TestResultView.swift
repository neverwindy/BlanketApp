import SwiftUI

// MARK: - Helpers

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

// MARK: - API Models

struct TestResultRequest: Codable {
    let test_id: String
    let date: String
    let results: [Int]
}

struct TestResultResponse: Codable {
    let test_result_id: String
    let result: [ScaleResult]
}

struct ScaleResult: Codable, Identifiable {
    var id: String { scale_id }

    let scale_id: String
    let scale_title: String
    let score: Double
    let conclusion: String
    let color: String
    let user_recommendation: String
}

// MARK: - View

struct TestResultView: View {
    
    @Environment(\.dismiss) private var dismiss

    let testId: String
    let results: [Int]

    @State private var testResult: TestResultResponse?
    @State private var isLoading = true
    @State private var errorMessage: String?

    var body: some View {
        ScrollView {
            header
            
            if isLoading {
                ProgressView()
                    .padding(.top, 40)
                
            } else if let result = testResult {
                resultSummary(result)
                resultDetails(result)
                
            } else if let errorMessage {
                Text(errorMessage)
                    .foregroundColor(.red)
                    .padding()
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                }
            }
        }
        .task {
            await sendResults()
        }
    }

    // MARK: - UI

    private var header: some View {
        HStack {
            Text("Результат")
                .font(.custom("Cygre-SemiBold", size: 40))
                .foregroundStyle(.mainTitleFont)
                .padding(.leading, 20)
                .padding(.bottom, 20)
            Spacer()
        }
    }

    private func resultSummary(_ response: TestResultResponse) -> some View {
        VStack(spacing: 16) {
            ForEach(response.result) { scale in
                VStack(alignment: .leading, spacing: 8) {

                    ProgressBar(
                        value: scale.score / 100, // score = проценты
                        bgcolor: .mainFontBtn,
                        color: Color(hex: scale.color)
                    )

                    HStack {
                        Text(scale.scale_title)
                        Spacer()
                        Text("\(Int(scale.score))%")
                    }
                }
            }
        }
        .padding(20)
        .background(.foreignBtn)
        .cornerRadius(20)
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
    }

    private func resultDetails(_ response: TestResultResponse) -> some View {
        VStack(spacing: 24) {
            ForEach(response.result) { scale in
                VStack(alignment: .leading, spacing: 12) {

                    Text(scale.scale_title)
                        .font(.custom("SFPro-Bold", size: 18))
                        .foregroundStyle(.titleFont)

                    Text(scale.conclusion)
                        .font(.custom("SFPro-Medium", size: 14))
                        .foregroundStyle(.titleFont)

                    Text("Что делать дальше")
                        .font(.custom("SFPro-Bold", size: 16))

                    Text(scale.user_recommendation)
                        .padding()
                        .background(.mainFontBtn)
                        .cornerRadius(10)
                }
                .padding()
                .background(.foreignBtn)
                .cornerRadius(20)
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 40)
    }

    // MARK: - Network

    private func sendResults() async {
        isLoading = true
        errorMessage = nil

        let requestBody = TestResultRequest(
            test_id: testId,
            date: ISO8601DateFormatter().string(from: Date()),
            results: results
        )

        do {
            let response = try await APIClient.shared.request(
                endpoint: "tests/result",
                method: "POST",
                body: requestBody,
                responseType: TestResultResponse.self
            )

            await MainActor.run {
                self.testResult = response
                self.isLoading = false
            }

        } catch {
            print("Ошибка запроса /tests/result:", error)
            await MainActor.run {
                self.errorMessage = "Не удалось получить результат теста"
                self.isLoading = false
            }
        }
    }
}
