import SwiftUI
import MapKit

struct FriendTagDetailView: View {
    let placemark: MTPlacemark
    let onClose: () -> Void
    
    var body: some View {
        ZStack {
            backgroundGradient
            
            VStack(spacing: 0) {
                HStack {
                    Text("Friend Tag")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        onClose()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)
                            .frame(width: 22, height: 22)
                    }
                    .background(Color.clear)
                }
                .padding(EdgeInsets(top: 20, leading: 20, bottom: 10, trailing: 20))
                
                ScrollView {
                    VStack(spacing: 20) {
                        headerSection
                        locationSection
                        noteSection
                    }
                    .padding(EdgeInsets(top: 20, leading: 20, bottom: 10, trailing: 20))
                }
            }
        }
    }
    
    private var backgroundGradient: some View {
        LinearGradient(
            colors: [.purple.opacity(0.6), .blue],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
    
    private var headerSection: some View {
        VStack(spacing: 12) {
            if let friendProfileImage = placemark.friendProfileImage {
                Image(friendProfileImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.3), lineWidth: 3))
                    .shadow(radius: 5)
            }
            
            Text(placemark.name)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
        }
    }
    
    private var locationSection: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: "location.fill")
                    .foregroundStyle(.white.opacity(0.8))
                Text("Location")
                    .font(.headline)
                    .foregroundStyle(.white)
                Spacer()
            }
            
            Text(placemark.address)
                           .font(.subheadline)
                           .foregroundStyle(.white.opacity(0.9))
                           .multilineTextAlignment(.leading)
            
            HStack {
                Text("Coordinates:")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
                Spacer()
                Text("\(placemark.latitude, specifier: "%.4f"), \(placemark.longitude, specifier: "%.4f")")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.15))
        .cornerRadius(12)
    }
    
    private var noteSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(placemark.emotionCategory)
                    .font(.title)
                Spacer()
            }
            
            if !placemark.note.isEmpty {
                Text(placemark.note)
                    .font(.body)
                    .foregroundStyle(.white.opacity(0.9))
                    .multilineTextAlignment(.leading)
            } else {
                Text("No note added")
                    .font(.body)
                    .foregroundStyle(.white.opacity(0.6))
                    .italic()
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Color.white.opacity(0.15))
        .cornerRadius(12)
    }
}
