//
//  HelloView.swift
//  Tabby Cat
//
//  Created by CET on 31/7/26.
//

import SwiftUI
import Subsonic

struct HelloView: View {
    var body: some View {
        VStack {
            Image(.pommycat1)
                .resizable().scaledToFit()
                .mask(Circle())
                .padding()
                .onTapGesture {
                    play(sound: "meow.wav")
                }
            Text("Hi, I am Pommy cat")
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AnimatedPawBackground())
    }
}

/// A playful animated background: a slowly shifting gradient with floating,
/// drifting paw prints.
private struct AnimatedPawBackground: View {
    var body: some View {
        TimelineView(.animation) { timeline in
            let t = timeline.date.timeIntervalSinceReferenceDate

            ZStack {
                // Shifting gradient that gently cycles through warm, cat-friendly hues.
                LinearGradient(
                    colors: [
                        Color(hue: (0.08 + 0.5 * (0.5 + 0.5 * sin(t * 0.25))), saturation: 0.55, brightness: 0.95),
                        Color(hue: (0.55 + 0.5 * (0.5 + 0.5 * cos(t * 0.20))), saturation: 0.50, brightness: 0.95)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                // Floating paw prints drifting upward and swaying side to side.
                GeometryReader { geo in
                    ForEach(0..<12, id: \.self) { i in
                        let seed = Double(i)
                        let speed = 0.15 + (seed.truncatingRemainder(dividingBy: 4) * 0.05)
                        let phase = (t * speed + seed * 0.37)
                        let progress = phase - floor(phase) // 0...1 loop
                        let x = geo.size.width * ((seed * 0.13).truncatingRemainder(dividingBy: 1))
                            + sin(t * 0.6 + seed) * 20
                        let y = geo.size.height * (1 - progress)

                        Image(systemName: "pawprint.fill")
                            .font(.system(size: 24 + (seed.truncatingRemainder(dividingBy: 3) * 12)))
                            .foregroundStyle(.white.opacity(0.25))
                            .rotationEffect(.degrees(sin(t * 0.5 + seed) * 20))
                            .position(x: x, y: y)
                    }
                }
            }
            .ignoresSafeArea()
        }
    }
}

#Preview {
    HelloView()
}
