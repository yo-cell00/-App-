//
//  secondView.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/10/26.
//

import SwiftUI

struct secondView: View {
    @StateObject private var audioManager = AudioManager()

    var body: some View {
        
        NavigationView
        {
          ZStack
            {
               backg()
               
                
                ZStack() {
                    Image(.ic)
                        .resizable()
                        .scaledToFit( )
                        .padding(.top, -370)
                        .scaleEffect(1.1)
                    Image("s")
                        .resizable()
                        .scaledToFit( )
                        .padding(.top, 130)
                        .scaleEffect(1.5)
                    VStack(spacing: 40){
                        NavigationLink(
                            destination: jay(onBack: {
                                audioManager.playBGM(named: "Untitledˇ3")
                            })
                        ) {
                            
                            ZStack{
                                Rectangle()
                                    .frame(width: 300, height: 100)
                                    .cornerRadius(30)
                                    .foregroundStyle(Color(red: 229/255, green: 174/255, blue: 156/255)).shadow(radius: 30)
                                    .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                                    .opacity(0.8)
                                
                                Text("介紹")
                                    .font(.system(size: 25, weight: .bold, design: .rounded))
                                    .foregroundStyle(.black)
                                    
                                
                            }
                            
                            
                        }.simultaneousGesture(TapGesture().onEnded {
                            audioManager.stopBGM()
                        })
                        NavigationLink(destination: music(onBack: {
                            audioManager.playBGM(named: "Untitledˇ3")
                        })
                        ) {
                            
                            ZStack{
                                Rectangle()
                                    .frame(width: 300, height: 100)
                                    .cornerRadius(30)
                                    .foregroundStyle(Color(red: 63/255, green: 132/255, blue: 177/255)).shadow(radius: 30)
                                    .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                                    .opacity(0.8)
                                Text("歌曲")
                                    .font(.system(size: 25, weight: .bold, design: .rounded))
                                    .foregroundStyle(.black)
                            }
                            
                        }.simultaneousGesture(TapGesture().onEnded {
                            audioManager.stopBGM()
                        })
                        
                        NavigationLink(destination: card(onBack: {
                            audioManager.playBGM(named: "Untitledˇ3")
                        })
                        ) {
                            ZStack{
                                Rectangle()
                                    .frame(width: 300, height: 100)
                                    .cornerRadius(30)
                                    .foregroundStyle(Color(red: 252/255, green: 174/255, blue: 198/255)).shadow(radius: 30)  .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                                    .opacity(0.8)
                                Text("卡面")
                                    .font(.system(size: 25, weight: .bold, design: .rounded))
                                    .foregroundStyle(.black)
                            }
                        }.simultaneousGesture(TapGesture().onEnded {
                            audioManager.stopBGM()
                        })
                        NavigationLink(
                            destination: fff(onBack: {
                                audioManager.playBGM(named: "Untitledˇ3")
                            })
                        ) {
                            ZStack{
                                Rectangle()
                                    .frame(width: 300, height: 100)
                                    .cornerRadius(30)
                                    .foregroundStyle(Color(red: 185/255, green: 212/255, blue: 222/255))
                                    .shadow(radius: 30)  .glassEffect(.clear.interactive(),in: .rect(cornerRadius: 30)).padding(5)
                                    .opacity(0.8)
                                
                                Text("小遊戲")
                                    .font(.system(size: 25, weight: .bold, design: .rounded))
                                    .foregroundStyle(.black)
                                
                            }
                        }.simultaneousGesture(TapGesture().onEnded {
                            audioManager.stopBGM()
                        })
                    }.padding(.top,240)
                    }
                }
            
        } .onAppear {
            
            audioManager.playBGM(named: "Untitledˇ3")
        }
        .onDisappear {
            //audioManager.stopBGM()
        }
        
    }
}


#Preview {
    secondView()
}
