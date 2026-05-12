import SwiftUI

//Preview
struct FriendsView: View {
    @Binding var searchText: String
    let friends: [Friend]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.purple.opacity(0.6), .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // MARK: - Search Bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.white.opacity(0.7))
                    TextField("Search friends...", text: $searchText)
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.white.opacity(0.2))
                .cornerRadius(12)
                .padding(.horizontal, 16)
                .padding(.top, 16)
                
                // MARK: - Friends List
                List {
                    ForEach(friends) { friend in
                        FriendRow(friend: friend)
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Color.clear)
            }
        }
        .navigationTitle("Friends")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .tint(.white)
    }
    //this view has to be in sepparate file with preview, it s perfect presentational view
    struct FriendRow: View {
        let friend: Friend
        
        var body: some View {
            HStack(spacing: 16) {
                Image(friend.profileImageName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.3), lineWidth: 2))
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("@\(friend.displayName)")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white)
                    
                    Text(friend.displayName)
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(.white.opacity(0.8)) // Slightly transparent for hierarchy
                }
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(Color.white.opacity(0.15))
            .cornerRadius(12)
            .shadow(radius: 2)
        }
    }
}
