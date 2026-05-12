import SwiftUI
import PhotosUI

struct ProfileView: View {
    let isEditing: Bool
    let profileImage: Image?
    @Binding var username: String
    @Binding var displayName: String
    @Binding var email: String
    @Binding var selectedPhoto: PhotosPickerItem?
    
    let onEditToggle: () -> Void
    let onLogout: () -> Void

    var body: some View {
        ZStack {
            backgroundGradient
            
            VStack(spacing: 25) {
                Spacer()
                profileImageSection
                userInfoSection
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Log Out", action: onLogout).foregroundColor(.white)
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(isEditing ? "Done" : "Edit", action: onEditToggle).foregroundColor(.white)
            }
        }
        .toolbarColorScheme(.dark, for: .navigationBar)
        .tint(.white)
    }
    // you overengineered this concept of sepparation, for that specific case you dont neew sepparate variable to store view
    private var backgroundGradient: some View {
        LinearGradient(colors: [.purple.opacity(0.6), .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
            .ignoresSafeArea()
    }
    // that can be keeped in sepparate variable
    private var profileImageSection: some View {
        PhotosPicker(selection: $selectedPhoto, matching: .images) {
            Group {
                if let profileImage = profileImage {
                    profileImage.resizable().scaledToFill()
                } else {
                    Image(systemName: "person.circle.fill").resizable()
                }
            }
            .frame(width: 120, height: 120)
            .clipShape(Circle())
            .overlay(Circle().stroke(Color.white, lineWidth: 3))
            .overlay(editIndicator)
            .shadow(radius: 10)
            .foregroundStyle(.white.opacity(0.8))
        }
        .disabled(!isEditing)
        .padding(.bottom, 20)
    }
    // you overengineered this concept of sepparation, for that specific case you dont neew sepparate variable to store view
    @ViewBuilder
    private var editIndicator: some View {
        if isEditing {
            Circle()
                .fill(Color.blue.opacity(0.8))
                .frame(width: 30, height: 30)
                .overlay(Image(systemName: "camera.fill").foregroundColor(.white).font(.system(size: 12)))
                .offset(x: 40, y: 40)
        }
    }
    // you overengineered this concept of sepparation, for that specific case you dont neew sepparate variable to store view
    private var userInfoSection: some View {
        VStack(spacing: 15) {
            InfoField(label: "Username", value: $username, isEditing: isEditing)
            InfoField(label: "Display Name", value: $displayName, isEditing: isEditing)
            InfoField(label: "Email", value: $email, isEditing: isEditing)
        }
    }
}

// new file!
struct InfoField: View {
    let label: String
    @Binding var value: String
    let isEditing: Bool

    var body: some View {
        Group {
            if isEditing {
                TextField(label, text: $value)
                    .font(.system(size: 20, weight: .medium, design: .rounded))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(Color.white.opacity(0.2))
                    .cornerRadius(12)
                    .shadow(radius: 2)
            } else {
                Text(value)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .shadow(radius: 1)
            }
        }
    }
}
