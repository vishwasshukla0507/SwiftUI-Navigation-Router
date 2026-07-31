//
//  DView.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

struct DView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack(spacing: 80) {
            Button("C - Navigate Back") {
                router.navigateBack()
            }
            
            Button("Home - A - Root") {
                router.navigateToRoot()
            }
            
            Button("B - Navigate back to particular screen") {
                router.navigateBack(to: .b)
            }
            
            Button("Set new root E") {
                router.setRoot(.e)
            }
        }
        .navigationTitle("D")
    }
}

#Preview {
    DView().environmentObject(Router())
}
