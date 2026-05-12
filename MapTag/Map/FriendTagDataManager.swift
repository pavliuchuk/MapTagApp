import Foundation
import SwiftData
import MapKit

//creates Hardcoded Friends Tags, they are used in the MApView to represent the Friends Tags
class FriendTagDataManager {
    static let shared = FriendTagDataManager()
    
    static let hardcodedFriendTags: [MTPlacemark] = [
        MTPlacemark(
            name: "Perfect for Brunch",
            address: "Café Luitpold, Munich",
            latitude: 48.1351,
            longitude: 11.5820,
            emotionCategory: "😊",
            note: "Had the best Kaffee und Kuchen here! Always up for trying new coffee shops in Munich.",
            friendId: UUID(uuidString: "11111111-1111-1111-1111-111111111111"),
            friendName: "CPU Cyclops",
            friendProfileImage: "photo1"
        ),
        MTPlacemark(
            name: "Best Walk in Munich",
            address: "English Garden, Munich",
            latitude: 48.1635,
            longitude: 11.6024,
            emotionCategory: "🏃‍♀️",
            note: "Amazing walk through the English Garden! We discovered the surfers at Eisbach and had a great time.",
            friendId: UUID(uuidString: "22222222-2222-2222-2222-222222222222"),
            friendName: "Malware Mary",
            friendProfileImage: "photo2"
        ),
        MTPlacemark(
            name: "Best bavarian Food",
            address: "Viktualienmarkt, Munich",
            latitude: 48.1356,
            longitude: 11.5760,
            emotionCategory: "🎉",
            note: "Celebrated a birthday at the Viktualienmarkt! Great Bavarian food and even better company.",
            friendId: UUID(uuidString: "33333333-3333-3333-3333-333333333333"),
            friendName: "Trojan Troll",
            friendProfileImage: "photo3"
        ),
        MTPlacemark(
            name: "Best study session",
            address: "Ludwig Maximilian University, Munich",
            latitude: 48.1508,
            longitude: 11.5805,
            emotionCategory: "📚",
            note: "Late night study session at the LMU library. We aced that exam and celebrated with beer afterwards!",
            friendId: UUID(uuidString: "44444444-4444-4444-4444-444444444444"),
            friendName: "Data Diva",
            friendProfileImage: "photo4"
        ),
        MTPlacemark(
            name: "Perfect for weekend with friends",
            address: "Olympiapark, Munich",
            latitude: 48.1728,
            longitude: 11.5500,
            emotionCategory: "🎵",
            note: "Incredible concert at Olympiapark! The energy was amazing and we danced all night under the Olympic Tower.",
            friendId: UUID(uuidString: "55555555-5555-5555-5555-555555555555"),
            friendName: "Deadlock Demon",
            friendProfileImage: "photo5"
        )
    ]
    
    // Prevents external instantiation
    private init() {}
}
