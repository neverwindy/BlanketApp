//
//  MainView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 16.02.2026.
//

import SwiftUI


struct MainView: View {
    private var ProgressSize: CGFloat = 100
    private var Tasks: CGFloat = 3
    private var TasksComplited: CGFloat = 2
    
    var body: some View {
        NavigationStack{
            ZStack{
                VStack{
                    Image(.mainBack)
                        .resizable()
                        .scaledToFit()
                        .overlay(alignment: .bottom) {
                            LinearGradient(
                                stops: [
                                    .init(color: .mainBack, location: 0),
                                    .init(color: .mainBack.opacity(0.5), location: 0.5),
                                    .init(color: .clear, location: 1)
                                ],
                                startPoint: .bottom,
                                endPoint: .top
                            )
                            .frame(height: 200)
                        }
                    Spacer()
                }
                .ignoresSafeArea()

                
                // MARK: - Тулбар План, Профиль
                VStack{
                    HStack {
                        Text("План")
                            .font(.custom("Cygre-Regular", size: 32))
                            .fontWeight(.bold)
                            .foregroundStyle(.titleFont)
                        
                        Spacer()
                        
                        if #available(iOS 26.0, *) {
                            NavigationLink{RegisterView()}
                        label:
                            {
                                Image(systemName: "person.fill")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 18)
                                    .foregroundColor(.profile)
                                    .padding(.vertical, 8)
                                    .padding(.horizontal, 4)
                                    
                                
                            }
                            .buttonStyle(.glassProminent)
                            .tint(.black.opacity(0.5))
                            
                        } else {
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    Spacer()

                    HStack{
                        // MARK: - Прогрессбар
                        VStack{
                            ZStack(alignment: .top){
                                if #available(iOS 26.0, *) {
                                    Rectangle()
                                        .glassEffect(.clear)
                                        .frame(width: 12)
                                        .cornerRadius(20)
                                    Rectangle()
                                        .foregroundStyle(.mainBtn)
                                        .glassEffect()
                                        .frame(width: 12, height: ProgressSize * TasksComplited)
                                        .cornerRadius(20)
                                        .frame(alignment: .top)
                                } else {
                                    // Fallback on earlier versions
                                }

                            }
                            
                        }
                        .frame(height: ProgressSize * Tasks)

                        // MARK: - Ежедневные задачи
                        VStack{
                            HStack{
                                VStack{
                                    HStack{
                                        Text("fgrgfdef")
                                            .padding(.bottom, 5)
                                            .font(.custom("SFPro-Bold", size: 14))
                                            .foregroundStyle(.profile)
                                        Spacer()
                                    }
                                    HStack{
                                        Text("description_description_description_description_description_description_description_description_description_description_description")
                                            .multilineTextAlignment(.leading)
                                            .frame(alignment: .leading)
                                            .font(.custom("SFPro-Medium", size: 14))

                                            .foregroundStyle(.profile)
                                        Spacer()
                                    }
                                    
                                }
                                .padding(20)
                            }
                            .background(.mainBtn)
                            .cornerRadius(28)

                                                        
                            HStack{
                                VStack{
                                    HStack{
                                        Text("fgrgfdef")
                                            .padding(.bottom, 5)
                                        Spacer()
                                    }
                                    HStack{
                                        Text("description_description_description_description_description_description_description_description_description_description_description")
                                            .multilineTextAlignment(.leading)
                                            .frame(alignment: .leading)
                                        Spacer()
                                    }
                                    
                                }
                            }
                            
                            .background(.blue)
                            
                            HStack{
                                VStack{
                                    HStack{
                                        Text("fgrgfdef")
                                            .padding(.bottom, 5)
                                        Spacer()
                                    }
                                    HStack{
                                        Text("description_description_description_description_description_description_description_description_description_description_description")
                                            .multilineTextAlignment(.leading)
                                            .frame(alignment: .leading)
                                        Spacer()
                                    }
                                    
                                }
                            }
                            
                            .background(.blue)
                        }

                        .padding(.leading, 16)
                        
                        
                    }
                    .padding(.horizontal, 20)
                        
                    
                }
                

            }
            .background(.mainBack)
        }
        
    }
    
}

#Preview {
    MainView()
}
