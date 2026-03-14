//
//  MainTestsView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 02.05.2025.
//

import SwiftUI

struct MainTestsView: View {

    struct Tests: Codable {
        var id: String
        var title: String
        var description: String
        var short_desc: String
        var link: String
    }
    
    let apiurl = "https://xn--b1afb6bcb.xn--d1acsjd4h.tech"
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    @State private var tests = [Tests]()
    
    
    var body: some View {
        NavigationStack {
            
            ZStack {
                
                ScrollView(showsIndicators: false) {
                    
                    VStack{
                        HStack {
                            Text("Полный список тестов")
                                .padding(.top, 30)
                                .padding(.bottom, 20)
                                .padding(.leading, 20)
                                .font(.custom("SFPro-Bold", size: 24))
                            Spacer()
                        }
                        
                        ScrollView {
                            LazyVGrid(columns: columns) {
                                ForEach(tests, id: \.id) { test in
                                    TestCardView(test: test, apiurl: apiurl)
                                }
                            }
                        }
                    }
                    .padding(.top, 80)
                    .padding(.bottom, 30)
                }
                .refreshable{
                    await fetchTests()
                }
                
                VStack{
                    HStack {
                        Text("Тесты")
                            .padding(.leading, 20)
                            .padding(.bottom, 10)
                            .font(.custom("Cygre-SemiBold", size: 32))
                            .fontWeight(.bold)
                            .foregroundStyle(.mainTitleFont)
                        
                        Spacer()
                        Image(systemName: "person.fill")
                            .resizable()
                            .frame(width: 20,height: 20)
                            .scaledToFill()
                            .padding(.trailing, 24)
                            .padding(.bottom, 15)
                            .padding(.top, 15)
                            .foregroundStyle(.mainTitleFont)
                    }
                    .background(.mainBack)
                    Spacer()
                }
            }
            .background(.mainBack)
            .task {
                await fetchTests()
            }
            
        }
        .navigationBarHidden(true)
        
    }
    
    
    
    func fetchTests() async {
        guard let url = URL(string: apiurl + "/tests") else {
            print("Dont work")
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            if let decodedResponse = try? JSONDecoder().decode([Tests].self, from: data) {
                tests = decodedResponse
            }
        } catch {
            print("Ivalid Data")
        }
    }
}
    
#Preview {
    MainTestsView()
}


//
