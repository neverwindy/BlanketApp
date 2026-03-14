//
//  PracticeView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 09.03.2026.
//

import SwiftUI

struct PracticeCardsResponse: Decodable{
    let exercises: [PracticeCard]
}

struct PracticeCard: Codable {
   let  id: String
   let title: String
   let picture_link: String
   let open: Bool
}



let columns = [
    GridItem(.flexible(), spacing: 0, alignment: .center),
    GridItem(.flexible(), spacing: 0, alignment: .center)
]


struct PracticeView: View {
    
    @State private var practics = [PracticeCard]()
    private var apiurl = "https://xn--b1afb6bcb.xn--d1acsjd4h.tech"
    
    var body: some View {
        NavigationStack{
            GeometryReader{geo in
                ScrollView{
                    VStack{
                        ZStack(alignment: .bottom){
                            Image(.practiceBack)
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
                            VStack{
                                HStack {
                                    Text("Практика")
                                        .font(.custom("Cygre-Regular", size: 32))
                                        .foregroundStyle(.titleFontOnly)
                                    
                                    Spacer()
                                    
                                    if #available(iOS 26.0, *) {
                                        NavigationLink{ProfileView()}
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
                                .padding(.top, geo.safeAreaInsets.top)
                                .padding(.horizontal, 20)
                                Spacer()
                            }
                            HStack{
                                if #available(iOS 26.0, *) {
                                    NavigationLink{NotesView()}
                                label:
                                    {
                                        Label("Заметки", systemImage: "square.and.pencil")
                                            .frame(maxWidth: .infinity)
                                            .font(.custom("Cygre-Semibold", size: 14))
                                            .foregroundColor(.profile)
                                            .padding(.vertical, 15)
                                        
                                        
                                    }
                                    .buttonStyle(.glassProminent)
                                    .tint(.black.opacity(0.5))
                                    Spacer()
                                    NavigationLink{ProfileView()}
                                label:
                                    {
                                        Label("Что случилось?", systemImage: "lightbulb")
                                            .frame(maxWidth: .infinity)
                                            .font(.custom("Cygre-Semibold", size: 14))
                                            .foregroundColor(.profile)
                                            .padding(.vertical, 15)
                                        
                                        
                                    }
                                    .buttonStyle(.glassProminent)
                                    .tint(.black.opacity(0.5))
                                    
                                } else {
                                }
                            }
                            .padding(.bottom, 20)
                            .padding(.horizontal,20)
                        }
                        HStack{
                            Text("Проработка проблемы".uppercased())
                                .foregroundStyle(.titleFont)
                                .font(.custom("Cygre-SemiBold", size: 22))
                            Spacer()
                        }
                        .padding(.horizontal, 20)
                        
                        LazyVGrid(columns: columns) {
                            ForEach(practics, id: \.id) { practice in
                                NavigationLink(destination: PracticeDetailView(
                                    apiurl: apiurl,
                                    practice_id: practice.id
                                )) {
                                    ZStack(alignment: .bottom){
                                        AsyncImage(url: URL(string: apiurl + practice.picture_link)) { image in
                                            image
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: geo.size.width/2.3, height: geo.size.height/4)
                                                .clipped()
                                                .cornerRadius(28)
                                        } placeholder: {
                                            ZStack{
                                                Rectangle()
                                                    .frame(width: geo.size.width/2.3, height: geo.size.height/4)
                                                    .foregroundStyle(.foreignBtn)
                                                    .cornerRadius(28)
                                                ProgressView()
                                            }
                                        }
                                        
                                        VStack(alignment: .leading){
                                            HStack{
                                                Text(practice.title)
                                                    .padding(16)
                                                    .font(.custom("Cygre-Semibold", size: 16))
                                                    .foregroundStyle(.profile)
                                                    .padding(.leading, 16)
                                                    .padding(.bottom, 10)
                                                Spacer()
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, (geo.size.width/30)/2)
                        

                        

                        
                        
                        Spacer()
                    }
                }
                .ignoresSafeArea()
                .background(.mainBack)
                .padding(.bottom, 30)
                .refreshable{
                    await fetchPractice()
                }
            }
        }
        .task {
            await fetchPractice()
        }
        
    }
    
    func fetchPractice() async {
        do{
            let practice: PracticeCardsResponse = try await APIClient.shared.request(
                endpoint: "exercises/",
                method: "GET",
                responseType: PracticeCardsResponse.self
            )
            await MainActor.run {
                self.practics = practice.exercises
            }
            print("Task: ", practice)
        }
        catch{
            print("Error", error)
        }
        
        

    }
    
}

#Preview {
    PracticeView()
}
