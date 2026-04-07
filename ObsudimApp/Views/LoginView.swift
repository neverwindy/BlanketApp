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
                                
                                CustomInputField(placeholder: "Почта", text: "",vartext: email)
                                CustomInputField(placeholder: "Пароль", text: "",vartext: password)
                                
                                Text("Не помню пароль")
                                    .foregroundStyle(.linkReg)
                                    .font(.custom("SFPro-Medium", size: 14))
                                    .padding(.top, 10)
                                    .padding(.bottom, 30)
                                
                                Button(action: {
                                    viewModel.login(email: email, password: password)
                                }) {
                                    Text("Войти")
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.horizontal,5)
                                        .background(.mainBtn)
                                        .foregroundStyle(.profile)
                                        .font(.custom("SFPro-Bold", size: 14))
                                        .cornerRadius(20)
                                    
                                    
                                }

                                
                                NavigationLink(destination: RegisterView()) {
                                    Text("Зарегистрироваться")
                                        .frame(maxWidth: .infinity,maxHeight: 52)
                                        .padding(.horizontal,5)
                                        .background(Color(.foreignBtn))
                                        .foregroundStyle(Color(.foreignFontBtn))
                                        .font(.custom("SFPro-Bold", size: 14))
                                        .cornerRadius(20)
                                }
                                .padding(.top, 20)
                            }
                            .padding(20)
                            .background(.mainBack)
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

struct LoginResponse: Codable {
    let access_token: String
    let refresh_token: String
}

// MARK: -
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
                    self.isAuthenticated = false
                    return
                }

                guard let data = data else {
                    self.errorMessage = "Нет данных от сервера"
                    self.isAuthenticated = false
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
