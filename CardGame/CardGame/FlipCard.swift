//
//  FlipCard.swift
//  CardGame
//
//  Created by 王崇亘 on 2024/7/16.
//

//
import SwiftUI
import AVKit
/*
struct FlipCardView: View {
    @State private var isFlipped = false
    @State private var isExpanded = false

    var body: some View {
 
 // Background to detect tap outside the card
        ZStack{
            Color.clear
                .contentShape(Rectangle())
                .onTapGesture {
                    if isExpanded {
                        withAnimation {
                            isExpanded = false
                        }
                    }
                }
            
            ZStack {
                Card()
                    .opacity(isFlipped ? 0 : 1)
                StackBackView()
                    .opacity(isFlipped ? 1 : 0)
            }
            .frame(width: isExpanded ? 300 : 150, height: isExpanded ? 450 : 225)
            .background(Color.clear)
            .cornerRadius(10)
            .shadow(radius: 10)
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.8)) {
                    if isExpanded {
                        withAnimation {
                            isFlipped.toggle()
                        }
                    } else {
                        withAnimation {
                            isExpanded.toggle()
                        }
                    }
                }
            }
            .rotation3DEffect(
                .degrees(isFlipped ? 180 : 0),
                axis: (x: 0.0, y: 1.0, z: 0.0)
            )
        }
    }
}

struct Card: View {
@State private var isFlipped = false
@State private var isExpanded = false

var body: some View {
    ZStack {
            // Background to detect tap outside the card
        Color.clear
            .contentShape(Rectangle())
            .onTapGesture {
                if isExpanded {
                    withAnimation {
                        isExpanded = false
                    }
                }
            }

        VStack {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(isFlipped ? Color.red : Color.blue)
.   frame(width: isExpanded ? 300 : 150, height: isExpanded ? 450 : 225)
    .overlay(
        Text("Card")
            .foregroundColor(.white)
            .font(.system(size: isExpanded ? 50 : 25))
    )
    .onTapGesture {
        if isExpanded {
            withAnimation {
                isFlipped.toggle()
            }
        } else {
            withAnimation {
                isExpanded.toggle()
            }
        }
    }
    .rotation3DEffect(
        .degrees(isFlipped ? 180 : 0),
        axis: (x: 0.0, y: 1.0, z: 0.0)
    )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    .edgesIgnoringSafeArea(.all)
    }
}

struct StackFrontView: View {
    var body: some View {
        VStack {
            Text("Front")
                .font(.largeTitle)
                .foregroundColor(.white)
        }
        .frame(width: 200, height: 300)
        .background(Color.black)
        .cornerRadius(15)
    }
}

struct StackBackView: View {
    var body: some View {
        VStack {
            Text("Back")
                .font(.largeTitle)
                .foregroundColor(.white)
        }
        .frame(width: 200, height: 300)
        .background(Color.black)
        .cornerRadius(15)
        .rotation3DEffect(
            .degrees(180),
            axis: (x: 0.0, y: 1.0, z: 0.0)
        )
    }
}

struct FlipView: View {
    var body: some View {
        FlipCardView()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        FlipView()
    }
}
*/


struct FrontViewSmall: View {
    @State var normalHeight: Double
    @State var normalWidth: Double
    @State var normalFont : Double
    
    var body: some View {
            VStack{
                Text("〜あっての")
                    .font(.footnote)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                
                Image("Furiren")
                    .resizable()
                    .scaledToFit()
                 
            }
            .frame(width: normalWidth, height: normalHeight)
            .background(
                Color.black
                    .shadow(color: .black, radius: 10, x: 10, y: 15)
                    .opacity(0.5))
            .cornerRadius(5)
    }
}


struct FrontView: View {
    @Binding var isExpanded : Bool
    @State var expandedHeight: Double
    @State var expandedWidth: Double
    @State var normalHeight: Double
    @State var normalWidth: Double
    @State var expandedFont : Double
    @State var normalFont : Double
    
    var body: some View {
            VStack{
                VStack(alignment: .leading){
                    HStack(spacing: -10){
                        Text("〜あっての")
                            .font(.system(size: expandedFont/1.5))
                            .bold()
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.leading, 20)
                    }
                    .frame(width: 280, height: 60)
                    .background(
                        Color.black
                            .shadow(color: .black, radius: 10, x: 10, y: 15)
                            .opacity(0.3))
                    .cornerRadius(10)
                    .padding(.top, 10)
                    
                    Spacer()
                }
                
                
                /*
                Rectangle()
                    .fill(Color.white) // 設定線條顏色
                    .frame(width: expandedWidth-10, height: 2) // 設定線條的寬度和高度
                    .padding()
                  */
                
                VStack(spacing: 15){
                    Text("ここまで成果を上げられたのは、周囲の協力が")+Text("あっての").bold()+Text("こと。")
                    
                   Text("之所以能有這樣的成果，都是靠大家的努力。")
                        .font(.footnote)
        
                }
                .padding()
                .background(
                    Color.black
                    .cornerRadius(10)
                    .shadow(color: .black, radius: 10, x: 10, y: 15)
                    .opacity(0.3)
                )
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding(.bottom, 15)
                //.padding(.top, 50)
            }
            .padding(25)
        .frame(width: isExpanded ? expandedWidth  : normalWidth, height: isExpanded ? expandedHeight : normalHeight)
        .background(
            Image("Furiren")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .scaleEffect(x: 1.5, y: 1.5)
                .frame(width: 300, height: 270)
        )
        .cornerRadius(isExpanded ? 15 : 5)
        .overlay(
                RoundedRectangle(cornerRadius: 10) // 邊框形狀
                    .stroke(Color.black, lineWidth: 3.5) // 邊框顏色和寬度
        )
    }
}

struct BackView: View {
    @Binding var isExpanded : Bool
    @State var expandedHeight: Double
    @State var expandedWidth: Double
    @State var normalHeight: Double
    @State var normalWidth: Double
    @State var expandedFont : Double
    @State var normalFont : Double
    
    var body: some View {
        ZStack {
            MusicView()            
        }
        .frame(width: isExpanded ? expandedWidth  : normalWidth, height: isExpanded ? expandedHeight : normalHeight)
        .background(Color.mint)
        .cornerRadius(isExpanded ? 15 : 5)
        .rotation3DEffect(
           .degrees(180),
           axis: (x: 0.0, y: 1.0, z: 0.0)
        )
    }
}

struct FlipCard: View {
     @State private var isFlipped = false
     @State private (set) var isExpanded : Bool
     @State var expandedHeight: Double
     @State var expandedWidth: Double
     @State var normalHeight: Double
     @State var normalWidth: Double
     @State var expandedFont : Double
     @State var normalFont : Double
     
     var body: some View {
         /*
         ZStack {
             // Background to detect tap outside the card
             Color.clear
                 .contentShape(Rectangle())
                 .onTapGesture {
                     if isExpanded {
                         withAnimation {
                             isExpanded = false
                         }
                     }
                 }
          */
             VStack {
                 ZStack {
                     RoundedRectangle(cornerRadius: 10)
                         .frame(width: isExpanded ? 300 : 100, height: isExpanded ? 450 : 150)
                         .overlay(
                            ZStack{
                                if isFlipped{
                                    BackView(isExpanded: $isExpanded, expandedHeight: expandedHeight, expandedWidth: expandedWidth, normalHeight: normalHeight, normalWidth: normalWidth, expandedFont: expandedFont, normalFont: normalFont)
                                        .opacity(isFlipped ? 1 : 0)
                                }
                                FrontView(isExpanded: $isExpanded, expandedHeight: expandedHeight, expandedWidth: expandedWidth, normalHeight: normalHeight, normalWidth: normalWidth, expandedFont: expandedFont, normalFont: normalFont)
                                    .opacity(isFlipped ? 0 : 1)
                            }
                         )
                         .onTapGesture {
                             if isExpanded {
                                 withAnimation {
                                     isFlipped.toggle()
                                 }
                             }
                            }
                         .rotation3DEffect(
                            .degrees(isFlipped ? 180 : 0),
                            axis: (x: 0.0, y: 1.0, z: 0.0)
                         )
                 }
             }
             .frame(maxWidth: .infinity, maxHeight: .infinity)
         }
        // .edgesIgnoringSafeArea(.all)
    }
 
    struct CView: View {
        @State var expandedHeight: Double = 450
        @State var expandedWidth: Double = 300
        @State var normalHeight: Double = 150
        @State var normalWidth: Double = 100
        @State var expandedFont : Double = 50
        @State var normalFont : Double = 50/3
        
        var body: some View {
            VStack {
                Spacer()
                FrontViewSmall(normalHeight: normalHeight, normalWidth: normalWidth, normalFont: normalFont)
                
                FlipCard(isExpanded: true, expandedHeight: expandedHeight, expandedWidth: expandedWidth, normalHeight: normalHeight, normalWidth: normalWidth, expandedFont: expandedFont, normalFont: normalFont)
                Spacer()
            }
        }
    }
 
    struct ContentView_Previews: PreviewProvider {
        static var previews: some View {
            CView()
        }
    }

