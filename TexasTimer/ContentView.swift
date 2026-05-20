import SwiftUI

struct ContentView: View {
    @State private var showTimer = false
    @State private var tournamentManager: TournamentManager?

    var body: some View {
        Group {
            if let manager = tournamentManager, showTimer {
                TimerView(manager: manager) {
                    showTimer = false
                    tournamentManager = nil
                }
                .statusBarHidden(true)
            } else {
                ConfigurationView { structure in
                    let manager = TournamentManager(structure: structure)
                    tournamentManager = manager
                    showTimer = true
                    manager.start()
                }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: showTimer)
    }
}

#Preview {
    ContentView()
}
