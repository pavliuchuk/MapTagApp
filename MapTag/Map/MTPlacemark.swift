import Foundation
import SwiftData
import MapKit

// SwiftData model representing a location tag with emotional context
@Model
class MTPlacemark: Identifiable {
    var id: UUID?
    var name: String
    var address: String
    var latitude: Double
    var longitude: Double
    var emotionCategory: String
    var note: String
    var friendId: UUID?
    var friendName: String?
    var friendProfileImage: String?
    
    init(
        name: String,
        address: String,
        latitude: Double,
        longitude: Double,
        emotionCategory: String = "😐",
        note: String = "",
        friendId: UUID? = nil,
        friendName: String? = nil,
        friendProfileImage: String? = nil
    ) {
        self.id = UUID()
        self.name = name
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
        self.emotionCategory = emotionCategory
        self.note = note
        self.friendId = friendId
        self.friendName = friendName
        self.friendProfileImage = friendProfileImage
    }
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
