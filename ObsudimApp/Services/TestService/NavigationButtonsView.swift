import SwiftUI

struct NavigationButtonsView: View {
    let canGoBack: Bool
    let canGoForward: Bool
    let isLast: Bool
    let onBack: () -> Void
    let onNext: () -> Void
    let onFinish: () -> Void

    var body: some View {
        HStack {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .foregroundColor(.foreignFontBtn)
            }
            .disabled(!canGoBack)
            .frame(width: 46, height: 46)
            .background(Color.foreignBtn)
            .cornerRadius(20)

            Spacer()

            if isLast {
                Button(action: onFinish) {
                    Text("Перейти к результатам")
                        .font(.custom("SFPro-Bold", size: 14))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 46)
                }
                .disabled(!canGoForward)
                .padding(.horizontal, 16)
                .background(Color.red)
                .cornerRadius(20)
            } else {
                Button(action: onNext) {
                    Image(systemName: "chevron.right")
                        .foregroundColor(.foreignFontBtn)
                }
                .disabled(!canGoForward)
                .frame(width: 46, height: 46)
                .background(Color.foreignBtn)
                .cornerRadius(20)
            }
        }
        .padding(.horizontal)
    }
}
