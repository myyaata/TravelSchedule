//
//  StoriesProgressBar.swift
//  TravelSchedule
//
//  Created by арина сильченко on 17.12.26.
//

import SwiftUI

struct StoriesProgressBar: View {
    let count: Int
    let currentIndex: Int
    let progress: CGFloat
    
    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<count, id: \.self) { index in
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule().fill(.ypWhiteUniversal)
                        Capsule().fill(.ypBlue)
                            .frame(width: geometry.size.width * fill(for: index))
                    }
                }
                
            }
        }
        .frame(height: 6)
    }
    
    private func fill(for index: Int) -> CGFloat {
        if index < currentIndex { return 1 }
        if index == currentIndex { return progress }
        return 0
    }
}

#Preview {
    StoriesProgressBar(count: 3, currentIndex: 1, progress: 0.7)
}
