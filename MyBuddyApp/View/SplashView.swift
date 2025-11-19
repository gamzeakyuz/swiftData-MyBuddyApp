//
//  SplashView.swift
//  MyBuddyApp
//
//  Created by GamzeAkyuz on 19.11.2025.
//

import SwiftUI

struct SplashView: View {
    @State private var animate = false
    @State private var showOnboarding = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.brown,
                                    Color.orange,
                                    Color.mint,
                                    Color.purple],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            if !showOnboarding {
                VStack(spacing: 16) {
                    Image(systemName: "pawprint.fill")
                        .font(.system(size: 80))
                        .foregroundColor(Color.white)
                        .scaleEffect(animate ? 1 : 0.6)
                        .animation(.spring(response: 0.6, dampingFraction: 0.5).delay(0.1), value: animate)

                    Text("Pati Buddy")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color.white)
                        .opacity(animate ? 1 : 0)
                        .animation(.easeIn(duration: 0.5).delay(0.3), value: animate)

                    Text("Smart Care Assistant for Your Pet")
                        .font(.callout)
                        .foregroundStyle(.white)
                        .opacity(animate ? 1 : 0)
                        .animation(.easeIn(duration: 0.5).delay(0.6), value: animate)
                }
            } else {
                PetListView()
                    .transition(.opacity)
            }
        }
        .onAppear {
            animate = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                withAnimation { showOnboarding = true }
            }
        }
    }
}


#Preview {
    SplashView()
}
