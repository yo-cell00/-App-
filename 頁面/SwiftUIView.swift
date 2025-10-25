//
//  SwiftUIView.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/10/26.
//
import Combine
import SwiftUI
import AVFoundation
struct SwiftUIView: View {
    @StateObject private var audioManager = AudioManager()
    @State private var goNext = false
    var body: some View {
        NavigationView
        {
          ZStack
            {
                Image(.w)
                    .resizable()
                    .ignoresSafeArea()
                    .offset(x: 0, y: -60)
                VStack
                {
                    ZStack{
                    Image(.s)
                        .resizable()
                        .offset(x: 0, y: 40)
                    Image(.ic)
                        .resizable()
                        .frame(width: 400,height: 200)
                        .offset(x: 0, y: 250)
                        .scaledToFit()
          
                }
                    NavigationLink(destination: secondView() .navigationBarBackButtonHidden(true)) {
                       Image(.n)
                            .resizable()
                            
                            .scaledToFit()
                            .frame(width: min(UIScreen.main.bounds.width * 1, 500), height: 150)
                            .offset(x: 0, y: 45)
                        
                          
                            .padding(.horizontal)
                        
                    }.simultaneousGesture(TapGesture().onEnded {
                        audioManager.stopBGM()
                    })
                    
                    
                }
                
            }
        } .onAppear {
            audioManager.playBGM(named: "Untitled1")
        }
        .onDisappear {
            audioManager.stopBGM()
        }
        
    }
        
    }

#Preview {
    SwiftUIView()
}
