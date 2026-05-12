import SwiftUI
import SwiftData
import TouchVisualizer
import os


extension Logger {
    private static var subsystem = Bundle.main.bundleIdentifier ?? "com.yourapp.MyApp"
    static let networking = Logger(subsystem: subsystem, category: "networking")
}

@main
struct MapTagApp: App {
    //best way it to keep this file and files defined in AppContent View (but better move them too) for mor clean way of codebase
    @State private var userSession = UserSession()
    
    init() {
        Visualizer.start()
    }
    
    var body: some Scene {
        WindowGroup {
            AppContentView()
                .modelContainer(for: [MTPlacemark.self, UserModel.self])
        }
        //combine userSession and UserModel to one persistent Model across the App
        .environment(userSession)
    }
}
