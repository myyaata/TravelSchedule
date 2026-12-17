//
//  StoriesView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import SwiftUI

struct StoriesView: View {
    @Binding var stories: [Story]
    @State private var currentIndex: Int
    @Environment(\.dismiss) private var dismiss

    init(stories: Binding<[Story]>, startIndex: Int) {
        _stories = stories
        _currentIndex = State(initialValue: startIndex)
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color.ypBlackUniversal.ignoresSafeArea()

            TabView(selection: $currentIndex) {
                ForEach(stories.indices, id: \.self) { index in
                    StoryView(story: stories[index])
                        .onTapGesture { showNext() }
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            closeButton
                .padding(.top, 50)
                .padding(.trailing, 12)
        }
        .onChange(of: currentIndex, initial: true) { _, index in
            stories[index].isViewed = true
        }
    }

    private var closeButton: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "xmark")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(.ypWhiteUniversal)
                .frame(width: 30, height: 30)
                .background(.ypBlackUniversal)
                .clipShape(Circle())
        }
    }

    private func showNext() {
        if currentIndex < stories.count - 1 {
            withAnimation {
                currentIndex += 1
            }
        } else {
            dismiss()
        }
    }
}

#Preview {
    StoriesView(stories: .constant(Story.mock), startIndex: 1)
}
