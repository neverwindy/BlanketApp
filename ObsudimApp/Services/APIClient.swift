import Foundation
import SwiftUI

class APIClient {
    static let shared = APIClient()
    
    @AppStorage("access_token") private var accessToken: String = ""
    @AppStorage("refresh_token") private var refreshToken: String = ""
    
    private init() {}
    
    /// Универсальный метод запроса
    func request<T: Decodable>(
        endpoint: String,
        method: String = "GET",
        body: Encodable? = nil,
        responseType: T.Type
    ) async throws -> T {
        
        guard let url = URL(string: "https://xn--b1afb6bcb.xn--d1acsjd4h.tech/\(endpoint)") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        // Добавляем токен если он есть
        if !accessToken.isEmpty {
            request.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        }
        
        if let body = body {
            request.httpBody = try JSONEncoder().encode(body)
        }
        
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        #if DEBUG
        print("RAW RESPONSE from \(endpoint):")
        if let json = String(data: data, encoding: .utf8) {
            print(json)
        }
        #endif

        
        // Если access_token истёк
        if httpResponse.statusCode == 401 {
            // Попытка обновить токен
            try await refreshAccessToken()
            // Повторный запрос с новым токеном
            return try await self.request(endpoint: endpoint, method: method, body: body, responseType: responseType)
        }
        
        // Создаём decoder
        let decoder = JSONDecoder()

        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSS"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)

        decoder.dateDecodingStrategy = .formatted(formatter)

        // Декодим
        return try decoder.decode(T.self, from: data)
    }
    
    /// Метод обновления токена
    private func refreshAccessToken() async throws {
        guard !refreshToken.isEmpty,
              let url = URL(string: "https://xn--b1afb6bcb.xn--d1acsjd4h.tech/auth/refresh-token") else {
            throw URLError(.userAuthenticationRequired)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        let body = ["refresh_token": refreshToken]
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.userAuthenticationRequired)
        }
        
        struct RefreshResponse: Codable {
            let access_token: String
            let refresh_token: String
        }
        
        let refreshResponse = try JSONDecoder().decode(RefreshResponse.self, from: data)
        self.accessToken = refreshResponse.access_token
        self.refreshToken = refreshResponse.refresh_token
    }
}
