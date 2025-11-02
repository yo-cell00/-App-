//
//  fff.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/10/30.
//

import SwiftUI

struct fff: View {
    
    var onBack: (() -> Void)?
    @StateObject private var audioManager = AudioManager()
    @State private var selectedPage = 0
    var body: some View {
        ZStack{
            backg()
            TabView(selection: $selectedPage)
            {
                w(pw: "mh",mu: "1")
                    .tag(0)
                w(pw: "na",mu: "2")
                    .tag(1)
               
            }.tabViewStyle(PageTabViewStyle())
                .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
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
struct w: View {
    @State var y = 0
    let pw: String
    let mu: String
    @StateObject private var audioManager = AudioManager()
    var body: some View {
        VStack{
            Text("click picture").font(.largeTitle).foregroundStyle(.white)
                .padding(.top,100)
                       Image("\(pw)")
                           .resizable()
                          
                           
                           .onTapGesture {
                               y += 1
                               audioManager.playOnceBGM(named: "\(mu)")
                           }
        }
       
            
       
           
        
    }
}

#Preview {
    fff()
}
