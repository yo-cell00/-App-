//
//  card.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/10/26.
//

import SwiftUI

struct card: View {
    var onBack: (() -> Void)?
    @StateObject private var audioManager = AudioManager()
    var body: some View {
        
        ZStack {
            
            TabView{
                
                Tab("花里 實乃里", systemImage: "music.note")
                {
                    gg()
                    
                }
                Tab("桐谷 遙", systemImage: "star")
                {
                    gg()
                }
                Tab("桃井 艾莉", systemImage: "heart")
                {
                    gg()
                }
                Tab("日野森 雫", systemImage: "moon")
                {
                    gg()
                }
            }
            .onAppear {
                audioManager.playBGM(named: "moa (3)")
            }
            .onDisappear {
                audioManager.stopBGM()
                onBack?()
            }
        }
    }
}
struct gg: View {
    var body: some View {
        ZStack{
            backg()
            ScrollView{
                VStack(spacing: 25){
                    Image("ic")
                        .resizable()
                    Image("ic")
                        .resizable()
                    Image("ic")
                        .resizable()
                    Image("ic")
                        .resizable()
                    Image("ic")
                        .resizable()
                    Image("ic")
                        .resizable()
                    Image("ic")
                        .resizable()
                        
                  
                }
            }
        }
    }
}
    #Preview {
        card()
    }
