//
//  ContentView.swift
//  CustomComponentsSwiftUI
//
//  Created by apple on 16/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var rating = 3
    @State private var value = false
    @State private var query = ""
    var body: some View {
        RoundedButton(title: "Click Me") {
            print("Tapped")
        }
        .padding()
        InfoCard(title: "SwiftUI", subtitle: "Fast and Declarative", icon: "swift")
            .padding()
        CustomToggle(isOn: $value)
            .padding()
        StarRatingView(rating: $rating)
            .padding()
        SearchBar(text: $query)
            .padding()
    }
}

