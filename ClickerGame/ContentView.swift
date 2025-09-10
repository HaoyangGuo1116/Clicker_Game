//
//  ContentView.swift
//  ClickerGame
//
//  Created by Haoyang Guo on 9/9/25.
//

import SwiftUI

struct ContentView: View {
    @State var score = 0
    @State var gameOver = false
    @State var sheepScale = 1.0
    @State var boomScale = 0.1
    @State var boomOpacity = 0.0
    let limit = 12
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.mint.opacity(0.3), .blue.opacity(0.15)],
                           startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
            
            VStack {
                Text("Score: \(score)")
                    .font(.system(size: 48, weight: .heavy, design: .rounded))
                /*
                 .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                 .padding(.top,40)
                 */
                Spacer()
                
                Text("🐑")
                    .font(.system(size: 120))
                    .scaleEffect(sheepScale)
                    .shadow(radius: 8)
                    .animation(.spring(response: 0.25, dampingFraction: 0.7), value: sheepScale)
                    .rotationEffect(.degrees(gameOver ? 180 : 0))
                    .animation(.easeInOut(duration: 0.3), value: gameOver)
                
                
                Spacer()
                
                Button("Feed the sheep!"){
                    Text("Feed the sheep!")
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                    feedSheep()
                }
                .disabled(gameOver)
                .opacity(gameOver ? 0.1 : 1)
                
                Spacer()
            }
            
            if gameOver {
                Color.red.opacity(0.40).ignoresSafeArea()
                
                Text("💥")
                    .font(.system(size: 150))
                    .scaleEffect(boomScale)
                    .opacity(boomOpacity)
                    .onAppear {
                        withAnimation(.easeOut(duration: 0.6)) {
                            boomScale = 3.0
                            boomOpacity = 1
                        }
                        withAnimation(.easeInOut(duration: 0.4).delay(0.3)) {
                            boomScale = 1.0
                        }
                    }
                VStack {
                    Text("Uh-oh...you overfed the sheep")
                        .font(.system(size: 34, weight: .medium, design: .rounded))
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                        .padding(.bottom,100)
                    
                    Spacer()
                    
                    Button("Restart") {
                        restart()
                        Text("Restart")
                            .font(.system(size: 28, weight: .bold, design: .rounded))
                    }
                }
            }
        }
    }
    
    func feedSheep() {
        score += 1
        sheepScale += 0.1
        if score >= limit {
            triggerBoom()
        }
    }
    
    func triggerBoom() {
        gameOver = true
    }
    
    func restart() {
        score = 0
        gameOver = false
        sheepScale = 1.0
        boomScale = 0.1
        boomOpacity = 0
    }
}

#Preview {
    ContentView()
}
