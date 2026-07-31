//
//  ContentView.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack {
            if router.root == .a {
                AView()
            } else {
                EView()
            }
        }
        .padding()
    }
}

#Preview {
    ContentView().environmentObject(Router())
}
