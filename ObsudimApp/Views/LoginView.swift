//
//  LoginView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 04.06.2025.
//

import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = AuthViewModel()
    @State private var email = "a@a.a"
    @State private var password = "aaaaaa"
    @State private var isLoggedIn = false
    
    var body: some View {
        if viewModel.isAuthenticated {
            NavigationTabView()
        }
        else {
            NavigationStack{
                ZStack {
                    Image("headerImage")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .clipped()
                        .scaleEffect(3)
                        .offset(x: -200, y: -350)
                    ZStack(alignment: .bottom){
                        VStack{
                            Spacer()
                            VStack() {
                                HStack {
                                    Text("У вас есть аккаунт?")
                                        .foregroundStyle(.titleFont)
                                        .padding(.leading, 5)
                                        .font(.custom("SFPro-Bold", size: 24))
                                    
                                    Spacer()
                                }
                                
                                ZStack{
                                    Rectangle()
                                        .cornerRadius(20)
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.horizontal,5)
                                        .foregroundStyle(Color(.foreignBtn))
                                    if email.isEmpty {
                                        HStack {
                                            Text("Почта")
                                                .frame(height: 52)
                                                .padding(.leading,16)
                                                .font(.custom("SFPro-Medium", size: 14))
                                                .foregroundStyle(Color(.notSelectedTab))
                                            Spacer()
                                        }
                                    }
                                    TextField("", text: $email)
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.leading,16)
                                        .font(.custom("SFPro-Medium", size: 14))
                                }
                                ZStack{
                                    Rectangle()
                                        .cornerRadius(20)
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.horizontal,5)
                                        .foregroundStyle(Color(.foreignBtn))
                                    if password.isEmpty {
                                        HStack {
                                            Text("Пароль")
                                                .frame(height: 52)
                                                .padding(.leading,16)
                                                .font(.custom("SFPro-Medium", size: 14))
                                                .foregroundStyle(Color(.notSelectedTab))
                                            Spacer()
                                        }
                                    }
                                    SecureField("", text: $password)
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.leading,16)
                                        .font(.custom("SFPro-Medium", size: 14))
                                }
                                
                                Text("Не помню пароль")
                                    .foregroundStyle(.mainBtn)
                                    .font(.custom("SFPro-Medium", size: 14))
                                    .padding(.top, 10)
                                    .padding(.bottom, 30)
                                
                                Button(action: {
                                    viewModel.login(email: email, password: password)
                                }) {
                                    Text("Войти")
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.horizontal,5)
                                        .background(Color(.mainBtn))
                                        .foregroundStyle(Color(.mainFontBtn))
                                        .font(.custom("SFPro-Bold", size: 14))
                                        .cornerRadius(20)
                                    
                                    
                                }

                                
                                NavigationLink(destination: RegisterView()) {
                                    Text("Зарегистрироваться")
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.horizontal,5)
                                        .background(Color(.selectedBtn))
                                        .foregroundStyle(Color(.foreignFontBtn))
                                        .font(.custom("SFPro-Bold", size: 14))
                                        .cornerRadius(20)
                                }
                                .padding(.top, 20)
                            }
                            .padding(20)
                            .background(Color.white)
                            .cornerRadius(40)
                        }
                    }
                }
            }
            .navigationTitle("")
            .fullScreenCover(isPresented: $viewModel.isAuthenticated) {
                NavigationTabView()
                
            }
        }
    }
}

struct LoginRequest: Codable {
    let email: String
    let password: String
}

// MARK: - Модель ответа
struct LoginResponse: Codable {
    let access_token: String
    let refresh_token: String
}

// MARK: - ViewModel
class AuthViewModel: ObservableObject {
    @AppStorage("access_token") var accessToken: String = ""
    @AppStorage("refresh_token") var refreshToken: String = ""
    @Published var isAuthenticated = false
    @Published var errorMessage: String?

    init(){
        if !accessToken.isEmpty {
            isAuthenticated = true
        }
    }
    
    func login(email: String, password: String) {
        guard let url = URL(string: "https://xn--b1afb6bcb.xn--d1acsjd4h.tech/auth/login") else { return }

        let requestData = LoginRequest(email: email, password: password)

        guard let body = try? JSONEncoder().encode(requestData) else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = body

        URLSession.shared.dataTask(with: request) { data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    self.errorMessage = "Ошибка: \(error.localizedDescription)"
                    return
                }

                guard let data = data else {
                    self.errorMessage = "Нет данных от сервера"
                    return
                }

                do {
                    let loginResponse = try JSONDecoder().decode(LoginResponse.self, from: data)
                    self.accessToken = loginResponse.access_token
                    self.refreshToken = loginResponse.refresh_token
                    self.isAuthenticated = true
                } catch {
                    self.errorMessage = "Ошибка парсинга ответа"
                }
            }
        }.resume()
    }
}


#Preview {
    let viewModel = AuthViewModel()
    let tabbarVM = TabBarViewModel()
    return LoginView()
        .environmentObject(viewModel)
        .environmentObject(tabbarVM)
}
