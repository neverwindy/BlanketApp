//
//  MainView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 16.02.2026.
//

import SwiftUI

struct DailyTaskResponse: Codable {
    let id: String
    let title: String
    let short_description: String
    let destination_id: String
    let is_complete: Bool
    let type: Float
}


struct MainView: View {
    private var ProgressSize: CGFloat = 100
    
    @State private var tasks = [DailyTaskResponse]()
    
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
                                        .frame(width: 12, height: ProgressSize * CGFloat(tasks.filter{$0.is_complete}.count))
                                        .cornerRadius(20)
                                        .frame(alignment: .top)
                                } else {
                                    // Fallback on earlier versions
                                }
                                
                            }
                            
                        }
                        .frame(height: ProgressSize * CGFloat(tasks.count))
                        
                        // MARK: - Ежедневные задачи
                        VStack{
                            ForEach(tasks, id: \.id) { task in
                                
                                NavigationLink(
                                    destination: {
                                        switch task.type {
                                        case 1:
                                            TheoryDetailView(theoryID: task.destination_id)
                                        case 2:
                                            NotesView()
                                        case 3:
                                            TestScreen(testid: task.destination_id)
                                        default:
                                            Screen404()
                                            
                                        }
                                    }
                                ) {
                                    HStack{
                                        
                                        VStack{
                                            
                                            HStack{
                                                Text(task.title)
                                                    .padding(.bottom, 5)
                                                    .font(.custom("SFPro-Bold", size: 14))
                                                    .foregroundStyle(task.is_complete ? .profile : .foreignFontBtn)
                                                Spacer()
                                            }
                                            HStack{
                                                Text(task.short_description)
                                                    .multilineTextAlignment(.leading)
                                                    .frame(alignment: .leading)
                                                    .font(.custom("SFPro-Medium", size: 14))
                                                
                                                    .foregroundStyle(task.is_complete ? .profile : .foreignFontBtn)
                                                Spacer()
                                            }
                                            
                                        }
                                        .padding(20)
                                    }
                                    .background(task.is_complete ? .mainBtn : .foreignBtn )
                                    .cornerRadius(28)
                                    
                                }
                                .disabled(task.is_complete)
                                
                            }
                            
                        }
                        
                        .padding(.leading, 16)
                        
                        
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                    
                }
                
                
            }
            .background(.mainBack)
            .onAppear{
                Task {
                    await fetchTasks()
                }
            }
        }
        .navigationBarHidden(true)
        

        
    }
    
    func fetchTasks() async {
        do{
            let task: [DailyTaskResponse] = try await APIClient.shared.request(
                endpoint: "daily_tasks",
                method: "GET",
                responseType: [DailyTaskResponse].self
            )
            await MainActor.run {
                self.tasks = task
            }
            print("Task: ", task)
        }
        catch{
            print("Error", error)
        }
        
        

    }
    
}

#Preview {
    MainView()
}
