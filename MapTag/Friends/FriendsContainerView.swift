import SwiftUI
// preview!
struct FriendsContainerView: View {
    @State private var searchText = ""

    private var friends: [Friend] {
        Friend.hardcodedFriends
    }
    
    private var filteredFriends: [Friend] {
        if searchText.isEmpty {
            return friends
        } else {
            return friends.filter { friend in
                friend.username.localizedCaseInsensitiveContains(searchText) ||
                friend.displayName.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        FriendsView(
            searchText: $searchText,
            friends: filteredFriends
        )
    }
}
