import SwiftUI

// MARK: - Models

struct EducationThemeRequest: Codable {
    let education_theme_id: String
}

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
    @Environment(\.dismiss) var dismiss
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
                                .font(.custom("Cygre-Semibold", size: 24))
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
                                        .font(.custom("SFPro-Medium", size: 16))
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
                
                HStack{
                    if #available(iOS 26.0, *) {
                        Button {
                            Task {
                                await sendTheme()
                            }
                            dismiss()
                        } label:
                        {
                            Text("Всё понял!")
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .font(.custom("Cygre-Semibold", size: 16))
                                .foregroundColor(.foreignFontBtn)

                        }
                        .buttonStyle(.glassProminent)

                        .tint(.mainFontBtn)
                        
//                        Button {
//                            Task {
//                                print("Est contact")
//                            }
//                        } label:
//                        {
//                            Text("Далее")
//                                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                                .font(.custom("Cygre-Semibold", size: 16))
//                                .foregroundColor(.profile)
//                        }
//                        .buttonStyle(.glassProminent)
//                        .tint(.mainBtn)
                    } else {
                        Button {
                            Task {
                                await sendTheme()
                            }
                            dismiss()
                        } label:
                        {
                            Text("Всё понял!")
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .font(.custom("Cygre-Semibold", size: 16))
                                .foregroundColor(.foreignFontBtn)

                        }
                        .buttonStyle(.borderedProminent)

                        .tint(.mainFontBtn)
                        
//                        Button {
//                            Task {
//                                print("Est contact")
//                            }
//                        } label:
//                        {
//                            Text("Далее")
//                                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                                .font(.custom("Cygre-Semibold", size: 16))
//                                .foregroundColor(.profile)
//                        }
//                        .buttonStyle(.borderedProminent)
//                        .tint(.mainBtn)
                    }
                }
                .frame(height: 48)
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
                
            } else {
                ProgressView()
                    .frame(maxWidth: .infinity)
            }
        }
        .background(.mainBack)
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
    
    func sendTheme() async {
        do {
            let body = EducationThemeRequest(
                education_theme_id: theoryID
            )

            let response: EducationThemeRequest = try await APIClient.shared.request(
                endpoint: "education/themes/complete",
                method: "POST",
                body: body,
                responseType: EducationThemeRequest.self
            )

            print(response)

        } catch {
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
