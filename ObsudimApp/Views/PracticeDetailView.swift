import SwiftUI

struct PracticeDesc: Decodable {
    let id: String
    let title: String
    let picture_link: String
    let description: String
    let time_to_read: Int
    let questions_count: Int
    let open: Bool
}

struct PracticeDetailView: View {
    @State private var showSheet = true
    public var apiurl: String = ""
    public var practice_id: String = "test_id"
    @State public var practice_title: String = "title"
    @State public var description: String = "description_description_description_description_description_description_description_description_description_description_description"
    @State public var imageUrl: String = "pic"
    @State public var time_to_read: Int = 5
    @State public var questions_count: Int = 10
    
    var body: some View {
        GeometryReader{ geo in
            ScrollView{
                VStack(spacing: 0){
                    AsyncImage(url: URL(string: apiurl + imageUrl)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: geo.size.width ,height: geo.size.height * 0.5074)
                            .clipped()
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
                            }  } placeholder: {
                                Image("")
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: geo.size.width ,height: geo.size.height * 0.5074)
                            }
                    VStack{
                        HStack{
                            Text(practice_title)
                                .font(.custom("Cygre-Regular", size: 32))
                                .fontWeight(.bold)
                                .foregroundStyle(.titleFont)
                                .padding(.top, -70)
                            Spacer()
                        }
                        .padding(.bottom,30)
                        NavigationLink(destination: PracticeScreen(practice_id: practice_id)) {
                            Text("Начать")
                                .frame(maxWidth: .infinity,minHeight: 48, maxHeight: 48)
                                .padding(.horizontal,5)
                                .background(Color(.darkBtn))
                                .foregroundStyle(Color(.profile))
                                .font(.custom("SFPro-Bold", size: 14))
                                .cornerRadius(20)
                        }
                        .padding(.bottom,20)
                        HStack{
                            VStack(alignment: .leading){
                                Text("Описание:")
                                    .font(.custom("Cygre-Semibold", size: 20))
                                Text(description)
                                    .font(.custom("SFPro-Regular", size: 14))
                                
                            }
                            .padding(.leading, 16)
                            .padding(.vertical, 12)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                        .background(.foreignBtn)
                        .foregroundStyle(.foreignFontBtn)
                        .cornerRadius(28)
                        .padding(.bottom, 10)
                        
                        HStack{
                            HStack{
                                VStack(alignment: .leading){
                                    Spacer()
                                    Text("\(time_to_read) минут")
                                        .font(.custom("Cygre-Semibold", size: 20))
                                    Text("на прохождение")
                                        .font(.custom("SFPro-Regular", size: 14))
                                    Spacer()
                                }
                                .padding(.leading, 16)
                                .padding(.vertical, 12)
                                Spacer()
                            }
                            .frame(maxWidth: .infinity)
                            .background(.foreignBtn)
                            .foregroundStyle(.foreignFontBtn)
                            .cornerRadius(28)
                            Spacer()
                            HStack{
                                VStack(alignment: .leading){
                                    Text("\(questions_count)  вопросов")
                                        .font(.custom("Cygre-Semibold", size: 20))
                                    Text("с открытыми ответами")
                                        .font(.custom("SFPro-Regular", size: 14))
                                    
                                }
                                .padding(.leading, 16)
                                .padding(.vertical, 12)
                                Spacer()
                            }
                            .frame(maxWidth: .infinity)
                            .background(.foreignBtn)
                            .foregroundStyle(.foreignFontBtn)
                            .cornerRadius(28)
                        }
                        
                    }
                    .padding(.horizontal, 20)
                }
                
            }
            .background(.mainBack)
        }
        .ignoresSafeArea()
        .task {
            await fetchPractDescInfo()
        }
    }
    
    
    func fetchPractDescInfo() async {
        do{
            let response: PracticeDesc = try await APIClient.shared.request(
                endpoint: "exercises/\(practice_id)",
                method: "GET",
                responseType: PracticeDesc.self
            )
            await MainActor.run {
                self.practice_title = response.title
                self.description = response.description
                self.imageUrl = response.picture_link
                self.questions_count = response.questions_count
                self.time_to_read = response.time_to_read
            }
            print("Score: ", response)
        }
        catch{
            print("Error", error)
        }
        
        

    }
    
    
}




#Preview {
    PracticeDetailView()
}
