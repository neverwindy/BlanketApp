//
//  TestDetailView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 25.05.2025.
//

import SwiftUI

struct TestDetailViewOld: View {
    @State private var showSheet = true
    
    public var test_id: String = "test_id"
    public var test_title: String = "title"
    public var shortDesc: String = "description_description_description_description_description_description_description_description_description_description_description"
    public var imageUrl: String = "pic"
            
    var body: some View {
        NavigationStack{
            ZStack(alignment: .top) {
                AsyncImage(url: URL(string: imageUrl)) { image in
                    VStack{
                        image
                            .resizable()
                            .clipped()
                            .scaledToFill()
                            .frame(maxWidth: UIScreen.main.bounds.width, maxHeight: UIScreen.main.bounds.height/1.7)
                    }
                } placeholder: {
                    VStack{

                        Rectangle()
                            .foregroundStyle(Color.foreignBtn)
                            .frame(maxWidth: UIScreen.main.bounds.width, maxHeight: UIScreen.main.bounds.height/1.7)
                    }
                }
                
                
                
                
                ScrollView(showsIndicators: false){
                    VStack{
                        Rectangle()
                            .fill(.foreignBtn)
                            .frame(width:40, height: 4)
                            .cornerRadius(12)
                            .padding(8)
                        
                        HStack {
                            Text(test_title)
                                .font(.custom("SFPro-Bold", size: 24))
                                .padding(.bottom, 5)
                            Spacer()
                        }
                        
                        HStack {
                            Text(shortDesc)
                                .font(.custom("SFPro-Regular", size: 16))
                            Spacer()
                        }
                        NavigationLink(destination: TestScreen(testid: test_id)) {
                            Text("Начать")
                                .frame(maxWidth: .infinity,maxHeight: 52)
                                .padding(.horizontal,5)
                                .background(Color(.mainBtn))
                                .foregroundStyle(Color(.mainFontBtn))
                                .font(.custom("SFPro-Bold", size: 14))
                                .cornerRadius(20)
                        }
                        .padding(.top,20)
                        .padding(.bottom, 40)

                        HStack {
                            Text("История")
                                .font(.custom("SFPro-Bold", size: 18))
                                .padding(.bottom, 5)
                            
                            Spacer()
                        }
                        
                        
                        Text("Появится после прохождения")
                            .font(.custom("SFPro-Regular", size: 16))
                            .foregroundStyle(.foreignFontBtn)
                        
                            .frame(maxWidth: .infinity, minHeight: 50)
                            .background(.foreignBtn)
                            .cornerRadius(20)
                        
                        Spacer()
                    }
                    
                    .padding(.leading, 20)
                    .padding(.trailing, 20)
                    
                    .background(.mainBack)
                    .frame(minWidth: UIScreen.main.bounds.width, minHeight: UIScreen.main.bounds.height)
                    .cornerRadius(40)
                    .padding(.top, UIScreen.main.bounds.height/2)
                    
                    
                }
                .scrollBounceBehavior(.basedOnSize)
                .ignoresSafeArea()
                .frame(minWidth: UIScreen.main.bounds.width, minHeight: UIScreen.main.bounds.height)
                
                
            }

            .ignoresSafeArea()

            
            
            //                .navigationBarItems(leading:
            //                                        Button(action: {print("gg")
            //                }) {
            //                    HStack {
            //                        Image(systemName: "chevron.left")
            //                        Text("Тесты")
            //                    }
            //                    .foregroundStyle(Color(.white))
            //                }
            //                )
        }
        .onAppear {
            NavigationTabView().NavBarHide = false
        }
    }
        
}

#Preview {
    TestDetailViewOld()
}
