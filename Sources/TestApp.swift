import SwiftUI

@main
struct TestApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var message = "Appuie sur le bouton"

    var body: some View {
        VStack(spacing: 20) {
            Text("Hello iPhone 14 Pro 👋").font(.title)
            Text(message)
            Button("Écrire un log") {
                Log.write("Test à \(Date())")
                message = "Log écrit ! Regarde dans Fichiers"
            }
        }
    }
}

// Écrit les logs dans un fichier visible dans l'app Fichiers
enum Log {
    static func write(_ text: String) {
        let url = FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("log.txt")
        let line = text + "\n"
        if let handle = try? FileHandle(forWritingTo: url) {
            handle.seekToEndOfFile()
            handle.write(line.data(using: .utf8)!)
            try? handle.close()
        } else {
            try? line.write(to: url, atomically: true, encoding: .utf8)
        }
    }
}
