//
//  EView.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

struct EView: View {
    var body: some View {
        VStack {
            Text("E - New Root")
        }
        .navigationTitle("E")
    }
}

#Preview {
    EView().environmentObject(Router())
}
