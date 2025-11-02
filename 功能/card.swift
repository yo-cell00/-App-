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
    struct Idol {
    let p1: String
    let p2: String
    let p3: String
    let p4: String
    let p5: String
    let p6: String
    }
    private let idols =  [
       Idol(
            p1: "m1",
            p2: "m2",
            p3: "m3",
            p4: "m4",
            p5: "m5",
            p6: "m6",),
       Idol(
            p1: "h1",
            p2: "h2",
            p3: "h3",
            p4: "h4",
            p5: "h5",
            p6: "h6",),
       Idol(
           
            p1: "n1",
            p2: "n2",
            p3: "n3",
            p4: "n4",
            p5: "n5",
            p6: "n6",),
       Idol(
            p1: "a1",
            p2: "a2",
            p3: "a3",
            p4: "a4",
            p5: "a5",
            p6: "a6",)
       ]

    var body: some View {
        
        ZStack {
            
            TabView{
                
                Tab("花里 實乃里", systemImage: "music.note")
                {
                    gg(idol: idols[0])
                    
                }
                Tab("桐谷 遙", systemImage: "star")
                {
                    gg(idol: idols[1])
                }
                Tab("桃井 艾莉", systemImage: "heart")
                {
                    gg(idol: idols[3])
                }
                Tab("日野森 雫", systemImage: "moon")
                {
                    gg(idol: idols[2])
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

    let idol: card.Idol
    var body: some View {
        ZStack{
            backg()
            ScrollView{
                VStack(spacing: 25){
                    ForEach([idol.p1, idol.p2, idol.p3, idol.p4, idol.p5, idol.p6], id: \.self) { imageName in
                                            Image(imageName)
                                                .resizable()
                                                .scaledToFit()
                                                .cornerRadius(20)
                                                .shadow(radius: 10)
                                                .padding(.horizontal)
                                        }
                    }
                   
                    
                        
                  
                }
            }
        }
    }



    #Preview {
        card()
    }
