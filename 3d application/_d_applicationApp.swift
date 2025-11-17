import SwiftUI

@main
struct _d_applicationApp: App {
    
    init() {
        print("⚙️ Running App Startup…")

        // 1. Run the mesh report for debugging
        guard let url = Bundle.main.url(forResource: "3d", withExtension: "usdz") else {
            print("❌ ERROR: 3d.usdz missing from bundle")
            return
        }
        dumpAssetMeshReport(inputURL: url) // This function is in RoomProcessor.swift
        print("✅ Mesh report complete.")
        
        // 2. We no longer try to create a cleaned file.
        // The cleaning will be done in real-time in ContentView.

        print("🚀 Proceeding to visualization…")
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
