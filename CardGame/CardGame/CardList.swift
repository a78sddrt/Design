//
//  CardList.swift
//  CardGame
//
//  Created by 王崇亘 on 2024/7/19.
//

import SwiftUI

struct CardView3: View {
    var title: String
    var isExpanded: Bool

    var body: some View {
            Text(title)
                .font(.system(size: isExpanded ? 50 : 25))
                .foregroundColor(.white)
                .frame(width: isExpanded ? 300 : 150, height: isExpanded ? 200 : 100)
                .background(isExpanded ? Color.blue : Color.gray)
                .cornerRadius(15)
                .shadow(radius: isExpanded ? 10 : 5)
                .animation(.spring(), value: isExpanded)
    }
}

struct ContentView3: View {
    @State private var selectedCard: Int? = nil
    @State private var isExpanded = false
    @State private var isFlipped = false
    @State var expandedHeight: Double = 450
    @State var expandedWidth: Double = 300
    @State var normalHeight: Double = 150
    @State var normalWidth: Double = 100
    @State var expandedFont : Double = 50
    @State var normalFont : Double = 50/3

    let cards = ["Card 1", "Card 2", "Card 3", "Card 4", "Card 5", "Card 6", "Card 7", "Card 8", "Card 9", "Card 10"]

    var body: some View {
        ZStack {
            Color.white.opacity(0.8)
                .edgesIgnoringSafeArea(.all)
                .onTapGesture {
                    withAnimation {
                        selectedCard = nil
                    }
                }

            if selectedCard != nil {
                VStack{
                    FlipCard(isExpanded: true, expandedHeight: expandedHeight, expandedWidth: expandedWidth, normalHeight: normalHeight, normalWidth: normalWidth, expandedFont: expandedFont, normalFont: normalFont)
                }
            } else {
                ScrollView {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 20), count: 3), spacing: 40) {
                        ForEach(0..<cards.count, id: \.self) { index in
                            VStack{
                            
                            
                            
                            FrontViewSmall(normalHeight: normalHeight, normalWidth: normalWidth, normalFont: normalFont)
                            .onTapGesture {
                                    withAnimation {
                                        self.selectedCard = index
                                    }
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
        }
    }
}

struct ContentView_Previews3: PreviewProvider {
    static var previews: some View {
        ContentView3()
    }
}
