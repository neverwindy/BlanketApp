//import SwiftUI
//
//class AuthService {
//    static let shared = AuthService()
//    let baseURL = "https://сервер2.психолог.демо-стенд.рф"
//
//    func register(user: RegisterRequest, completion: @escaping (Result<Void, Error>) -> Void) {
//        guard let url = URL(string: "\(baseURL)/auth/register") else { return }
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//
//        do {
//            request.httpBody = try JSONEncoder().encode(user)
//            URLSession.shared.dataTask(with: request) { _, response, error in
//                if let error = error {
//                    completion(.failure(error))
//                } else {
//                    completion(.success(()))
//                }
//            }.resume()
//        } catch {
//            completion(.failure(error))
//        }
//    }
//
//    func login(credentials: LoginRequest, completion: @escaping (Result<String, Error>) -> Void) {
//        guard let url = URL(string: "\(baseURL)/auth/login") else { return }
//        var request = URLRequest(url: url)
//        request.httpMethod = "POST"
//        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
//
//        do {
//            request.httpBody = try JSONEncoder().encode(credentials)
//            URLSession.shared.dataTask(with: request) { data, _, error in
//                if let data = data {
//                    if let response = try? JSONDecoder().decode(AuthResponses.self, from: data) {
//                        completion(.success(response.token))
//                        return
//                    }
//                }
//                if let error = error {
//                    completion(.failure(error))
//                }
//            }.resume()
//        } catch {
//            completion(.failure(error))
//        }
//    }
//}
