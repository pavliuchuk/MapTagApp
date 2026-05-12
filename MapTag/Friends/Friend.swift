import Foundation

struct Friend: Identifiable {
    let id: UUID
    let username: String
    let displayName: String
    let profileImageName: String
    
    init(id: UUID, username: String, displayName: String, profileImageName: String) {
        self.id = id
        self.username = username
        self.displayName = displayName
        self.profileImageName = profileImageName
    }
    
    static let hardcodedFriends: [Friend] = [
        Friend(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111111") ?? UUID(),
            username: "CPU Cyclops",
            displayName: "cpu_cyclops",
            profileImageName: "photo1"
        ),
        Friend(
            id: UUID(uuidString: "22222222-2222-2222-2222-222222222222") ?? UUID(),
            username: "Malware Mary",
            displayName: "malware_mary",
            profileImageName: "photo2"
        ),
        Friend(
            id: UUID(uuidString: "33333333-3333-3333-3333-333333333333") ?? UUID(),
            username: "Trojan Troll",
            displayName: "trojan_troll",
            profileImageName: "photo3"
        ),
        Friend(
            id: UUID(uuidString: "44444444-4444-4444-4444-444444444444") ?? UUID(),
            username: "Data Diva",
            displayName: "data_diva",
            profileImageName: "photo4"
        ),
        Friend(
            id: UUID(uuidString: "55555555-5555-5555-5555-555555555555") ?? UUID(),
            username: "Deadlock Demon",
            displayName: "deadlock_demon",
            profileImageName: "photo5"
        )
    ]
}
