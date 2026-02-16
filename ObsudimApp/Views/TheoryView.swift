//
//  TheoryView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 13.06.2025.
//

import SwiftUI

struct TheoryView: View {
    
    @EnvironmentObject var authViewModel: AuthViewModel

    struct Theory: Decodable {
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
                    .padding(.bottom, 90)
                }
                
                VStack{
                    HStack {
                        Text("Теория")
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
