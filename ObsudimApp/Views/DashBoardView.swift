import SwiftUI

struct OntologyResponse: Codable {
    let result: OntologyResultResponse
}

struct OntologyResultResponse: Codable {
    let id: UUID
    let type: String
    let created_at: String
    let destination_id: String
    let link_to_picture: String
    let user_id: UUID
}


struct DashBoardView: View {
    
    @State private var completed: Int = 0
    
    var body: some View {
        NavigationStack{
            ScrollView{
                VStack{
                    HStack{
                        Text("План")
                            .font(.custom("Cygre-Regular", size: 32))
                            .fontWeight(.bold)
                            .foregroundStyle(.titleFont)
                        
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
                    .padding(.horizontal, 20)
                    .padding(.bottom)
                    VStack{
                        VStack{
                            HStack{
                                Text("Забота о себе сегодня")
                                    .font(.custom("Cygre-SemiBold", size: 20))
                                    .foregroundStyle(.titleFont)
                                    .padding(.bottom, 10)
                                    .padding(.leading,10)
                                Spacer()
                            }
                            
                            GamifcationScale(completed: completed)
                                .frame(height: 54)
                        }
                        .padding()
                        .background(.foreignBtn)
                        .cornerRadius(35)
                        
                        HStack{
                            if #available(iOS 26.0, *) {
                                
                                GlassEffectContainer{
                                    HStack{
                                        NavigationLink{TasksView()}
                                    label:
                                        {
                                            Label("Задачи", systemImage: "checklist")
                                                .frame(maxWidth: .infinity)
                                                .font(.custom("Cygre-Semibold", size: 14))
                                                .foregroundColor(.profile)
                                                .padding(.vertical, 10)
                                            
                                            
                                        }
                                        .buttonStyle(.glassProminent)
                                        .tint(.darkBtn)
                                        Spacer()
                                        NavigationLink{NoteScreen()}
                                    label:
                                        {
                                            Label("Новая заметка", systemImage: "square.and.pencil")
                                                .frame(maxWidth: .infinity)
                                                .font(.custom("Cygre-Semibold", size: 14))
                                                .foregroundColor(.profile)
                                                .padding(.vertical, 10)
                                            
                                            
                                        }
                                        .buttonStyle(.glassProminent)
                                        .tint(.mainBtn)
                                    }
                                }
                            } else {
                                NavigationLink{TasksView()}
                            label:
                                {
                                    Label("Задачи", systemImage: "checklist")
                                        .frame(maxWidth: .infinity)
                                        .font(.custom("Cygre-Semibold", size: 14))
                                        .foregroundColor(.profile)
                                        .padding(.vertical, 10)
                                    
                                    
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.darkBtn)
                                Spacer()
                                NavigationLink{NoteScreen()}
                            label:
                                {
                                    Label("Новая заметка", systemImage: "square.and.pencil")
                                        .frame(maxWidth: .infinity)
                                        .font(.custom("Cygre-Semibold", size: 14))
                                        .foregroundColor(.profile)
                                        .padding(.vertical, 10)
                                    
                                    
                                }
                                .buttonStyle(.borderedProminent)
                                .tint(.mainBtn)
                            }
                        }
                        .padding(.vertical)
                        
                        VStack{
                            HStack{
                                Text("Настроение")
                                    .font(.custom("Cygre-SemiBold", size: 20))
                                    .foregroundStyle(.titleFont)
                                    .padding(.leading,10)
                                Spacer()
                            }
                            MoodScale()
                        }
                        .padding()
                        .background(.foreignBtn)
                        .cornerRadius(35)
                        
                    }
                    .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false){
                        NavigationLink{TasksView()}
                        label: {
                            ZStack{
                                Rectangle()
                                    .foregroundStyle(.foreignBtn)
                                    .cornerRadius(35)
                                    .frame(width: 280 ,height: 326)
                                VStack{
                                    HStack{
                                        Text("22 hellooo")
                                            .padding(.vertical, 8)
                                            .padding(.horizontal, 18)
                                            .background(.darkBtn)
                                            .font(.custom("Cygre", size: 12))
                                            .foregroundStyle(.profile)
                                            .cornerRadius(15)
                                            .padding()
                                        Spacer()
                                    }
                                    Spacer()
                                }
                            }
                            
                            
                        }
                        .padding(.horizontal)
                    }
                    .padding(.top)
                }
            }
            .refreshable {
                Task{
                    print ("Hello")
                }
            }
                
        }
        .navigationBarHidden(true)
        .task{
            if let cachedScore = load(ScoreResponse.self, key: "score"){
                self.completed = cachedScore.score
            }
//            await fetchScore()
        }

        
    }
    
//    func fetchScore() async {
//        do{
//            let response: ScoreResponse = try await APIClient.shared.request(
//                endpoint: "gamification/current-score",
//                method: "GET",
//                responseType: ScoreResponse.self
//            )
//            await MainActor.run {
//                self.completed = response.score
//            }
//            save(response, key: "score")
//            
//            print("Score: ", response)
//        }
//        catch{
//            print("Error", error)
//        }
//    }
    
}

#Preview {
    DashBoardView()
}
