//
//  list.swift
//  lbj
//
//  Created by 114-1iosClassStudent01 on 2025/11/1.
//

import SwiftUI

struct list: View {
    let dex: String
    @State private var selectedPage = 0
    
    var body: some View {
        ZStack {
            TabView(selection: $selectedPage) {
                
              
                NavigationStack {
                    List {
                        NavigationLink("聲優") {
                            ScrollView{
                                VStack {
                                    Text("小倉唯")
                                    
                                        .font(.largeTitle)
                                    Text("""
     （おぐら ゆい），日本女性聲優、歌手，1995年8月15日出生於群馬縣。所屬於Style Cube事務所。
     代表角色包括《五等分的新娘》的中野四葉、《HUGっと！光之美少女》的輝木ほまれ／Cure Étoile、《變態王子與不笑貓》的筒隱月子等。
     她以甜美的聲線與可愛形象著稱，同時活躍於音樂活動中，發行多張個人單曲與專輯。
     """)
                                    
                                    .font(.title)
                                    
                                }.padding(.bottom,200)
                                    .padding(.horizontal, 20)
                                    .navigationTitle("聲優")
                            }
                        }
                        NavigationLink("學校／年級") {
                            VStack {
                                Text("宮益坂女子學園的一年級生")
                                    .padding()
                            }
                            .navigationTitle("學校／年級")
                            .font(.largeTitle)
                        }
                    }.padding(.horizontal, -10)
                    .navigationTitle("關於實乃里")
                    
                }
                .tag(0)
                
               
                NavigationStack {
                    List {
                        NavigationLink("聲優") {
                            ScrollView{
                                VStack {
                                    Text("中島 由貴")
                                        .padding()
                                        .font(.largeTitle)
                                    Text("""
     （中島 由貴（なかしま ゆき），日本女性聲優、歌手、藝人，1997年9月12日出生於和歌山縣，隸屬於ビーフェクト事務所。
     代表角色包括《BanG Dream!》的今井リサ、《偶像大師 灰姑娘女孩》的乙倉悠貴、《電音部》的犬吠埼紫杏等。
     她以活潑開朗的性格與穩定的演技著稱，同時也以模特兒與舞台演員身份活躍於多領域。
     """)
                                    
                                    .font(.title)
                                    
                                }.padding(.bottom,200)
                                    .padding(.horizontal, 20)
                                    .navigationTitle("聲優")
                            }
                        }
                        NavigationLink("學校／年級") {
                            VStack {
                                Text("宮益坂女子學園的一年級生")
                                    .padding()
                            }
                            .navigationTitle("學校／年級")
                            .font(.largeTitle)
                        }
                    }
                    .navigationTitle("關於桐谷 遙")
                }
                .tag(1)
                
                // MARK: 桃井 愛莉
                NavigationStack {
                    List {
                        NavigationLink("聲優") {
                            ScrollView{
                                
                                VStack {
                                    Text("降幡 愛")
                                        .padding()
                                        .font(.largeTitle)
                                    Text("""
     降幡 愛（ふりはた あい），日本女性聲優、歌手，1994年2月19日出生於長野縣。所屬於Office-tb事務所。
     最廣為人知的角色是《Love Live! Sunshine!!》中的黑澤露比（くろさわ ルビィ），以其柔軟可愛的聲音受到粉絲喜愛。
     除了聲優活動外，她也以「降幡 愛」名義展開個人音樂活動，風格成熟、復古且充滿個性。
     """)
                                    
                                    .font(.title)
                                    
                                }.padding(.bottom,100)
                                    .padding(.horizontal, 20)
                                    .navigationTitle("聲優")
                            }
                        }
                        
                        NavigationLink("學校／年級") {
                            VStack {
                                Text("宮益坂女子學園的一年級生")
                                    .padding()
                            }
                            .navigationTitle("學校／年級")
                            .font(.largeTitle)
                        }
                    }
                    .navigationTitle("關於桃井 愛莉")
                }
                .tag(2)
                
                
                NavigationStack {
                    List {
                        NavigationLink("聲優") {
                            ScrollView{
                                VStack {
                                    Text("本泉 莉奈")
                                        .padding()
                                        .font(.largeTitle)
                                    Text("""
     （本泉 莉奈（ほんいずみ りな），日本女性聲優，1993年2月4日出生於京都府，隸屬於81 Produce事務所。
     代表角色包括《HUGっと！光之美少女》的野乃花／Cure Yell、《Re:從零開始的異世界生活》的莉可莉絲、《神推偶像登上武道館我就死而無憾》的五十嵐玲奈等。
     聲線清新自然，能詮釋溫柔、堅強或活潑多變的角色形象，廣受粉絲喜愛。
     """)
                                    
                                    .font(.title)
                                    
                                }.padding(.bottom,200)
                                    .padding(.horizontal, 20)
                                    .navigationTitle("聲優")
                            }
                        }
                        NavigationLink("學校／年級") {
                            VStack {
                                Text("宮益坂女子學園的一年級生")
                                    .padding()
                            }
                            .navigationTitle("學校／年級")
                            .font(.largeTitle)
                        }
                    }
                    .navigationTitle("關於日野森 雫")
                }
                .tag(3)
            }
            .tabViewStyle(PageTabViewStyle())
            .onAppear {
                if dex == "" {
                    selectedPage = 0
                } else if dex == "h" {
                    selectedPage = 1
                } else if dex == "a" {
                    selectedPage = 2
                } else if dex == "n" {
                    selectedPage = 3
                }
            }
        }
    }
}

#Preview {
    list(dex: "")
}
