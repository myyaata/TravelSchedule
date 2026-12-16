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
    @State private var draft = Filters()
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Время отправления")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(.ypBlack)
                .padding(.vertical, 16)
            ForEach(TimeSlot.allCases, id: \.self) { slot in
                Button {
                    if draft.timeSlots.contains(slot) {
                        draft.timeSlots.remove(slot)
                    } else {
                        draft.timeSlots.insert(slot)
                    }
                } label: {
                    HStack {
                        Text(slot.title)
                            .foregroundStyle(.ypBlack)
                        Spacer()
                        Image(systemName: draft.timeSlots.contains(slot) ? "checkmark.square.fill" : "square")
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
                draft.showTransfers = true
            } label: {
                HStack {
                    Text("Да")
                        .foregroundStyle(.ypBlack)
                    Spacer()
                    Image(systemName: draft.showTransfers == true ? "record.circle" : "circle")
                        .foregroundStyle(.ypBlack)
                }
                .frame(height: 60)
                .contentShape(Rectangle())
            }
            Button {
                draft.showTransfers = false
            } label: {
                HStack {
                    Text("Нет")
                        .foregroundStyle(.ypBlack)
                    Spacer()
                    Image(systemName: draft.showTransfers == false ? "record.circle" : "circle")
                        .foregroundStyle(.ypBlack)
                }
                .frame(height: 60)
                .contentShape(Rectangle())
            }
            Spacer()
        }
        .onAppear { draft = filters }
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
            if !draft.timeSlots.isEmpty || draft.showTransfers != nil {
                Button {
                    filters = draft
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
