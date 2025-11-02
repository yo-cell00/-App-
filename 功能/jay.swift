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
    struct Idol {
    let name: String
    let coverImage: String
    let description: String
        let dex: String
    }
    private let idols =  [
       Idol(
            name: "花里 實乃里",
            coverImage: "mi",
            description: "花里實乃理是『MORE MORE JUMP!』中充滿活力與執著的努力派偶像。因為憧憬偶像桐谷遙而立志成為偶像，雖然在多次選拔中落選，但她始終不放棄。性格純真、單純又樂觀，重視夥伴間的情誼。她喜歡可愛的東西、照顧動物，也會透過寫日記來整理自己的情緒。代表她的顏色是柔和的杏橙色，象徵溫暖與朝氣。",dex:""
         ),
       Idol(
            name: " 桐谷 遙",
            coverImage: "ha",
            description: "桐谷遙曾是國民級偶像團體『ASRUN』的核心成員，憑藉穩定的唱功與舞台魅力在粉絲間擁有極高人氣。ASRUN解散後，她一度退出演藝圈，後來與花里實乃理、桃井愛莉、日野森雫一同成立『MORE MORE JUMP!』，再次展現偶像的光芒。她個性溫柔、成熟又堅定，是團內令人尊敬的象徵。她喜歡企鵝，擅長籃球，也有偶爾愛偷懶的一面。",dex:"h"
          ),
       Idol(
            name: "日野森 雫",
            coverImage: "ni",
            description: "日野森雫是人氣偶像團體『Cheerful＊Days』的成員之一，同時隸屬『MORE MORE JUMP!』。她以神秘的成熟氣質和冷靜的舞台風格受到廣大粉絲支持。外表看似完美，其實內心也有著對人際關係的脆弱與掙扎。與妹妹日野森志步關係親密，平時喜歡刺繡、弓道與閱讀。代表色為清新的藍綠色，象徵她的沉靜與堅定。",dex:"n"
            ),
       Idol(
            name: "桃井 艾莉",
            coverImage: "mo",
            description: "桃井艾莉曾是受矚目的偶像，因過度嚴苛的環境與壓力而一度引退。她性格強勢、自信、講求完美，對後輩雖嚴厲但十分照顧，是團內可靠的姐姐型人物。重新與昔日的夥伴們成立『MORE MORE JUMP!』後，她逐漸找回對舞台的熱情與笑容。她擅長烹飪、照顧他人，也喜歡甜食。代表色為粉紅色，象徵可愛與堅強共存的力量。",dex:"a"
          )
       ]

    var body: some View {
       
        ZStack {
          
            TabView{
                
                Tab("花里 實乃里", systemImage: "music.note")
                {
                    
                    jaymon(pc: idols[0].coverImage,mon: idols[0].description,nm: idols[0].name,dex: idols[0].dex)
                   
                }
                Tab("桐谷 遙", systemImage: "star")
                {
                    jaymon(pc: idols[1].coverImage,mon: idols[1].description,nm: idols[1].name,dex: idols[1].dex)
                }
                Tab("桃井 艾莉", systemImage: "heart")
                {
                    jaymon(pc: idols[2].coverImage,mon: idols[2].description,nm: idols[2].name,dex: idols[2].dex)
                }
                Tab("日野森 雫", systemImage: "moon")
                {
                    jaymon(pc: idols[3].coverImage,mon: idols[3].description,nm: idols[3].name,dex: idols[3].dex)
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
    let pc: String
    let mon: String
    let nm: String
    let dex: String
    var body: some View {
        
        NavigationView
        {
        ZStack{
            backg()
            Image(pc)
                .resizable()
                .scaledToFit()
                .scaleEffect(1.5)
                .padding(.top, 140)
            
            
            VStack(spacing: 10){
                
                
                Text(nm)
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
                Text(mon)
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
                
                
                
                    NavigationLink(destination:list(dex: dex))
                    {
                        
                        ZStack{
                            Rectangle()
                                .frame(width: 380, height: 100)
                                .cornerRadius(30)
                                .shadow(radius: 30)
                                .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                                .opacity(0.8)
                            
                            
                            
                            Text("其他")
                                .font(.system(size: 25, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                            
                            
                        }
                    }.buttonStyle(PlainButtonStyle())
                }
            }
        }
        
    }
}

#Preview {
    jay()
}
