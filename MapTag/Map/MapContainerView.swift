import SwiftUI
import MapKit
import SwiftData
import os

struct MapContainerView: View {
    @Environment(UserSession.self) private var userSession
    // SwiftData model context for data persistence
    @Environment(\.modelContext) private var modelContext
    // Query to fetch user's placemarks from persistent storage
    @Query private var placemarks: [MTPlacemark]
    
    
    // Location & Map State
    @State private var manager = CLLocationManager() // Handles location permissions and services
    @State private var cameraPosition: MapCameraPosition = .userLocation(fallback: .automatic) // Map view position
    @State private var currentMapCenter: CLLocationCoordinate2D? // Center point for tag creation
    
    // Search & Selection State  
    @State private var selectedResult: MKMapItem? // Selected search result from external search
    @State private var selectedTag: MTPlacemark? // Currently selected tag (user or friend)
    
    // Sheet Presentation State
    @State private var showTagCreation = false // Tag creation/editing sheet
    @State private var showApiView = false // API documentation sheet  
    @State private var showFriendTagDetail = false // Friend tag detail sheet
    
    @State private var showFloatingButton = false
    
    var externalSearchResults: [MKMapItem] = []
    // Callback for when map region changes
    var onRegionChange: ((MKCoordinateRegion) -> Void)?
    
    private var allPlacemarks: [MTPlacemark] {
        placemarks + FriendTagDataManager.hardcodedFriendTags
    }
    
    var body: some View {
        MapView(
            cameraPosition: $cameraPosition,
            selectedResult: $selectedResult,
            placemarks: allPlacemarks,
            externalSearchResults: externalSearchResults,
            displayName: userSession.displayName,
            showFloatingButton: showFloatingButton,
            onMapCameraChange: { context in
                self.currentMapCenter = context.region.center
                onRegionChange?(context.region)
            },
            onSelectTag: { tag in
                // Handle tag selection - differentiate between user and friend tags
                selectedTag = tag
                if tag.friendId != nil {
                    showFriendTagDetail = true
                } else {
                    showTagCreation = true
                }
            },
            onShowTagCreation: {
                selectedTag = nil
                showTagCreation = true
            },
            onShowApiView: {
                showApiView = true
            },
            onMapTap: {
                // Show floating action button when map is tapped
                showFloatingButton = true
            }
        )
        .onAppear {
            Logger.networking.info("MapContainerView appeared")
            // Request location permission when view appears
            manager.requestWhenInUseAuthorization()
            Logger.networking.info("Location permission requested")
        }
        .onChange(of: selectedResult) {
            // Navigate to selected search result
            if let result = selectedResult {
                Logger.networking.info("Search result selected")
                cameraPosition = .item(result)
            }
        }
        .sheet(isPresented: $showTagCreation) {
            // Use current map center or default to San Francisco
            let coordinate = currentMapCenter ?? CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194)
            TagCreationContainerView(
                coordinate: coordinate,
                existingTagId: selectedTag?.id,
                onCancel: {
                    showTagCreation = false
                    selectedTag = nil
                    showFloatingButton = false
                },
                onSave: {
                    showFloatingButton = false
                }
            )
            .presentationDetents([.medium, .large]) // Flexible sheet size
            .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showApiView) {
            ApiView()
        }
        .sheet(isPresented: $showFriendTagDetail) {
            if let selectedTag = selectedTag {
                FriendTagDetailView(
                    placemark: selectedTag,
                    onClose: {
                        showFriendTagDetail = false
                        self.selectedTag = nil
                    }
                )
                .presentationDetents([.medium, .large]) // Flexible sheet size
                .presentationDragIndicator(.visible)
            }
        }
    }
}
