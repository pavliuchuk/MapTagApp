import SwiftUI
import PhotosUI
import SwiftData
import os

struct ProfileContainerView: View {
    @Environment(UserSession.self) private var userSession
    @Environment(\.modelContext) private var context
    // Query to fetch user data from persistent storage
    @Query private var users: [UserModel]
    
    @State private var profileImage: Image?
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var isEditing = false

    var body: some View {
        @Bindable var userSession = userSession
        ProfileView(
            isEditing: isEditing,
            profileImage: profileImage,
            username: $userSession.username,
            displayName: $userSession.displayName,
            email: $userSession.email,
            selectedPhoto: $selectedPhoto,
            onEditToggle: {
                if isEditing {
                    saveUserChanges()
                }
                isEditing.toggle()
            },
            onLogout: logout
        )
        .onAppear {
            Logger.networking.info("ProfileContainerView appeared")
            // Sync user session with stored data on view appearance
            if let user = users.first, user.isLoggedIn {
                Logger.networking.info("Profile data loaded")
                userSession.username = user.username
                userSession.displayName = user.displayName
                userSession.email = user.email
                userSession.isLoggedIn = user.isLoggedIn
            }
        }
        .onChange(of: selectedPhoto, initial: false) { _, newPhoto in
            Task {
                if let data = try? await newPhoto?.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    profileImage = Image(uiImage: uiImage)
                }
            }
        }
    }
    private func saveUserChanges() {
        Logger.networking.info("Saving user profile changes")
        if let user = users.first {
            user.username = userSession.username
            user.displayName = userSession.displayName
            user.email = userSession.email
            
            try? context.save()
        }
    }
    
    private func logout() {
        Logger.networking.info("User logout initiated")
        if let user = users.first {
            // Clear user data and set logged out state
            user.isLoggedIn = false
            user.username = ""
            user.displayName = ""
            user.email = ""
        } else {
            let newUser = UserModel(isLoggedIn: false)
            context.insert(newUser)
        }
        
        userSession.username = ""
        userSession.displayName = ""
        userSession.email = ""
        userSession.isLoggedIn = false
        try? context.save()
    }
}
