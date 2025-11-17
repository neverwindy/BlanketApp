//
//  RegisterView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 04.06.2025.
//

import SwiftUI

struct RegisterView: View {
//    @State private var user = RegisterRequest(
//        username: "", birth_date: "", gender: "", city: "",
//        email: "", phone_number: "", password: "", confirm_password: ""
//    )
//    @State private var message: String?

    var body: some View {
        NavigationStack{
//            ZStack {
//                Image("headerImage")
//                    .resizable()
//                    .aspectRatio(contentMode: .fit)
//                    .clipped()
//                    .scaleEffect(3)
//                    .offset(x: -200, y: -350)
//                ZStack(alignment: .bottom){
//                    
//                    VStack{
//                        Spacer()
//                        VStack() {
//                            HStack {
//                                Text("Укажите свои данные")
//                                    .foregroundStyle(.titleFont)
//                                    .padding(.leading, 5)
//                                    .font(.custom("SFPro-Bold", size: 24))
//                                
//                                Spacer()
//                            }
//                            .padding(.bottom, 20)
//                            
//                            ZStack{
//                                Rectangle()
//                                    .cornerRadius(20)
//                                    .frame(maxWidth: .infinity,maxHeight: 52)
//                                    .padding(.horizontal,5)
//                                    .foregroundStyle(Color(.foreignBtn))
//                                if user.username.isEmpty {
//                                    HStack {
//                                        Text("Имя")
//                                            .frame(height: 52)
//                                            .padding(.leading,16)
//                                            .font(.custom("SFPro-Medium", size: 14))
//                                            .foregroundStyle(Color(.notSelectedTab))
//                                        Spacer()
//                                    }
//                                }
//                                TextField("", text: $user.username)
//                                    .frame(maxWidth: .infinity,maxHeight: 52)
//                                    .padding(.leading,16)
//                                    .font(.custom("SFPro-Medium", size: 14))
//                            }
//                            .padding(.bottom, 10)
//                            
//                            ZStack{
//                                Rectangle()
//                                    .cornerRadius(20)
//                                    .frame(maxWidth: .infinity,maxHeight: 52)
//                                    .padding(.horizontal,5)
//                                    .foregroundStyle(Color(.foreignBtn))
//                                if user.birth_date.isEmpty {
//                                    HStack {
//                                        Text("Дата рождения")
//                                            .frame(height: 52)
//                                            .padding(.leading,16)
//                                            .font(.custom("SFPro-Medium", size: 14))
//                                            .foregroundStyle(Color(.notSelectedTab))
//                                        Spacer()
//                                    }
//                                }
//                                TextField("", text: $user.birth_date)
//                                    .frame(maxWidth: .infinity,maxHeight: 52)
//                                    .padding(.leading,16)
//                                    .font(.custom("SFPro-Medium", size: 14))
//                            }
//                            .padding(.bottom, 10)
//                            HStack() {
//                                Button(action: {
//                                    user.gender = "Мужской"
//                                }) {
//                                    Text("Мужской")
//                                        .font(.custom("SFPro-Medium", size: 14))
//                                        .foregroundStyle(Color(user.gender == "Мужской" ? .mainFontBtn : .notSelectedTab))
//                                        .frame(maxWidth: .infinity, maxHeight: 52)
//                                        .background(user.gender == "Мужской" ? .mainBtn : .foreignBtn)
//                                        .cornerRadius(20)
//                                }
//                                
//                                Spacer()
//                                    .frame(width: 20)
//                                Button(action: {
//                                    user.gender = "Женский"
//                                    print(user)
//                                }) {
//                                    Text("Женский")
//                                        .font(.custom("SFPro-Medium", size: 14))
//                                        .foregroundStyle(Color(user.gender == "Женский" ? .mainFontBtn : .notSelectedTab))
//                                        .padding()
//                                        .frame(maxWidth: .infinity)
//                                        .background(user.gender == "Женский" ? .mainBtn : .foreignBtn)
//                                        .cornerRadius(20)
//                                }
//                                
//                            }
//                            .padding(.horizontal, 5)
//                            .padding(.bottom, 10)
//                            ZStack{
//                                Rectangle()
//                                    .cornerRadius(20)
//                                    .frame(maxWidth: .infinity,maxHeight: 52)
//                                    .padding(.horizontal,5)
//                                    .foregroundStyle(Color(.foreignBtn))
//                                if user.city.isEmpty {
//                                    HStack {
//                                        Text("Город")
//                                            .frame(height: 52)
//                                            .padding(.leading,16)
//                                            .font(.custom("SFPro-Medium", size: 14))
//                                            .foregroundStyle(Color(.notSelectedTab))
//                                        Spacer()
//                                    }
//                                }
//                                TextField("", text: $user.city)
//                                    .frame(maxWidth: .infinity,maxHeight: 52)
//                                    .padding(.leading,16)
//                                    .font(.custom("SFPro-Medium", size: 14))
//                            }
//                            NavigationLink(destination: RegisterView()) {
//                                Text("Далее")
//                                    .frame(maxWidth: .infinity,maxHeight: 52)
//                                    .padding(.horizontal,5)
//                                    .background(Color(.mainBtn))
//                                    .foregroundStyle(Color(.mainFontBtn))
//                                    .font(.custom("SFPro-Bold", size: 14))
//                                    .cornerRadius(20)
//                            }
//                            .padding(.top, 20)
//                        }
//                        .padding(20)
//                        .background(Color.white)
//                        .cornerRadius(40)
//                    }
//
//                }
//            }
        }
        .navigationTitle("Регистрация")
    }
}


#Preview {
    RegisterView()
}
