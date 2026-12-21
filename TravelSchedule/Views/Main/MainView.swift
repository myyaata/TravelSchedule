//
//  MainView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 14.12.26.
//

import SwiftUI

enum Direction: Identifiable {
    case from, to
    var id: Self { self }
}

struct MainView: View {
    @State private var from: String? = nil
    @State private var to: String? = nil
    @State private var editing: Direction? = nil
    @State private var error: AppError? = nil
    @State private var stories = Story.mock
    @State private var selectedStory: Story? = nil
    var body: some View {
        VStack(spacing: 16) {
            StoriesRowView(stories: stories) { story in
                selectedStory = story
            }
            .padding(.bottom, 28)
            HStack(spacing: 16) {
                VStack(spacing: 0) {
                    Button {
                        editing = .from
                    } label: {
                        Text(from ?? "Откуда")
                            .foregroundStyle(from == nil ? .ypGray : .ypBlackUniversal)
                            .lineLimit(1)
                            .padding(.horizontal, 16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .frame(height: 48)
                            .contentShape(Rectangle())
                    }
                    Button {
                        editing = .to
                    } label: {
                        Text(to ?? "Куда")
                            .foregroundStyle(to == nil ? .ypGray : .ypBlackUniversal)
                            .lineLimit(1)
                            .padding(.horizontal, 16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .frame(height: 48)
                            .contentShape(Rectangle())
                    }
                }
                .background(.ypWhiteUniversal)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                Button {
                    swap(&from, &to)
                } label: {
                    Image(systemName: "arrow.2.squarepath")
                        .foregroundStyle(.ypBlue)
                        .frame(width: 36, height: 36)
                        .background(.ypWhiteUniversal)
                        .clipShape(Circle())
                }
            }
            .padding(16)
            .background(.ypBlue)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal, 16)
            if let from, let to {
                NavigationLink {
                    CarriersView(from: from, to: to)
                } label: {
                    Text("Найти")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.ypWhiteUniversal)
                        .frame(width: 150, height: 60)
                        .background(.ypBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }}
            Spacer()
        }
        .padding(.top, 24)
        .background(.ypWhite)
        .fullScreenCover(item: $editing) { direction in
            NavigationStack {
                CityPickerView { value in
                    editing = nil
                    switch direction {
                    case .from:
                        from = value
                    case .to:
                        to = value
                    }
                }
            }
        }
        .fullScreenCover(item: $selectedStory) { story in
            StoriesView(
                stories: $stories,
                startIndex: stories.firstIndex { $0.id == story.id } ?? 0
            )
        }
        .errorOverlay(error)
    }
}

#Preview {
    MainView()
}
