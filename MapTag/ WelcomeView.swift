import SwiftUI
import os

struct WelcomeView: View {
    @State private var hueRotationDegrees: Double = 0
    var body: some View {
            ZStack {
                LinearGradient(
                    colors: [.purple.opacity(0.6), .blue],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                .hueRotation(.degrees(hueRotationDegrees))
                .ignoresSafeArea()
                //Buggy animation
//                .animation(
//                    .easeInOut(duration: 5)
//                    .repeatForever(autoreverses: true), value: hueRotationDegrees)
                
                VStack(spacing: 20) {
                    Spacer()
                    
                    Image(systemName: "mappin.and.ellipse.circle.fill")
                        .font(.system(size: 100))
                        .foregroundStyle(
                            LinearGradient(colors: [.white, .white.opacity(0.8)], startPoint: .top, endPoint: .bottom)
                        )
                        .shadow(color: .purple.opacity(0.5), radius: 10, x: 0, y: 5)
                        .hueRotation(.degrees(hueRotationDegrees))
                        .ignoresSafeArea()
                    //Buggy animation
//                        .animation(.easeInOut(duration: 5)
//                            .repeatForever(autoreverses: true), value: hueRotationDegrees)
                        .padding(.bottom, 20)
                    
                    Text("Welcome to MapTag")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .shadow(radius: 2)
                    
                    Text("Discover your city through the eyes of your friends. Share moments, not just ratings.")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Spacer()
                    
                    NavigationLink(destination: SignUpContainerView()) {
                        Label("Get Started", systemImage: "arrow.right.circle.fill")
                            .font(.headline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .tint(Color.blue)
                    }
                    .buttonStyle(.bordered)
                    .buttonBorderShape(.capsule)
                    .controlSize(.large)
                    .tint(.white)
                    .padding(.horizontal, 40)
                    .padding(.bottom, 50)
                }
                .padding()
            }
            .onAppear {
                Logger.networking.info("WelcomeView appeared")
                hueRotationDegrees = 50
            }
        }
    }


#Preview {
    NavigationStack {
        WelcomeView()
    }
}
