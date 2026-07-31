//
//  AView.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

struct AView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack {
            Button("B") {
                router.navigate(to: .b)
            }
        }
        .navigationTitle("A")
    }
}

#Preview {
    AView().environmentObject(Router())
}
