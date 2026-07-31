//
//  BView.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

struct BView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack {
            Button("C") {
                router.navigate(to: .c)
            }
        }
        .navigationTitle("B")
    }
}

#Preview {
    BView().environmentObject(Router())
}
