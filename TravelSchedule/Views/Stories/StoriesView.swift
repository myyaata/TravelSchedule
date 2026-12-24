//
//  StoriesView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import SwiftUI

struct StoriesView: View {
    @StateObject private var viewModel: StoriesViewModel
    @Environment(\.dismiss) private var dismiss

    init(stories: [Story], startIndex: Int, onView: @escaping @MainActor (Story.ID) -> Void) {
        _viewModel = StateObject(wrappedValue: StoriesViewModel(
            stories: stories, startIndex: startIndex, onView: onView
        ))
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color.ypBlackUniversal.ignoresSafeArea()

            TabView(selection: $viewModel.currentIndex) {
                ForEach(viewModel.stories.indices, id: \.self) { index in
                    StoryView(story: viewModel.stories[index])
                        .onTapGesture { viewModel.showNext() }
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.default, value: viewModel.currentIndex)

            StoriesProgressBar(
                count: viewModel.stories.count,
                currentIndex: viewModel.currentIndex,
                progress: viewModel.progress
            )
            .padding(.top, 28)
            .padding(.horizontal, 12)

            closeButton
                .padding(.top, 50)
                .padding(.trailing, 12)
        }
        .onChange(of: viewModel.currentIndex, initial: true) {
            viewModel.didShowStory()
        }
        .onChange(of: viewModel.shouldClose) { _, shouldClose in
            if shouldClose { dismiss() }
        }
        .onReceive(viewModel.timer) { _ in
            viewModel.timerTick()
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
}

#Preview {
    StoriesView(stories: Story.mock, startIndex: 1, onView: { _ in })
}
