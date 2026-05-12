import SwiftUI
import SwiftData
import os

struct AppContentView: View {
    @Environment(UserSession.self) private var userSession
    @Query private var users: [UserModel]
    
    var body: some View {
        Group {
            if let user = users.first, user.isLoggedIn {
                MainTabView()
            } else {
                NavigationStack {
                    WelcomeView()
                }
            }
        }
        .onAppear {
            Logger.networking.info("AppContentView appeared")
            // i think you dont need this here at all, since if you user is loggedin and exists, fine. you keep accessing him. if not -> you create him in welcome view and signupview
            if let user = users.first, user.isLoggedIn {
                Logger.networking.info("User session restored")
                userSession.username = user.username
                userSession.displayName = user.displayName
                userSession.email = user.email
                userSession.isLoggedIn = user.isLoggedIn
            } else {
                Logger.networking.info("No logged in user found, showing welcome screen")
            }
        }
        .animation(.easeInOut(duration: 0.3), value: users.first?.isLoggedIn ?? false)
    }
}

#Preview {
    AppContentView()
        .environment(UserSession())
}
