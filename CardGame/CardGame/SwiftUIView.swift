//
//  SwiftUIView.swift
//  CardGame
//
//  Created by 王崇亘 on 2024/7/18.
//

import SwiftUI

struct SlideInOutAnimationExample: View {
    @State private var isVisible = false
    @State private var isDragging = false
    @State private var offset = CGSize.zero
    @State private var startPosition = CGSize.zero

    var body: some View {
        VStack {
            Spacer()

            Circle()
                .fill(isDragging ? Color.red : Color.blue)
                .frame(width: 100, height: 100)
                .offset(x: isVisible ? offset.width : UIScreen.main.bounds.width, y: offset.height)
                .gesture(
                    DragGesture()
                        .onChanged { gesture in
                            withAnimation {
                                self.isDragging = true
                                self.offset = CGSize(
                                    width: self.startPosition.width + gesture.translation.width,
                                    height: self.startPosition.height + gesture.translation.height
                                )
                            }
                        }
                        .onEnded { _ in
                            withAnimation {
                                self.isDragging = false
                                self.startPosition = self.offset
                            }
                        }
                )

            Spacer()

            HStack {
                Button("Slide In") {
                    withAnimation(.easeInOut(duration: 1)) {
                        self.isVisible = true
                    }
                }
                Button("Slide Out") {
                    withAnimation(.easeInOut(duration: 1)) {
                        self.isVisible = false
                    }
                }
            }
        }
    }
}

struct SlideInOutAnimationExample_Previews: PreviewProvider {
    static var previews: some View {
        SlideInOutAnimationExample()
    }
}
