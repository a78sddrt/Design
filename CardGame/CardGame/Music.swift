//
//  Music.swift
//  CardGame
//
//  Created by 王崇亘 on 2024/7/22.
//

import SwiftUI
import AVFoundation
import AVKit

struct LoopingVideoView: UIViewRepresentable {
    let videoURL: URL
    private let player: AVQueuePlayer
    private let playerLooper: AVPlayerLooper

    init(videoURL: URL) {
        self.videoURL = videoURL
        let playerItem = AVPlayerItem(url: videoURL)
        self.player = AVQueuePlayer(playerItem: playerItem)
        self.playerLooper = AVPlayerLooper(player: player, templateItem: playerItem)
    }
    
    func makeUIView(context: Context) -> UIView {
        let view = UIView()

        let playerLayer = AVPlayerLayer(player: player)
        playerLayer.videoGravity = .resizeAspectFill
        playerLayer.frame = view.bounds
        view.layer.addSublayer(playerLayer)

        player.play()

        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        // Update view if needed
    }
}

struct MusicView: View {
    @State private var player = AVPlayer()
    
    var body: some View {
        
        /*
         LoopingVideoView(videoURL: Bundle.main.url(forResource: "FurirenVoice", withExtension: "mov")!)
         .frame(height: 300)
         .edgesIgnoringSafeArea(.all)
         */
        VStack {
                VideoPlayer(player: player)
                    .onAppear {
                        setupPlayer()
                    }
                    .onDisappear {
                        player.pause()
                    }
                   // .transition(.flipFromRight) // 翻转动画
                    .edgesIgnoringSafeArea(.all) // 全屏播放视频
        }
    }
        func setupPlayer() {
            guard let url = Bundle.main.url(forResource: "FurirenVoice", withExtension: "mov") else {
                print("Video file not found")
                return
            }
            
            player = AVPlayer(url: url)
            
            // 创建 AVPlayerItem 并设置其通知
            let playerItem = AVPlayerItem(url: url)
            player.replaceCurrentItem(with: playerItem)
            
            // 设置视频播放完毕时的回调
            NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: playerItem, queue: .main) { _ in
                player.seek(to: .zero) // 将播放进度重置到视频开头
                player.play() // 重新开始播放
            }
            
            player.play() // 开始播放
        }
}

struct MusicView_Previews: PreviewProvider {
    static var previews: some View {
            MusicView()
    }
}


