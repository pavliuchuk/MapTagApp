import SwiftUI
import MapKit
import os
// sepparate the concepts, view and functionality behind it should ne in different places

enum FetchError: Error {
    case invalidURL
    case badRequest
}

struct NetworkErrorDetails: Identifiable {
    let title: String
    let message: String
    let id = UUID()
}

struct OverpassResponse: Codable {
    let elements: [PlaceElement] // Array of place elements from API
}

// Individual place data from Overpass API
struct PlaceElement: Codable, Identifiable {
    let id: Int
    let lat: Double?
    let lon: Double?
    let tags: [String: String]

    var name: String {
        return tags["name"] ?? "Unknown Place"
    }

    var coordinate: CLLocationCoordinate2D? {
        if let lat = lat, let lon = lon {
            return .init(latitude: lat, longitude: lon)
        }
        return nil
    }
}

// MARK: - API View
// View for displaying nearby restaurants fetched from Overpass API
struct ApiView: View {
    // Dismissal environment for closing the view
    @Environment(\.dismiss) private var dismiss
    
    @State private var places: [PlaceElement] = []
    @State private var isLoading = true
    @State private var didError = false
    @State private var errorDetails: NetworkErrorDetails?
     
    var body: some View {
        NavigationView {
            mainContent
                .navigationTitle("Nearby Places")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            dismiss()
                        }) {
                            Image(systemName: "xmark")
                                .font(.title2)
                                .fontWeight(.semibold)
                                .foregroundStyle(.purple)
                                .frame(width: 22, height: 22)
                                .glassEffect()
                        }
                    }
                }
                .task {
                    // Fetch places when view appears
                    Logger.networking.info("ApiView appeared, starting to fetch places")
                    await loadPlaces()
                }
                .alert(
                    "Network Error",
                    isPresented: $didError,
                    presenting: errorDetails
                ) { _ in
                    Button {
                        Task {
                            await retryFetch()
                        }
                    } label: {
                        Text("Retry")
                    }
                    Button("Cancel", role: .cancel) { dismiss() }
                }
        }
    }
    
    // MARK: - Main Content
    // Dynamic content based on loading state
    private var mainContent: some View {
        VStack {
            if isLoading {
                // Progress indicator with text
                ProgressView("Fetching nearby restaurants...")
            } else {
                // MARK: - Places List
                // Filtered list of places with valid names and coordinates
                List(places.filter { $0.tags["name"] != nil && $0.coordinate != nil }) { place in
                    NavigationLink(destination: PlaceDetail(place: place)) {
                        VStack(alignment: .leading) {
                            Text(place.name)
                                .font(.headline)
                            // Cuisine type or default "Restaurant" label
                            Text(place.tags["cuisine"]?.capitalized ?? "Restaurant")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }
    }
    
    // Main function to load places with error handling
    private func loadPlaces() async {
        do {
            try await fetchPlaces()
        } catch {
            // Network Error Handling
            await MainActor.run {
                if let urlError = error as? URLError, urlError.code == .notConnectedToInternet {
                    // Internet connection error
                    self.errorDetails = NetworkErrorDetails(
                        title: "No Internet Connection",
                        message: "Please check your network settings and try again."
                    )
                } else {
                    // Generic API error
                    self.errorDetails = NetworkErrorDetails(
                        title: "Failed to Load Places",
                        message: "Unable to fetch nearby restaurants. Please try again."
                    )
                }
                self.isLoading = false
                self.didError = true
            }
        }
    }

    // Fetches restaurant data from Overpass API
    private func fetchPlaces() async throws {
        // Overpass Query for restaurants within 1000m of Munich city center
        let query = """
        [out:json];
        (
          node["amenity"="restaurant"](around:1000, 48.137, 11.575);
        );
        out body;
        >;
        out skel qt;
        """
        
        // Encode query and construct API URL
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://overpass-api.de/api/interpreter?data=\(encodedQuery)") else {
            throw FetchError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(for: URLRequest(url: url))
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw FetchError.badRequest
        }
        
        Task { @MainActor in
            self.places = try JSONDecoder().decode(OverpassResponse.self, from: data).elements
            self.isLoading = false
        }
    }
    
    // Retry failed API requests
    private func retryFetch() async {
        Logger.networking.info("Retrying API request")
        // Reset loading and error states
        await MainActor.run {
            self.isLoading = true
            self.didError = false
            self.errorDetails = nil
        }
        
        do {
            try await fetchPlaces()
        } catch {
            await MainActor.run {
                if let urlError = error as? URLError, urlError.code == .notConnectedToInternet {
                    self.errorDetails = NetworkErrorDetails(
                        title: "No Internet Connection",
                        message: "Please check your network settings and try again."
                    )
                } else {
                    self.errorDetails = NetworkErrorDetails(
                        title: "Failed to Load Places",
                        message: "Unable to fetch nearby restaurants. Please try again."
                    )
                }
                self.isLoading = false
                self.didError = true
            }
        }
    }
}

// Detail view showing map location of selected place
struct PlaceDetail: View {
    let place: PlaceElement
    
    // Map camera position for navigation
    @State private var mapPosition: MapCameraPosition = .automatic

    var body: some View {
        VStack {
            if let coordinate = place.coordinate {
                Map(position: $mapPosition) {
                    Marker(place.name, coordinate: coordinate)
                        .tint(.red)
                }
                .onAppear {
                    // Center map on place location with appropriate zoom
                    mapPosition = .region(MKCoordinateRegion(
                        center: coordinate,
                        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01) // Close zoom level
                    ))
                }
            } else {
                // Fallback message when coordinates are unavailable
                Text("No location data available for this place.")
            }
        }
        .navigationTitle(place.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ApiView()
}
