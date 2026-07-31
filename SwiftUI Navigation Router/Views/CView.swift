//
//  CView.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

struct CView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack {
            Button("D") {
                router.navigate(to: .d)
            }
        }
        .navigationTitle("C")
    }
}

#Preview {
    CView().environmentObject(Router())
}
