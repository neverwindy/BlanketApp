import SwiftUI

// MARK: - Модели

struct TheoryResponse: Codable {
    let id: String
    let theme: String
    let link: String
    let tags: String
    let education_materials: [Education_material]
}

struct Education_material: Codable {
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

    private let api_url = "https://сервер2.психолог.демо-стенд.рф" //
    public var theory_id = "22cbb105-8857-48de-806d-7242ced60a97"
    private let theory_url = "/education/themes/all"

    var body: some View {
        ScrollView {
            if let theory = theory {
                VStack() {
//                    HStack {
//                        Text(theory.theme)
//                            .font(.custom("SFPro-Bold", size: 24))
//                            .foregroundStyle(.titleFont)
//                        Spacer()
//                    }
//                    .padding(.bottom, 10)
                    
                    ForEach(theory.education_materials, id: \.subtitle) { subtopic in
                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Text(subtopic.subtitle)
                                    .font(.custom("SFPro-Bold", size: 24))
                                    .foregroundStyle(.titleFont)
                                Spacer()
                                
                            }

                            ForEach(subtopic.cards) { card in
                                VStack(alignment: .leading, spacing: 12) {
                                    if !card.link_to_picture.isEmpty,
                                       let url = URL(string: api_url + card.link_to_picture) {
                                        AsyncImage(url: url) { image in
                                            image
                                                .resizable()
                                                .clipped()
                                                .scaledToFill()
                                                .frame(width: .infinity, height: 224)
                                                .cornerRadius(20)
                                                .padding(.bottom, 30)
                                        } placeholder: {
                                            ZStack {
                                                Rectangle()
                                                    .frame(width: .infinity, height: 224)
                                                    .foregroundStyle(.foreignBtn)
                                                    .cornerRadius(20)
                                                ProgressView()
                                            }
                                        }
                                    }
                                    HStack {
                                        Text(card.text)
                                            .padding(.vertical, 14)
                                            .padding(.horizontal, 16)
                                    }
                                    .background(.textBack)
                                    .cornerRadius(20)
                                    .padding(.bottom, 30)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal,20)
                .padding(.bottom, 90)
            } else {
                ProgressView()
                    .padding()
            }
        }
        .task {
            await fetchTheory()
        }
    }

    // MARK: - Загрузка данных

    func fetchTheory() async {
        guard let url = URL(string: api_url + theory_url + theory_id) else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"

        let token = authViewModel.refreshToken
        request.setValue(token, forHTTPHeaderField: "access_token")

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let decoded = try JSONDecoder().decode(TheoryResponse.self, from: data)
            DispatchQueue.main.async {
                self.theory = decoded
            }
        } catch {
            print("Ошибка загрузки: \(error.localizedDescription)")
        }
    }
}

// MARK: - Превью

#Preview {
    let auth = AuthViewModel()
    return TheoryDetailView()
        .environmentObject(auth)
}
