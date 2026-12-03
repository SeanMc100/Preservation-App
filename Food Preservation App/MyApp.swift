import SwiftUI

@main struct MyApp: App {
    
    @State private var userLog = UserLog()
    
    var body: some Scene {
        WindowGroup {
            NavTabView()
                .environment(userLog)
        }
    }
}

//#Preview {
//    NavTabView()
//        .environment(userLog())
//}
