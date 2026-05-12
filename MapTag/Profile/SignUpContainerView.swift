import SwiftUI
import SwiftData
import os

//add previewHere, and put this file with WelcomeView in some folder which is like: login folder or smth like that
struct SignUpContainerView: View {
    @Environment(UserSession.self) private var userSession
    @Environment(\.modelContext) private var context
    @Query private var users: [UserModel]
    
    @State private var showMainTab = false

    var body: some View {
        @Bindable var userSession = userSession
        SignUpView(
            username: $userSession.username,
            displayName: $userSession.displayName,
            email: $userSession.email,
            onCreateAccount: createAccount
        )
        //use .navigationDestiona connected to a state variable, which is isLoggedIn. if it s true, which you put to true via createAccount(). and you can use this variable in App.swift which defines if you go to main tab or to login subviews
        .fullScreenCover(isPresented: $showMainTab) {
            MainTabView()
        }
    }
    
    private func createAccount() {
        Logger.networking.error("Creating user account")
        
        //so basically when you have an account, you dont have a user, so you dont need this if part here
        //so you must define an object here which will store your usename etc, and you pass it to SignUpView as a binding, and here in function you also use them, but without a binding already, so when the function is executed in child view, it access this attributes
        if let user = users.first {
            Logger.networking.info("Updating existing user")
            user.isLoggedIn = true
            user.username = userSession.username
            user.displayName = userSession.displayName
            user.email = userSession.email
        } else {
            Logger.networking.info("Creating new user")
            let newUser = UserModel(
                isLoggedIn: true,
                username: userSession.username,
                displayName: userSession.displayName,
                email: userSession.email
            )
            context.insert(newUser)
        }
        
        try? context.save()
        
        showMainTab = true
    }
}
