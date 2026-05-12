import Foundation
import MapKit
import os

// Observable class for handling location-based search functionality
@Observable
class LocationManager {
    var searchResults: [MKMapItem] = []
    
    func search(for query: String, in region: MKCoordinateRegion?) async {
        Logger.networking.info("Map search initiated")
        
        // Guard statement prevents unnecessary API calls and ensures data integrity:
        // 1. !query.isEmpty - Empty queries would return all places in region
        // 2. let region = region - No region means no geographic boundary
        guard !query.isEmpty, let region = region else {
            self.searchResults = []
            return
        }
        
        // MKLocalSearch uses Apple's MapKit framework to search for places
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = query
        
  
        request.resultTypes = .pointOfInterest
        
        // Geographic boundary - search only within this region
        // Prevents global searches and improves relevance
        request.region = region
        
        do {
            // MARK: - MKLocalSearch API Execution
            // 1. Request sent to Apple's MapKit servers
            // 2. Apple processes natural language query
            // 3. Apple searches their database of places
            // 4. Results filtered by region and result types
            // 5. Response returned with ranked results
            let response = try await MKLocalSearch(request: request).start()
            
            // Update search results on main thread for UI updates
            await MainActor.run {
                self.searchResults = response.mapItems
            }
        } catch {
            Logger.networking.error("Map search failed: \(error.localizedDescription)")
            await MainActor.run {
                self.searchResults = []
            }
        }
    }
}
