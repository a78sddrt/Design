//
//  Drag.swift
//  CardGame
//
//  Created by 王崇亘 on 2024/7/16.
//
import SwiftUI

struct DragGestureView: View {
    @State private var isDragging = false
    @State private var offset = CGSize.zero
    @State private var startPosition: CGSize = .zero

    var drag: some Gesture {
        DragGesture()
            .onChanged {
                gesture in self.isDragging = true
                    self.offset = CGSize(width: self.startPosition.width + gesture.translation.width,
                        height: self.startPosition.height + gesture.translation.height)
            }
            .onEnded {
                gesture in self.isDragging = false
                self.startPosition = self.offset
            }
    }

    var body: some View {
        Circle()
            .fill(self.isDragging ? Color.black : Color.gray)
            .frame(width: 100, height: 100, alignment: .center)
            //.gesture(drag)
            .offset(x: offset.width, y: offset.height)
            .gesture(drag)
    }
}

struct DragContentView_Previews: PreviewProvider {
    static var previews: some View {
        DragGestureView()
    }
}

