//
//  NoteScreen.swift
//  ObsudimApp
//
//  Created by Тимофей Симонов on 27.12.2025.
//

import SwiftUI



struct NoteScreen: View {
    @State private var displayedMonth = Date()
    let emojis = ["😀", "😁", "😅", "😂", "🙂", "🫠", "🥰", "🥲", "🤔", "😑"]
    @State private var selectedEmojis: Set<String> = []
    @State private var note = ""
    @FocusState private var isFocused: Bool
    @Environment(\.dismiss) private var dismiss
    
    init() {
            UITextView.appearance().backgroundColor = .clear
        }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            HStack{
                if #available(iOS 26.0, *) {
                    Button(action: {dismiss()}) {
                        Image(systemName: "chevron.left")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 20)
                            .foregroundColor(.white)
                            .padding(.horizontal, 13)
                            .padding(.vertical, 12)
                    }
                    .buttonStyle(.glass)
                    Spacer()
                    Button(action: {}){
                        Text(DateFormatter.DateTimeYearFormatter.string(from:  displayedMonth).uppercased())
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .font(.custom("Cygre-SemiBold", size: 20))
                            .foregroundStyle(.foreignFontBtn)
                    }
                    .buttonStyle(.glass)
                } else {
                    // Fallback on earlier versions
                }
            }
            .padding(.horizontal, 20)
            
            ZStack(alignment: .leading){
                Rectangle()
                    .cornerRadius(20)
                    .frame(maxWidth: .infinity, minHeight: 300)
                    .foregroundStyle(Color(.foreignBtn))
                if note.isEmpty {
                    VStack{
                        Text("Напиши сюда что-нибудь...")
                            .padding(.leading,20)
                            .multilineTextAlignment(.leading)
                            .padding(.top, 20)
                            .font(.custom("SFPro-Medium", size: 16))
                            .foregroundStyle(Color(.foreignFontBtn))
                            .allowsHitTesting(false)
                        Spacer()
                    }
                }
                TextEditor(text: $note)
                    .focused($isFocused)
                    .scrollContentBackground(.hidden)
                    .background(.clear)
                    .frame(maxWidth: .infinity,maxHeight: .infinity)
                    .padding(.leading,16)
                    .padding(.top,10)
                    .font(.custom("SFPro-Medium", size: 16))
            }
            .onTapGesture {
                isFocused = true
            }
                    .padding(20)

            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(emojis, id: \.self) { emoji in
                        Button {
                            if selectedEmojis.contains(emoji) {
                                selectedEmojis.remove(emoji)
                            } else {
                                selectedEmojis.insert(emoji)
                            }
                        } label: {
                            Text(emoji)
                                .font(.system(size: 26))
                                .padding(10)
                                .background(
                                    selectedEmojis.contains(emoji) ? Color.mainBtn : Color(.foreignBtn)
                                )
                        }
                        .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 20)
            }
            .frame(height: 56)
        }
        .navigationBarBackButtonHidden(true)
        .background(.mainFontBtn)
    }

}

#Preview {
    NoteScreen()
}
