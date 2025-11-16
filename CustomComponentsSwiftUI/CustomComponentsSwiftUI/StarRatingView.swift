//
//  StarRatingView.swift
//  CustomComponentsSwiftUI
//
//  Created by apple on 16/11/25.
//

import SwiftUI

struct StarRatingView: View {
    @Binding var rating: Int
    let maxRating = 5
    
    var body: some View {
        HStack {
            ForEach(1...maxRating, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .foregroundColor(.yellow)
                    .onTapGesture {
                        rating = index
                    }
            }
        }
        .font(.title)
    }
}
