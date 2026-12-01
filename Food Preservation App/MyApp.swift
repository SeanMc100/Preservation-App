import SwiftUI

@main struct MyApp: App {
    
    @State private var userLog = UserLog()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(userLog)
        }
    }
}
