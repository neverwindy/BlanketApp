import SwiftUI

struct QuestionView: View {
    let question: TestScreen.TestQuestion
    let currentScore: Int?
    let onSelect: (Int) -> Void
    let isLast: Bool
    let onNext: () -> Void


    var body: some View {
        VStack(spacing: 16) {
            Text("\(question.number). \(question.text)")
                .font(.custom("SFPro-Bold", size: 24))
                .multilineTextAlignment(.leading)
                .padding(.horizontal, 20)

            ForEach(sortedOptions(question.answer_choices)) { option in
                Button(action: {
                    onSelect(option.score);
                    if !isLast {
                        onNext()
                    }
                }) {
                    HStack {
                        Text(option.text)
                            .font(.custom("SFPro-Regular", size: 16))
                            .foregroundColor(currentScore == option.score ? .mainFontBtn : .foreignFontBtn)
                            .padding(.leading, 44)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, minHeight: 52)
                    .background(currentScore == option.score ? Color.mainBtn : Color.foreignBtn)
                    .cornerRadius(20)
                }
            }
            if question.opposite_text?.isEmpty
            == false{
                Text(question.opposite_text ?? "")
                    .font(.custom("SFPro-Bold", size: 24))
                    .multilineTextAlignment(.leading)
                    .padding(.horizontal, 20)
            }

        }
        .padding(.horizontal)
    }

    func sortedOptions(_ options: [TestScreen.AnswerChoice]) -> [TestScreen.AnswerChoice] {
        options.sorted { $0.score > $1.score }
    }
}
