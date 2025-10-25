import SwiftUI

struct music: View {
    var onBack: (() -> Void)?
    @StateObject private var audioManager = AudioManager()
    
    let videos = [
        "ZxF3eIWIEeg", "3UzTlNnt3l4", "XTi6EprPfv4", "17PC17BVVdA",
        "gkW25hQcOe8", "kaqLAKh35Ks", "egAHniCboNQ", "zeJVR3jQStY",
        "BpymDgYz8mU", "SKbutknpQ_I", "BSi88nRijoA", "4XuoMAGylqM",
        "F1v97Y6z0o0"
    ]
    
    @State private var clovers: [Clover] = []
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [
                Color(hue: 0.38, saturation: 0.7, brightness: 0.9).opacity(0.5),
                Color.green.opacity(0.5),
                Color(hue: 0.45, saturation: 1.0, brightness: 0.6).opacity(0.5)
            ]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
            .ignoresSafeArea()
            .zIndex(-1)
            
            GeometryReader { geo in
                ForEach(clovers) { clover in
                    CloverShape()
                        .fill(LinearGradient(gradient: Gradient(colors: [.green, .init(hue: 0.33, saturation: 0.8, brightness: 0.4)]), startPoint: .top, endPoint: .bottom))
                        .frame(width: clover.size, height: clover.size)
                        .rotationEffect(.degrees(clover.rotation))
                        .position(x: clover.x, y: clover.y)
                        .shadow(color: .black.opacity(0.3), radius: 2, x: 1, y: 1)
                        .opacity(0.7 + 0.3 * sin(clover.phase)) 
                }
            }
            .zIndex(0)
            .onAppear {
                
                clovers = (0..<40).map { _ in
                    Clover(
                        x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                        y: CGFloat.random(in: 0...UIScreen.main.bounds.height),
                        size: CGFloat.random(in: 20...50),
                        rotation: Double.random(in: 0...360),
                        velocityX: CGFloat.random(in: -0.5...0.5),
                        velocityY: CGFloat.random(in: -0.5...0.5),
                        rotationSpeed: Double.random(in: -15...15),
                        phase: Double.random(in: 0...2 * .pi) //
                    )
                }
                
                
                for index in clovers.indices {
                    let duration = Double.random(in: 4...8)
                    withAnimation(.easeInOut(duration: duration).repeatForever(autoreverses: true)) {
                        clovers[index].x += clovers[index].velocityX * 150
                        clovers[index].y += clovers[index].velocityY * 150
                        clovers[index].rotation += clovers[index].rotationSpeed * duration
                    }
                    
                    withAnimation(.easeInOut(duration: Double.random(in: 3...6)).repeatForever(autoreverses: true)) {
                        clovers[index].phase += 2 * .pi
                    }
                }
                
                
                Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
                    for index in clovers.indices {
                        let screenWidth = UIScreen.main.bounds.width
                        let screenHeight = UIScreen.main.bounds.height
                        
                        if clovers[index].x < 0 || clovers[index].x > screenWidth {
                            clovers[index].velocityX = -clovers[index].velocityX
                            clovers[index].x = min(max(clovers[index].x, 0), screenWidth)
                        }
                        if clovers[index].y < 0 || clovers[index].y > screenHeight {
                            clovers[index].velocityY = -clovers[index].velocityY
                            clovers[index].y = min(max(clovers[index].y, 0), screenHeight)
                        }
                    }
                }
            }
            
            ScrollView {
                VStack(spacing: 20) {
                    Text("音樂欣賞")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.top, 40)
                        .shadow(color: .black.opacity(0.2), radius: 3, y: 2)
                    
                    HStack(spacing: 12) {
                        ForEach(0..<4) { _ in
                            
                        }
                    }
                    .padding(.bottom, 10)
                    
                    ForEach(videos, id: \.self) { id in
                        WebView(urlString: "https://www.youtube.com/embed/\(id)?playsinline=1")
                            .frame(height: 205)
                            .cornerRadius(15)
                            .shadow(color: .black.opacity(0.3), radius: 6, y: 4)
                            .padding(.horizontal)
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.white.opacity(0.4), lineWidth: 1)
                            )
                    }
                    
                    Spacer()
                }
            }
            .zIndex(1)
        }
        .onDisappear {
            audioManager.stopBGM()
            onBack?()
        }
    }
}

struct Clover: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    var size: CGFloat
    var rotation: Double
    var velocityX: CGFloat
    var velocityY: CGFloat
    var rotationSpeed: Double
    var phase: Double
}


struct CloverShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let radius = rect.width / 4
        let leafSize = radius * 1.3
        
        for angle in stride(from: 0, to: 360, by: 90) {
            let rad = Angle(degrees: Double(angle)).radians
            let leafCenter = CGPoint(
                x: center.x + radius * 0.4 * cos(CGFloat(rad)),
                y: center.y + radius * 0.4 * sin(CGFloat(rad))
            )
            
           
            let top = CGPoint(
                x: leafCenter.x + leafSize * 0.9 * cos(CGFloat(rad + .pi)),
                y: leafCenter.y + leafSize * 0.9 * sin(CGFloat(rad + .pi))
            )
            let control1 = CGPoint(
                x: leafCenter.x + leafSize * 1.2 * cos(CGFloat(rad + .pi / 3)),
                y: leafCenter.y + leafSize * 1.2 * sin(CGFloat(rad + .pi / 3))
            )
            let control2 = CGPoint(
                x: leafCenter.x + leafSize * 1.2 * cos(CGFloat(rad - .pi / 3)),
                y: leafCenter.y + leafSize * 1.2 * sin(CGFloat(rad - .pi / 3))
            )
            
            path.move(to: leafCenter)
            path.addQuadCurve(to: top, control: control1)
            path.addQuadCurve(to: leafCenter, control: control2)
        }
        
        
        path.addArc(center: center, radius: radius / 5, startAngle: .degrees(0), endAngle: .degrees(360), clockwise: true)
        
        
        let stemStart = CGPoint(x: center.x, y: center.y + radius / 5)
        let stemEnd = CGPoint(x: center.x, y: center.y + radius * 1.8)
        let stemControl = CGPoint(x: center.x + radius * 0.2, y: center.y + radius)
        path.move(to: stemStart)
        path.addQuadCurve(to: stemEnd, control: stemControl)
        
        return path
    }
}

#Preview {
    music()
}
