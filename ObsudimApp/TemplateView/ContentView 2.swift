import SwiftUI

struct ContentView2: View {
    var body: some View {
        HStack{
            if #available(iOS 26.0, *) {
                Button {
                    Task {
                        print("Est contact")
                    }
                } label:
                {
                    Text("Всё понял!")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .font(.custom("Cygre-Semibold", size: 16))
                        .foregroundColor(.foreignFontBtn)

                }
                .buttonStyle(.glassProminent)

                .tint(.mainFontBtn)
                
                Button {
                    Task {
                        print("Est contact")
                    }
                } label:
                {
                    Text("Далее")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .font(.custom("Cygre-Semibold", size: 16))
                        .foregroundColor(.profile)
                }
                .buttonStyle(.glassProminent)
                .tint(.mainBtn)
            } else {
                Button {
                    Task {
                        print("Est contact")
                    }
                } label:
                {
                    Text("Всё понял!")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .font(.custom("Cygre-Semibold", size: 16))
                        .foregroundColor(.foreignFontBtn)

                }
                .buttonStyle(.borderedProminent)

                .tint(.mainFontBtn)
                
                Button {
                    Task {
                        print("Est contact")
                    }
                } label:
                {
                    Text("Далее")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .font(.custom("Cygre-Semibold", size: 16))
                        .foregroundColor(.profile)
                }
                .buttonStyle(.borderedProminent)
                .tint(.mainBtn)
            }
        }
        .frame(height: 48)
        .padding(.horizontal, 20)
        .padding(.bottom, 30)
    }
}










//import SwiftUI
//
//struct LoginView1: View {
//    @State private var email = ""
//    @State private var password = ""
//    @State private var showAlert = false
//    @State private var alertMessage = ""
//    @State private var authService = AuthService()
//
//    var body: some View {
//        NavigationView {
//            ZStack {
//                // Заголовочное изображение
//                Image("headerImage")
//                    .resizable()
//                    .aspectRatio(contentMode: .fit)
//                    .clipped()
//                    .scaleEffect(3)
//                    .offset(x: -200, y: -350)
//                ZStack(alignment: .bottom){
//                    VStack{
//                        Spacer()
//                        VStack(spacing: 20) {
//                            Text("У вас есть аккаунт?")
//                                .foregroundStyle(.titleFont)
//                                .font(.title)
//                                .fontWeight(.bold)
//                                .padding(.top, 20)
//                            
//                            
//                            TextField("Почта", text: $email)
//                                .textFieldStyle(RoundedBorderTextFieldStyle())
//                                .frame(maxWidth: .infinity)
//                                .padding(.horizontal)
//                            
//                            SecureField("Пароль", text: $password)
//                                .textFieldStyle(RoundedBorderTextFieldStyle())
//                                .frame(maxWidth: .infinity)
//                                .padding(.horizontal)
//                            
//                            Text("Не помню пароль")
//                                .foregroundStyle(.mainBtn)
//                                .cornerRadius(10)
//                            
//                            Button(action: {
//                                login()
//                            }) {
//                                Text("Войти")
//                                    .foregroundStyle(.white)
//                                    .padding()
//                                    .frame(maxWidth: .infinity)
//                                    .background(Color(red: 53/255, green: 85/255, blue: 212/255)) // RGBA(53, 85, 212, 1)
//                                    .cornerRadius(10)
//                            }
//                            
//                            NavigationLink(destination: ContentView1()) {
//                                Text("Зарегистрироваться")
//                                    .foregroundStyle(.foreignFontBtn)
//                                    .padding()
//                                    .frame(maxWidth: .infinity)
//                                    .background(Color.foreignBtn)
//                                    .cornerRadius(10)
//                            }
//                            .padding(.top, 20)
//                        }
//                        .padding()
//                        .background(Color.white)
//                        .cornerRadius(20)
//                        .shadow(radius: 10)
//                        
//                    }
//                    
//                }
//                .alert(isPresented: $showAlert) {
//                    Alert(title: Text("Информация"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
//                }
//            }
//        }
//    }
//
//    private func login() {
//        let user = LoginUser(email: email, password: password)
//        authService.login(user: user) { result in
//            switch result {
//            case .success(let authResponse):
//                alertMessage = "Вход выполнен успешно. Токен: \(authResponse.access_token)"
//                showAlert = true
//            case .failure(let error):
//                alertMessage = "Ошибка входа: \(error.localizedDescription)"
//                showAlert = true
//            }
//        }
//    }
//}
//
//struct RegisterView21: View {
//    @State private var name = ""
//    @State private var birthdate = ""
//    @State private var gender = ""
//    @State private var city = ""
//    @State private var email = ""
//    @State private var password = ""
//    @State private var showAlert = false
//    @State private var alertMessage = ""
//    @State private var authService = AuthService()
//
//    var body: some View {
//        ZStack {
//            // Заголовочное изображение
//            Image("headerImage")
//                .resizable()
//                .aspectRatio(contentMode: .fit)
//                .clipped()
//                .scaleEffect(3)
//                .offset(x: -200, y: -350)
//
//            VStack {
//                Spacer()
//                VStack(spacing: 20) {
//                    Text("Укажите свои данные")
//                        .font(.title) // Уменьшаем размер шрифта
//                        .fontWeight(.bold)
//                        .frame(maxWidth: .infinity, alignment: .leading) // Выравнивание по левому краю
//                        .padding(.top, 20)
//
//                    TextField("Имя", text: $email)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .frame(maxWidth: .infinity) // Выравнивание по ширине
//                        .padding(.horizontal)
//    
//
//                    SecureField("Дата рождения", text: $birthdate)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .frame(maxWidth: .infinity) // Выравнивание по ширине
//                        .padding(.horizontal)
//                    HStack() {
//                        Button(action: {
//                            ChoiceGender()
//                        }) {
//                            Text("Мужской")
//                                .foregroundStyle(.foreignFontBtn)
//                                .padding()
//                                .frame(maxWidth: .infinity)
//                                .background(.foreignBtn)
//                                .cornerRadius(10)
//                        }
//                        Button(action: {
//                            ChoiceGender()
//                        }) {
//                            Text("Женский")
//                                .foregroundStyle(.foreignFontBtn)
//                                .padding()
//                                .frame(maxWidth: .infinity)
//                                .background(.foreignBtn)
//                                .cornerRadius(10)
//                        }
//                    }
//                    
//                    TextField("Город", text: $email)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .frame(maxWidth: .infinity) // Выравнивание по ширине
//                        .padding(.horizontal)
//                    
//                    NavigationLink(destination: ContentView1()) {
//                        Text("Далее")
//                            .foregroundStyle(Color.mainBtn)
//                            .padding()
//                            .frame(maxWidth: .infinity)
//                            .background(Color(red: 235/255, green: 238/255, blue: 255/255)) // RGBA(235, 238, 255, 1)
//                            .cornerRadius(10)
//                    }
//                    .padding(.top, 20)
//                }
//                .padding()
//                .background(Color.white)
//                .cornerRadius(20)
//                .shadow(radius: 10)
//              
//            }
//        }
//        .alert(isPresented: $showAlert) {
//            Alert(title: Text("Информация"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
//        }
//    }
//
//
//        
//        
//        
//        
//        
//        
//        
////        ZStack{
////            
////            Image("headerImage")
////                .resizable()
////                .aspectRatio(contentMode: .fit)
////                .clipped()
////                .scaleEffect(3)
////                .offset(x: -200, y: -350)
////
////            
////            VStack(spacing: 20) {
////                Spacer()
////                Spacer()
////                Text("У вас есть аккаунт?")
////                    .font(.title) // Уменьшаем размер шрифта
////                    .fontWeight(.bold)
////                    .frame(maxWidth: .infinity, alignment: .leading) // Выравнивание по левому краю
////                    .padding(.bottom, 20)
////        
////
////                TextField("Имя", text: $name)
////                    .textFieldStyle(RoundedBorderTextFieldStyle())
////                    .frame(maxWidth: .infinity) // Выравнивание по ширине
////                    .padding(.horizontal)
////
////                TextField("Дата рождения", text: $birthdate)
////                    .textFieldStyle(RoundedBorderTextFieldStyle())
////                    .frame(maxWidth: .infinity) // Выравнивание по ширине
////                    .padding(.horizontal)
////                HStack() {
////                    Button(action: {
////                        ChoiceGender()
////                    }) {
////                        Text("Мужской")
////                            .foregroundStyle(.white)
////                            .padding()
////                            .frame(maxWidth: .infinity)
////                            .background(Color.gray)
////                            .cornerRadius(10)
////                    }
////                    Button(action: {
////                        ChoiceGender()
////                    }) {
////                        Text("Женский")
////                            .foregroundStyle(.white)
////                            .padding()
////                            .frame(maxWidth: .infinity)
////                            .background(Color.gray)
////                            .cornerRadius(10)
////                    }
////                }
////
//////                TextField("Город", text: $city)
//////                    .textFieldStyle(RoundedBorderTextFieldStyle())
//////                    .frame(maxWidth: .infinity) // Выравнивание по ширине
//////                    .padding(.horizontal)
//////
//////                TextField("Почта", text: $email)
//////                    .textFieldStyle(RoundedBorderTextFieldStyle())
//////                    .frame(maxWidth: .infinity) // Выравнивание по ширине
//////                    .padding(.horizontal)
//////
//////                SecureField("Пароль", text: $password)
//////                    .textFieldStyle(RoundedBorderTextFieldStyle())
//////                    .frame(maxWidth: .infinity) // Выравнивание по ширине
//////                    .padding(.horizontal)
////
////                Button(action: {
////                    register()
////                }) {
////                    Text("Далее")
////                        .foregroundStyle(.white)
////                        .padding()
////                        .frame(maxWidth: .infinity)
////                        .background(Color.blue)
////                        .cornerRadius(10)
////                }
////
////                Spacer() // Пустое пространство для выравнивания
////            }
////            .padding()
////            .alert(isPresented: $showAlert) {
////                Alert(title: Text("Информация"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
////            }
////        }
////        .padding()
////        .background(Color.white)
////        .cornerRadius(20)
////        .shadow(radius: 10)
////        
////    }
//
//
//
//
//
//    private func register() {
//        let user = User(name: name, birthdate: birthdate, gender: gender, city: city, email: email, password: password)
//        authService.register(user: user) { result in
//            switch result {
//            case .success(let message):
//                alertMessage = message
//                showAlert = true
//            case .failure(let error):
//                alertMessage = "Ошибка регистрации: \(error.localizedDescription)"
//                showAlert = true
//            }
//        }
//    }
//}
//    private func ChoiceGender(){
//        print("1")
//}
//
//struct RegisterView22: View {
//    @State private var name = ""
//    @State private var birthdate = ""
//    @State private var gender = ""
//    @State private var city = ""
//    @State private var email = ""
//    @State private var password = ""
//    @State private var showAlert = false
//    @State private var alertMessage = ""
//    @State private var authService = AuthService()
//    
//    var body: some View {
//        ZStack {
//            Image("headerImage")
//                .resizable()
//                .aspectRatio(contentMode: .fit)
//                .clipped()
//                .scaleEffect(3)
//                .offset(x: -200, y: -350)
//            
//            VStack {
//                Spacer()
//                VStack(spacing: 20) {
//                    Text("Осталось чуть-чуть")
//                        .font(.title) // Уменьшаем размер шрифта
//                        .fontWeight(.bold)
//                        .frame(maxWidth: .infinity, alignment: .leading) // Выравнивание по левому краю
//                        .padding(.top, 20)
//                    
//                    Text("Почта и телефон нужны для напоминаний о необходимости пройти практику или записать впечатления о дне")
//                        .font(.headline)
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                        .padding(.top, 20)
//                    
//                    TextField("Имя", text: $name)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .frame(maxWidth: .infinity) // Выравнивание по ширине
//                        .padding(.horizontal)
//                    
//                    
//                    TextField("+7 (000) 000 00 00", text: $birthdate)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .frame(maxWidth: .infinity) // Выравнивание по ширине
//                        .padding(.horizontal)
//                        .keyboardType(.phonePad)
//                    
//                    SecureField("Пароль", text: $password)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .frame(maxWidth: .infinity) // Выравнивание по ширине
//                        .padding(.horizontal)
//                    SecureField("Повторите пароль", text: $email)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .frame(maxWidth: .infinity) // Выравнивание по ширине
//                        .padding(.horizontal)
//                    
//                    NavigationLink(destination: ContentView1()) {
//                        Text("Зарегистрироваться")
//                            .foregroundStyle(Color.mainBtn)
//                            .padding()
//                            .frame(maxWidth: .infinity)
//                            .background(Color(red: 235/255, green: 238/255, blue: 255/255)) // RGBA(235, 238, 255, 1)
//                            .cornerRadius(10)
//                    }
//                    .padding(.top, 20)
//                }
//                .padding()
//                .background(Color.white)
//                .cornerRadius(20)
//                .shadow(radius: 10)
//                
//            }
//        }
//        .alert(isPresented: $showAlert) {
//            Alert(title: Text("Информация"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
//        }
//    }
//}
//
//
//// Пример использования
//struct ContentView2: View {
//    var body: some View {
//        LoginView1()
//    }
//}
//
struct ContentView_Previews2: PreviewProvider {
    static var previews: some View {
        ContentView2()
            
    }
}
//
//
