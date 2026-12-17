//
//  UserAgreementView.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import SwiftUI

struct UserAgreementView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                section(title: Self.offerTitle, text: Self.offerText)
                section(title: Self.termsTitle, text: Self.termsText)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
        }
        .background(.ypWhite)
        .navigationTitle("Пользовательское соглашение")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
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
        .toolbar(.hidden, for: .tabBar)
    }

    private func section(title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 24, weight: .bold))
            Text(text)
                .font(.system(size: 17))
        }
        .foregroundStyle(.ypBlack)
    }
}

private extension UserAgreementView {
    static let offerTitle = "Оферта на оказание образовательных услуг дополнительного образования Яндекс.Практикум для физических лиц"

    static let offerText = """
    Данный документ является действующим, если расположен по адресу: https://yandex.ru/legal/practicum_offer

    Российская Федерация, город Москва
    """

    static let termsTitle = "1. ТЕРМИНЫ"

    static let termsText = """
    Понятия, используемые в Оферте, означают следующее:

    Авторизованные адреса — адреса электронной почты каждой Стороны. Авторизованным адресом Исполнителя является адрес электронной почты, указанный в разделе 11 Оферты. Авторизованным адресом Студента является адрес электронной почты, указанный Студентом в Личном кабинете.

    Вводный курс — начальный Курс обучения по представленным на Сервисе Программам обучения в рамках выбранной Студентом Профессии или Курсу, рассчитанный на определенное количество часов самостоятельного обучения, который предоставляется Студенту единожды при регистрации на Сервисе на безвозмездной основе. В процессе обучения в рамках Вводного курса Студенту предоставляется возможность ознакомления с работой Сервиса и определения возможности Студента продолжить обучение в рамках Полного курса по выбранной Студентом Программе обучения. Точное количество часов обучения в рамках Вводного курса зависит от выбранной Студентом Профессии или Курса и определяется в Программе обучения, размещенной на Сервисе. Максимальный срок освоения Вводного курса составляет 1 (один) год с даты начала обучения.
    """
}

#Preview {
    NavigationStack {
        UserAgreementView()
    }
}
