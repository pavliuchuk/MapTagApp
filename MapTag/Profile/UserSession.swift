import Foundation
import Combine
import SwiftData

// user Model instead, or this and make this model. what s better for you
@Observable
class UserSession {
    var username: String = ""
    var displayName: String = ""
    var email: String = ""
    var isLoggedIn: Bool = false
}
