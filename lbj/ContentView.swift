//
//  ContentView.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/10/25.
//
import Combine
import SwiftUI
import AVFoundation
final class AudioManager: ObservableObject {
    private var player: AVAudioPlayer?
    static let shared = AudioManager()
    private var urlPlayer: AVPlayer?
    func playBGM(named name: String) {
        stopBGM()
        if let url = Bundle.main.url(forResource: name, withExtension: "mp3") {
            do {
                player = try AVAudioPlayer(contentsOf: url)
                player?.numberOfLoops = -1
                player?.play()
            } catch {
                print("無法播放音樂：\(error.localizedDescription)")
            }
        } else {
            print("找不到音樂檔案 \(name).mp3")
        }
    }
    func playOnlineBGM(urlString: String) {
         stopBGM()
         if let url = URL(string: urlString) {
             urlPlayer = AVPlayer(url: url)
             urlPlayer?.play()
         }
     }
    func playOnceBGM(named name: String) {
            stopBGM()
            if let url = Bundle.main.url(forResource: name, withExtension: "mp3") {
                do {
                    player = try AVAudioPlayer(contentsOf: url)
                    player?.numberOfLoops = 0    // 播放一次
                    player?.play()
                } catch {
                    print("無法播放音樂：\(error.localizedDescription)")
                }
            }
        }
    func stopBGM() {
        player?.stop()
               urlPlayer?.pause()
               urlPlayer = nil
    }
}


struct ContentView: View {
    
    var body: some View {
        SwiftUIView()
    }
}


#Preview {
    ContentView()
}
