//
//  TheoryView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 13.06.2025.
//

import SwiftUI

struct TheoryView: View {
    
    @EnvironmentObject var authViewModel: AuthViewModel

    struct Theory: Codable {
        let id: String
        let theme: String
        let link_to_picture: String
        let tags: [String]
    }
    
    let apiurl = "https://xn--b1afb6bcb.xn--d1acsjd4h.tech"
    
    let columns = [
        GridItem(.flexible())
    ]
    
    @State private var theorys = [Theory]()
    
    var body: some View {
        NavigationStack {
            
            ZStack {
                
                ScrollView(showsIndicators: false) {
                    VStack{
                        LazyVGrid(columns: columns) {
                            
                            ForEach(theorys, id: \.id) { theory in
                                TheoryCardView(theory: theory, apiurl: apiurl)
                            }
                            
                        }
                            
                    }
                    .padding(.top, 60)
                    .padding(.bottom, 30)
                }
                .refreshable{
                    await fetchTheory()
                }
                
                VStack{
                    HStack {
                        Text("Теория")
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
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 5)
                    .background(.mainBack)
                    Spacer()
                }
            }
            .background(.mainBack)
            .task {
                if let cachedTheory = load(Theory.self, key: "theory"){
                    self.theorys = [cachedTheory]
                }
                
                
                await fetchTheory()
            }
            
        }
        .navigationBarHidden(true)
        
    }
    
    func fetchTheory() async {
        do{
            let theory: [Theory] = try await APIClient.shared.request(
                endpoint: "education/themes/all",
                method: "GET",
                responseType: [Theory].self
            )
            await MainActor.run {
                self.theorys = theory

            }
            save(theory, key: "theory")
            
            print("Theory: ", theory)
        }
        catch{
            print("Error", error)
        }
        
        

    }

}

#Preview {
    let viewModel = AuthViewModel()
    return TheoryView()
        .environmentObject(viewModel)
}
