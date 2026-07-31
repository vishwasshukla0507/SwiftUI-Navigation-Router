//
//  SwiftUI_Navigation_RouterApp.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

@main
struct SwiftUI_Navigation_RouterApp: App {
    @ObservedObject var router = Router()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.navPath) {
                ContentView()
                    .navigationDestination(for: Router.Destination.self) { destination in
                        router.destination(for: destination)
                    }
            }
            .environmentObject(router)
        }
    }
}
