import SwiftUI

struct TestDetailView: View {
    @State private var showSheet = true
    
    public var test_id: String = "test_id"
    public var test_title: String = "title"
    public var shortDesc: String = "description_description_description_description_description_description_description_description_description_description_description"
    public var imageUrl: String = "pic"
    
    var body: some View {
        GeometryReader{ geo in
            ScrollView{
                VStack(spacing: 0){
                    AsyncImage(url: URL(string: imageUrl)) { image in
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
                            Text(test_title)
                                .font(.custom("Cygre-Regular", size: 32))
                                .fontWeight(.bold)
                                .foregroundStyle(.titleFont)
                                .padding(.top, -70)
                            Spacer()
                        }
                        .padding(.bottom,30)
                        NavigationLink(destination: TestScreen(testid: test_id)) {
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
                                Text(shortDesc)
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
                                    Text("5 минут")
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
                                    Text("0 вопросов")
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
    }
}

#Preview {
    TestDetailView()
}
