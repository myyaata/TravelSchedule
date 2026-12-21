//
//  StoryView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import SwiftUI

struct StoryView: View {
    let story: Story
    var body: some View {
        Color.clear
            .overlay {
                Image(story.image)
                    .resizable()
                    .scaledToFill()
            }
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading, spacing: 16) {
                    Text(story.title)
                        .font(.system(size: 34, weight: .bold))
                        .lineLimit(2)
                    Text(story.text)
                        .font(.system(size: 20))
                        .lineLimit(3)
                }
                .foregroundStyle(.ypWhiteUniversal)
                .padding(.horizontal, 16)
                .padding(.bottom, 40)
            }
            .clipShape(RoundedRectangle(cornerRadius: 40))

    }
}

#Preview {
    ZStack {
        Color.ypBlackUniversal.ignoresSafeArea()
        StoryView(story: Story.mock[1])
    }
}
