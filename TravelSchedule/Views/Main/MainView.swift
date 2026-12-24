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
    @StateObject private var viewModel = MainViewModel()
    @State private var editing: Direction? = nil
    @State private var selectedStory: Story? = nil

    var body: some View {
        VStack(spacing: 16) {
            StoriesRowView(stories: viewModel.stories) { story in
                selectedStory = story
            }
            .padding(.bottom, 28)
            HStack(spacing: 16) {
                VStack(spacing: 0) {
                    Button {
                        editing = .from
                    } label: {
                        Text(viewModel.from?.title ?? "Откуда")
                            .foregroundStyle(viewModel.from == nil ? .ypGray : .ypBlackUniversal)
                            .lineLimit(1)
                            .padding(.horizontal, 16)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .frame(height: 48)
                            .contentShape(Rectangle())
                    }
                    Button {
                        editing = .to
                    } label: {
                        Text(viewModel.to?.title ?? "Куда")
                            .foregroundStyle(viewModel.to == nil ? .ypGray : .ypBlackUniversal)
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
                    viewModel.swapDirections()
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
            if let from = viewModel.from, let to = viewModel.to {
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
                CityPickerView { point in
                    viewModel.select(point, for: direction)
                    editing = nil
                }
            }
        }
        .fullScreenCover(item: $selectedStory) { story in
            StoriesView(
                stories: viewModel.stories,
                startIndex: viewModel.startIndex(of: story),
                onView: viewModel.markViewed
            )
        }
    }
}

#Preview {
    MainView()
}
