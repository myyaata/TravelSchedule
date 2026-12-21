//
//  StoriesRowView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import SwiftUI

struct StoriesRowView: View {
    let stories: [Story]
    let onSelect: (Story) -> Void
    var body: some View {
        ScrollView(.horizontal) {
            HStack(spacing: 12) {
                ForEach(stories) { story in
                    Button {
                        onSelect(story)
                    } label: {
                        StoryPreviewView(story: story)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    StoriesRowView(stories: Story.mock) { print($0.id) }
}
