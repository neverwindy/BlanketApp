import SwiftUI

// MARK: - Models

struct TheoryResponse: Codable {
    let id: String
    let theme: String
    let link_to_picture: String
    let link: String
    let recommendations: [Recommendation]
    let education_materials: [EducationMaterial]
}

struct Recommendation: Codable, Identifiable {
    let id: String
    let theme: String
    let link: String
    let link_to_picture: String
    let tags: [String]
}

struct EducationMaterial: Codable, Identifiable {
    let id: String
    let type: Int
    let number: Int
    let title: String
    let link_to_picture: String
    let subtitle: String
    let cards: [TheoryCard]
}

struct TheoryCard: Codable, Identifiable {
    let id: String
    let text: String
    let number: Int
    let link_to_picture: String
}

// MARK: - View

struct TheoryDetailView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var theory: TheoryResponse?
    
    private let apiURL = "https://xn--b1afb6bcb.xn--d1acsjd4h.tech"
    public var theoryID = "22cbb105-8857-48de-806d-7242ced60a97"
    
    var body: some View {
        ScrollView {
            if let theory = theory {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Заголовок темы
                    Text(theory.theme)
                        .font(.custom("SFPro-Bold", size: 26))
                        .foregroundStyle(.titleFont)
                    
                    // Материалы
                    ForEach(theory.education_materials) { subtopic in
                        VStack(alignment: .leading, spacing: 16) {
                            
                            Text(subtopic.subtitle)
                                .font(.custom("SFPro-Bold", size: 22))
                                .foregroundStyle(.titleFont)
                            
                            ForEach(subtopic.cards) { card in
                                VStack(alignment: .leading, spacing: 12) {
                                    
                                    if !card.link_to_picture.isEmpty,
                                       let url = URL(string: apiURL + card.link_to_picture) {
                                        AsyncImage(url: url) { image in
                                            image
                                                .resizable()
                                                .scaledToFill()
                                                .frame(height: 224)
                                                .clipped()
                                                .cornerRadius(20)
                                        } placeholder: {
                                            ZStack {
                                                Rectangle()
                                                    .foregroundStyle(.foreignBtn)
                                                    .frame(height: 224)
                                                    .cornerRadius(20)
                                                ProgressView()
                                            }
                                        }
                                    }
                                    
                                    Text(card.text)
                                        .padding(.vertical, 14)
                                        .padding(.horizontal, 16)
                                        .background(.textBack)
                                        .cornerRadius(20)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
                
            } else {
                ProgressView()
                    .padding()
            }
        }
        .task {
            await fetchTheory()
        }
    }
    
    // MARK: - API
    
    private func fetchTheory() async {
        guard let url = URL(
            string: apiURL + "/education/themes/" + theoryID + "/materials/list"
        ) else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue(authViewModel.refreshToken, forHTTPHeaderField: "access_token")
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let decoded = try JSONDecoder().decode(TheoryResponse.self, from: data)
            
            await MainActor.run {
                self.theory = decoded
            }
        } catch {
            print("Ошибка загрузки теории:")
            print(error)
        }
    }
}

        // MARK: - Preview

#Preview {
    let auth = AuthViewModel()
    TheoryDetailView()
        .environmentObject(auth)
}
