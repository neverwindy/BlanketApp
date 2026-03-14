import SwiftUI

struct TestScreen: View {

    @EnvironmentObject var authViewModel: AuthViewModel
    @EnvironmentObject var tabbarVM: TabBarViewModel
    @Environment(\.dismiss) private var dismiss

    let apiurl = "https://xn--b1afb6bcb.xn--d1acsjd4h.tech/tests/"
    public var testid = "c9386cd7-4f63-4cbb-af35-54829ef9c14b"
    @State private var error: String?

    struct TestQuestion: Decodable {
        let id: String
        let text: String
        let opposite_text: String?
        let number: Int
        let test_id: String
        let answer_choices: [AnswerChoice]
    }

    struct AnswerChoice: Decodable, Identifiable {
        let id: String
        let text: String
        let score: Int
    }

    @State private var testData: [TestQuestion] = []
    @State private var currentQuestionIndex: Int = 0
    @State private var selectedScores: [Int?] = []
    @State private var showResultView = false

    var body: some View {
        VStack {
            if !testData.isEmpty {
                let question = testData[currentQuestionIndex]

                VStack {
                    Spacer()

                    QuestionView(
                        question: question,
                        currentScore: selectedScores[currentQuestionIndex],
                        onSelect: { score in
                            selectedScores[currentQuestionIndex] = score
                        },
                        isLast: currentQuestionIndex == testData.count - 1,
                        onNext: { currentQuestionIndex += 1 }
                        
                        
                    )

                    Spacer()

                    Text("\(currentQuestionIndex + 1) из \(testData.count)")
                        .font(.custom("SFPro-Bold", size: 14))
                        .padding()
                        .background(Color.foreignBtn)
                        .cornerRadius(20)

                    NavigationButtonsView(
                        canGoBack: currentQuestionIndex > 0,
                        canGoForward: selectedScores[currentQuestionIndex] != nil,
                        isLast: currentQuestionIndex == testData.count - 1,
                        onBack: { currentQuestionIndex -= 1 },
                        onNext: { currentQuestionIndex += 1 },
                        onFinish: { showResultView = true }
                    )

                    .fullScreenCover(isPresented: $showResultView, onDismiss: {
                        dismiss()
                    }) {
                        NavigationStack{
                            TestResultView(
                                testId: testid,
                                results: selectedScores.compactMap { $0 }
                            )
                        }
                    }
                }
            } else {
                ProgressView()
            }
        }
//        .onAppear {
//            tabbarVM.isTabBarVisible = false
//        }
//        .onDisappear {
//            tabbarVM.isTabBarVisible = true
//        }
        .task {
            await fetchTests()
        }
    }

    func fetchTests() async {
        guard let url = URL(string: apiurl + testid + "/questions/answers") else {
            print("Неверный URL")
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        let token = authViewModel.accessToken
        request.setValue(token, forHTTPHeaderField: "refresh_token")

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let decoded = try JSONDecoder().decode([TestQuestion].self, from: data)
            testData = decoded
            self.selectedScores = Array(repeating: nil, count: decoded.count)
        } catch {
            print("Ошибка при декодировании: \(error)")
        }
    }
    
    func fetchQuestions() async {
        do{
            let questions: [TestQuestion] = try await APIClient.shared.request(
                endpoint: testid + "/questions/answers",
                method: "GET",
                responseType: [TestQuestion].self
            )
            await MainActor.run {
                self.testData = questions
            }
            print("Theory: ", questions)
        }
        catch{
            print("Error", error)
        }
        
        

    }
}
