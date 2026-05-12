import Foundation
import SwiftData

@Model
class UserModel {
    var isLoggedIn: Bool
    var username: String
    var displayName: String
    var email: String
    
    init(isLoggedIn: Bool = false, username: String = "", displayName: String = "", email: String = "") {
        self.isLoggedIn = isLoggedIn
        self.username = username
        self.displayName = displayName
        self.email = email
    }
}
