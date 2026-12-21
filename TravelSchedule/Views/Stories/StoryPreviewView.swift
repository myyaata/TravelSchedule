//
//  StoryPreviewView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import SwiftUI

struct StoryPreviewView: View {
    let story: Story

    var body: some View {
        Image(story.preview)
            .resizable()
            .scaledToFill()
            .frame(width: 92, height: 140)
            .opacity(story.isViewed ? 0.5 : 1)
            .overlay(alignment: .bottomLeading) {
                Text(story.title)
                    .font(.system(size: 12))
                    .kerning(0.4)
                    .foregroundStyle(.ypWhiteUniversal)
                    .lineLimit(3)
                    .padding(.horizontal, 8)
                    .padding(.bottom, 12)
            }
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .overlay {
                if !story.isViewed {
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(.ypBlue, lineWidth: 4)
                }
            }
    }
}

#Preview {
    var viewed = Story.mock[1]
    viewed.isViewed = true
    return HStack(spacing: 12) {
        StoryPreviewView(story: Story.mock[0])
        StoryPreviewView(story: viewed)
    }
}
