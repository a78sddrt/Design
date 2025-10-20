//
//  rotation.swift
//  CardGame
//
//  Created by 王崇亘 on 2024/7/16.
//

import SwiftUI

struct rotation: View {
    @State private var isFlipped = false
    
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .bold()
            .font(.title)
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.8)) {
                    isFlipped.toggle()
                }
            }
            .rotation3DEffect(
                .degrees(isFlipped ? 360 : 0),
                axis: (x: 0.0, y: 1.0, z: 0.0)
            )
    }
}

#Preview {
    rotation()
}
