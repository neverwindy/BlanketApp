//
//  TestCardView.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 12.06.2025.
//
class TabBarViewModel: ObservableObject {
    @Published var isTabBarVisible: Bool = true
}

import SwiftUI

struct TestCardView: View {
    let test: MainTestsView.Tests
    let apiurl: String

    var body: some View {
        NavigationLink(destination: TestDetailView(
            test_id: test.id,
            test_title: test.title,
            shortDesc: test.short_desc,
            imageUrl: apiurl + test.link
        )) {
            VStack {
                AsyncImage(url: URL(string: apiurl + test.link)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 171, height: 171)
                        .clipped()
                        .cornerRadius(20)
                } placeholder: {
                    ProgressView()
                        .frame(width: 171, height: 171)
                }
                
                HStack(alignment: .top) {
                    Text(test.title)
                        .font(.custom("SFPro-Regular", size: 14))
                        .multilineTextAlignment(.leading)
                        .lineLimit(3)
                        .frame(alignment: .leading)
                        .padding(.leading, 15)
                    Spacer()
                }
                .padding(.top, 5)
                .foregroundStyle(Color(.titleFont))
                Spacer()
            }
        }
    }
}


