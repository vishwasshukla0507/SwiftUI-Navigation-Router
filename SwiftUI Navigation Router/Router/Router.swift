//
//  Router.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI
import Combine

final class Router: ObservableObject {
    @Published var navPath: NavigationPath = .init()
    @Published var navigationStack: [Destination] = []
    @Published var root: RootFlow = .a
    
    enum Destination: Codable, Hashable {
        case a
        case b
        case c
        case d
    }
    
    enum RootFlow {
        case a
        case e
    }
    
    func navigate(to destination: Destination) {
        navPath.append(destination)
        navigationStack.append(destination)
    }
    
    func navigateBack() {
        guard navPath.count > 0 else { return }
        navPath.removeLast()
        navigationStack.removeLast()
    }
    
    func navigateToRoot() {
        guard navPath.count > 0 else { return }
        navPath.removeLast(navPath.count)
        navigationStack.removeAll()
    }
    
    func navigateBack(to target: Destination) {
        guard !navigationStack.isEmpty else { return }
        while let last = navigationStack.last, last != target {
            navPath.removeLast()
            navigationStack.removeLast()
        }
    }
    
    func setRoot(_ root: RootFlow) {
        self.root = root
        navigateToRoot()
    }
}
