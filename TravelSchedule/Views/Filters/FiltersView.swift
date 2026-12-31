//
//  FiltersViews.swift
//  TravelSchedule
//
//  Created by арина сильченко on 16.12.26.
//

import SwiftUI

struct FiltersView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var filters: Filters
    @StateObject private var viewModel: FiltersViewModel

    init(filters: Binding<Filters>) {
        _filters = filters
        _viewModel = StateObject(wrappedValue: FiltersViewModel(filters: filters.wrappedValue))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Время отправления")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.ypBlack)
                .padding(.vertical, 16)
            ForEach(TimeSlot.allCases, id: \.self) { slot in
                Button {
                    viewModel.toggle(slot)
                } label: {
                    HStack {
                        Text(slot.title)
                            .foregroundStyle(.ypBlack)
                        Spacer()
                        Image(systemName: viewModel.isSelected(slot) ? "checkmark.square.fill" : "square")
                            .foregroundStyle(.ypBlack)
                    }
                    .frame(height: 60)
                    .contentShape(Rectangle())
                }
            }
            Text("Показывать варианты с пересадками")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.ypBlack)
                .padding(.vertical, 16)
            
            Button {
                viewModel.setShowTransfers(true)
            } label: {
                HStack {
                    Text("Да")
                        .foregroundStyle(.ypBlack)
                    Spacer()
                    Image(systemName: viewModel.draft.showTransfers == true ? "record.circle" : "circle")
                        .foregroundStyle(.ypBlack)
                }
                .frame(height: 60)
                .contentShape(Rectangle())
            }
            Button {
                viewModel.setShowTransfers(false)
            } label: {
                HStack {
                    Text("Нет")
                        .foregroundStyle(.ypBlack)
                    Spacer()
                    Image(systemName: viewModel.draft.showTransfers == false ? "record.circle" : "circle")
                        .foregroundStyle(.ypBlack)
                }
                .frame(height: 60)
                .contentShape(Rectangle())
            }
            Spacer()
        }
        .padding(.horizontal, 16)
        .background(.ypWhite)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .tabBar)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.ypBlack)
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            if viewModel.canApply {
                Button {
                    filters = viewModel.draft
                    dismiss()
                } label: {
                    Text("Применить")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.ypWhiteUniversal)
                        .frame(maxWidth: .infinity)
                        .frame(height: 60)
                        .background(.ypBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 24)
            }
        }
    }
}

#Preview {
    NavigationStack {
        FiltersView(filters: .constant(Filters()))
    }
}
