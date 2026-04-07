import SwiftUI

struct PracticeResponse: Decodable {
    let id: String
    let title: String
    let description: String
    let picture_link: String
    let time_to_read: Int
    let questions_count: Int
    let open: Bool
    let pages: [PracticePage]
}

struct PracticePage: Decodable, Identifiable {
    var id: Int { page_number }
    
    let page_number: Int
    let sections: [PracticeSection]
}

struct PracticeSection: Decodable, Identifiable {
    let id: String
    let title: String
    let view: String
    let type: String
    let placeholder: String
    let prompt: String
    let variants: [String]
}

struct PracticeScreen: View {
    
    var practice_id: String
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var practice: PracticeResponse?
    @State private var currentPage = 0
    
    var body: some View {
        
        ZStack {
            
            if let practice {
                
                VStack(spacing: 0) {
                    
                    TabView(selection: $currentPage) {
                        ForEach(Array(practice.pages.enumerated()), id: \.element.id) { index, page in
                            
                            PracticePageView(page: page)
                                .tag(index)
                        }
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))


                    
                    Button {
                        
                        if currentPage < practice.pages.count - 1 {
                            withAnimation {
                                currentPage += 1
                            }
                        } else {
                            print("Finish practice")
                            dismiss()
                        }
                        
                    } label: {
                        
                        Text(currentPage == practice.pages.count - 1 ? "Завершить" : "Далее")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .font(.custom("Cygre-Semibold", size: 16))
                            .foregroundColor(.foreignFontBtn)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.mainFontBtn)
                    .frame(height: 48)
                    .padding()
                }
                
            } else {
                ProgressView()
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                }
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    print("Right button tapped")
                } label: {
                    Image(systemName: "ellipsis")
                        .frame(width: 36, height: 36)
                }
            }
        }
        .task {
            await fetchPractDescInfo()
        }
    }
    
    func fetchPractDescInfo() async {
        do {
            let response: PracticeResponse = try await APIClient.shared.request(
                endpoint: "exercises/\(practice_id)/structure",
                method: "GET",
                responseType: PracticeResponse.self
            )
            
            await MainActor.run {
                practice = response
            }
            
        } catch {
            print("Error", error)
        }
    }
}

struct PracticePageView: View {
    
    let page: PracticePage
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                ForEach(page.sections) { section in
                    PracticeSectionView(section: section)
                }
                
            }
        }
    }
}

struct PracticeSectionView: View {
    
    let section: PracticeSection
    
    @State private var text: String = ""
    
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 10) {
            
            if !section.title.isEmpty {
                Text(section.title)
                    .foregroundStyle(.titleFont)
                    .padding(.leading, 5)
                    .font(.custom("SFPro-Bold", size: 24))
            }
            
            if !section.prompt.isEmpty {
                Text(section.prompt)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            
            switch section.type {
                
            case "input":
                
                ZStack(alignment: .leading){
                    Rectangle()
                        .cornerRadius(20)
                        .frame(maxWidth: .infinity, minHeight: 56)
                        .foregroundStyle(Color(.foreignBtn))
                    if text.isEmpty {
                        VStack{
                            Text(section.placeholder)
                                .padding(.leading,20)
                                .multilineTextAlignment(.leading)
                                .padding(.top, 20)
                                .font(.custom("SFPro-Medium", size: 16))
                                .foregroundStyle(Color(.foreignFontBtn))
                                .allowsHitTesting(false)
                            Spacer()
                        }
                    }
                    TextEditor(text: $text)
                        .scrollContentBackground(.hidden)
                        .background(.clear)
                        .frame(maxWidth: .infinity,maxHeight: .infinity)
                        .padding(.leading,16)
                        .padding(.top,10)
                        .font(.custom("SFPro-Medium", size: 16))
                }
                
            case "slider":
                
                MoodScale()
                    .padding(16)
                    .background(.foreignBtn)
                    .cornerRadius(28)
                
            default:
                EmptyView()
            }
        }
    }
}

#Preview {
    NavigationStack {
        PracticeScreen(practice_id: "test_id")
    }
}
