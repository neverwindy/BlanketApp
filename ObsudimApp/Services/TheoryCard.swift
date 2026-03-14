import SwiftUI

struct TheoryCardView: View {
    let theory: TheoryView.Theory
    let apiurl: String

    var body: some View {
        NavigationLink(destination: TheoryDetailView(theoryID: theory.id))
        {
            VStack {
                AsyncImage(url: URL(string: apiurl + theory.link_to_picture)) { image in
                    image
                        .resizable()
                        .clipped()
                        .scaledToFill()
                        .frame(maxWidth: .infinity, maxHeight: 224)
                        .cornerRadius(20)
                } placeholder: {
                    ZStack {
                        Rectangle()
                            .frame(maxWidth: .infinity, minHeight: 224, maxHeight: 224)
                            .foregroundStyle(.foreignBtn)
                            .cornerRadius(20)
                        ProgressView()
                    }
                }
                HStack {
                    Text(theory.theme)
                        .font(.custom("SFPro-Bold", size: 18))
                        .padding(.vertical, 5)
                        .foregroundStyle(.titleFont)
                    Spacer()
                }
                HStack{
                    ForEach(theory.tags, id: \.self) {tag in
                        HStack {
                            Text(tag)
                                .font(.custom("SFPro-Medium", size: 14))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .foregroundStyle(.titleFont)
                        }
                        .background(.foreignBtn)
                        .cornerRadius(20)
                    }
                    Spacer()
                }
            }
            .padding(.horizontal,20)
            .padding(.bottom, 30)
        }

    }
}
