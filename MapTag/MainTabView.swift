import SwiftUI
import MapKit
import SwiftData
import os

private enum AppTab: String {
    case map, friends, profile, search
}

// add preview
struct MainTabView: View {
    // MARK: - Environment & Data
    // Access to user session for authentication state
    @Environment(UserSession.self) var userSession
    // SwiftData query to fetch user data from persistent storage
    @Query private var users: [UserModel]
    
    // Persists selected tab across app launches
    @AppStorage("selectedTab") private var selectedTab: AppTab = .map
    
    @State private var locationManager = LocationManager()
    @State private var searchText = ""
    @State private var visibleRegion: MKCoordinateRegion?
    @State private var cameraPosition: MapCameraPosition = .userLocation(fallback: .automatic)
    @State private var selectedResult: MKMapItem?

    var body: some View {
        // MARK: - Tab Navigation
        TabView(selection: $selectedTab) {
            // MARK: - Map Tab
            Tab("Map", systemImage: "map", value: .map) {
                NavigationStack {
                    MapContainerView(
                        externalSearchResults: [],
                        onRegionChange: { region in
                            visibleRegion = region // Track visible region for search context
                        }
                    )
                }
            }
            
            // MARK: - Friends Tab
            Tab("Friends", systemImage: "person.2.fill", value: .friends) {
                NavigationStack {
                    FriendsContainerView()
                }
            }
            
            // MARK: - Profile Tab
            Tab("Profile", systemImage: "person.crop.circle", value: .profile) {
                NavigationStack {
                    ProfileContainerView()
                }
            }
            
            // MARK: - Search Tab
            // Search functionality with integrated map
            Tab(value: .search, role: .search) {
                NavigationStack {
                    MapContainerView(
                        externalSearchResults: locationManager.searchResults, // Pass search results to map
                        onRegionChange: { region in
                            visibleRegion = region
                        }
                    )
                    .searchable(
                        text: $searchText,
                        placement: .navigationBarDrawer(displayMode: .always), // Always show search
                        prompt: "Search for places..."
                    )
                    .onSubmit(of: .search) {
                        // Perform search when user submits search text
                        Logger.networking.info("Search submitted")
                        Task {
                            await locationManager.search(for: searchText, in: visibleRegion)
                        }
                    }
                }
            }
        }
        .accentColor(.purple.opacity(0.6))
        .navigationBarBackButtonHidden(true)
        .onAppear {
            Logger.networking.info("MainTabView appeared")
            selectedTab = .map
            updateUserSession() // Sync user session with stored data
        }
        .onChange(of: selectedTab) { _, newTab in
            // Clear search results when leaving search tab
            if newTab != .search {
                locationManager.searchResults = []
                searchText = ""
            }
        }
        .onChange(of: searchText) { _, newText in
            if newText.isEmpty {
                locationManager.searchResults = []
            }
        }
    }
    
    // function is redundant here. so you get the data from model and saves it to environment every single time, which already contains user information from previous view. so you can delete it completelly and write on top of the file smth like that: private var currentUser: UserModel? {users.first { $0.isLoggedIn }}
    private func updateUserSession() {
        if let user = users.first, user.isLoggedIn {
            Logger.networking.info("User session updated")
            userSession.username = user.username
            userSession.displayName = user.displayName
            userSession.email = user.email
            userSession.isLoggedIn = user.isLoggedIn
        }
    }
}
