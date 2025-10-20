//
//  ContentView.swift
//  CardGame
//
//  Created by 王崇亘 on 2024/7/16.
//

import SwiftUI

struct FlipCardStackView: View {
    @State private var currentCardIndex = 2
    @State private var isDragging = false
    @State private var offset = CGSize.zero
    @State private var cardRotation=10.0

    let cards = [
        CardView(frontText: "Card 1 Front", backText: "Card 1 Back"),
        CardView(frontText: "Card 2 Front", backText: "Card 2 Back"),
        CardView(frontText: "Card 3 Front", backText: "Card 3 Back")
    ]

    var body: some View {
        VStack {
            ZStack {
                ForEach(cards.indices, id: \.self) { index in
                    if index <= currentCardIndex {
                        cards[index]
                            .offset(index == currentCardIndex ? CGSize(width: offset.width, height: offset.height) : .zero)
                            .gesture(
                                DragGesture()
                                    .onChanged { gesture in
                                        if index == currentCardIndex {
                                            self.isDragging=true
                                            self.offset = gesture.translation
                                        }
                                    }
                                    .onEnded { gesture in
                                        if index == currentCardIndex {
                                            self.isDragging=false
                                            if self.offset.width > 170 || self.offset.width < -170{
                                                withAnimation(.spring(duration:10)){
                                                    self.offset.width=1000
                                                   
                                                }
                                                self.currentCardIndex -= 1
                                                self.offset = .zero
                                                
                                            } else {
                                                withAnimation {
                                                    self.offset = .zero
                                                    
                                                }
                                            }
                                        }
                                    }
                            )
                           //.animation(nil)
                    }
                }
            }
            .frame(width: 250, height: 350)
        }
    }
}

struct CardView: View {
    @State private var isFlipped = false
    let frontText: String
    let backText: String

    var body: some View {
        ZStack {
            StackFView(text: frontText)
                .opacity(isFlipped ? 0 : 1)
            StackBView(text: backText)
                .opacity(isFlipped ? 1 : 0)
        }
        .frame(width: 250, height: 350)
        .background(Color.white)
        .cornerRadius(10)
        .shadow(radius: 5)
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.6)) {
                isFlipped.toggle()
            }
        }
        .rotation3DEffect(
            .degrees(isFlipped ? 180 : 0),
            axis: (x: 0.0, y: 1.0, z: 0.0)
        )
    }
}

struct StackFView: View {
    let text: String

    var body: some View {
        VStack {
            Text(text)
                .font(.largeTitle)
                .foregroundColor(.black)
        }
        .frame(width: 250, height: 350)
        .background(Color.blue)
        .cornerRadius(10)
    }
}

struct StackBView: View {
    let text: String

    var body: some View {
        VStack {
            Text(text)
                .font(.largeTitle)
                .foregroundColor(.black)
        }
        .frame(width: 250, height: 350)
        .background(Color.red)
        .cornerRadius(10)
        .rotation3DEffect(
            .degrees(180),
            axis: (x: 0.0, y: 1.0, z: 0.0)
        )
    }
}

struct ContentView: View {
    var body: some View {
        FlipCardStackView()
    }
}

struct SContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
