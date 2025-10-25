//
//  jay.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/10/26.
//

import SwiftUI

struct jay: View {
   
    var onBack: (() -> Void)?
    @StateObject private var audioManager = AudioManager()
    var body: some View {
       
        ZStack {
          
            TabView{
                
                Tab("花里 實乃里", systemImage: "music.note")
                {
                    jaymon()
                   
                }
                Tab("桐谷 遙", systemImage: "star")
                {
                    jaymon()
                }
                Tab("桃井 艾莉", systemImage: "heart")
                {
                    jaymon()
                }
                Tab("日野森 雫", systemImage: "moon")
                {
                    jaymon()
                }
            }
            
            
            
            
            .onAppear {
                audioManager.playBGM(named: "Untitledˋ4")
            }
            .onDisappear {
                audioManager.stopBGM()
                onBack?()
            }
        }
    }
}
struct jaymon: View {
    var body: some View {
        ZStack{
            backg()
            ScrollView{
                VStack(spacing: 10){
                    Image("ic")
                        .resizable()
                        
                    Text("jaymon")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Rectangle().cornerRadius(30).glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5).overlay(
                            Color.white.opacity(0.2).cornerRadius(30)
                            
                                .overlay(
                                                RoundedRectangle(cornerRadius: 30)
                                                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                )
                        )).padding(5)
                    Text("jaymon")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Rectangle().cornerRadius(30).glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5).overlay(
                            Color.white.opacity(0.2).cornerRadius(30)
                                .overlay(
                                                RoundedRectangle(cornerRadius: 30)
                                                    .stroke(Color.white.opacity(0.08), lineWidth: 1)
                                )
                        )).padding(5)
                }
            }
        }
          
    }
}

#Preview {
    jay()
}
