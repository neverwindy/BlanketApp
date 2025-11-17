//struct LoginRequest: Codable {
//    let email: String
//    let password: String
//}
//
//// MARK: - Модель ответа
//struct LoginResponse: Codable {
//    let access_token: String
//    let refresh_token: String
//}
//
//// MARK: - ViewModel
//class AuthViewModel: ObservableObject {
//    @AppStorage("access_token") var accessToken: String = ""
//    @AppStorage("refresh_token") var refreshToken: String = ""
//    @Published var isAuthenticated = false
//    @Published var errorMessage: String?
//
//    func login(email: String, password: String) {
//        guard let url = URL(string: "https://yourapi.com/login") else { return }
//
//        let requestData = LoginRequest(email: email, password: password)
//
//        guard let body = try? JSONEncoder().encode(requestData) else { return }
//
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//        request.httpBody = body
//
//        URLSession.shared.dataTask(with: request) { data, response, error in
//            DispatchQueue.main.async {
//                if let error = error {
//                    self.errorMessage = "Ошибка: \(error.localizedDescription)"
//                    return
//                }
//
//                guard let data = data else {
//                    self.errorMessage = "Нет данных от сервера"
//                    return
//                }
//
//                do {
//                    let loginResponse = try JSONDecoder().decode(LoginResponse.self, from: data)
//                    self.accessToken = loginResponse.access_token
//                    self.refreshToken = loginResponse.refresh_token
//                    self.isAuthenticated = true
//                } catch {
//                    self.errorMessage = "Ошибка парсинга ответа"
//                }
//            }
//        }.resume()
//    }
//}
