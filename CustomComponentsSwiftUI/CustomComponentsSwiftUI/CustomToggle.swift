//
//  CustomToggle.swift
//  CustomComponentsSwiftUI
//
//  Created by apple on 16/11/25.
//

import SwiftUI

struct CustomToggle: View {
    @Binding var isOn: Bool
    
    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
            Capsule()
                .fill(isOn ? Color.green : Color.gray.opacity(0.4))
                .frame(width: 60, height: 30)
            
            Circle()
                .foregroundColor(.white)
                .frame(width: 26, height: 26)
                .padding(2)
                .shadow(radius: 2)
        }
        .animation(.easeInOut(duration: 0.2), value: isOn)
        .onTapGesture {
            isOn.toggle()
        }
    }
}
