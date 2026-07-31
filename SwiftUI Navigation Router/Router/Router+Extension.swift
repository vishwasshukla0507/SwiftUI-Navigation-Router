//
//  Router+Extension.swift
//  SwiftUI Navigation Router
//
//  Created by Vishwas Shukla on 31/07/26.
//

import SwiftUI

extension Router {
    
    @ViewBuilder
    func destination(for flow: Destination) -> some View {
        switch flow {
        case .a:
            AView()
        case .b:
            BView()
        case .c:
            CView()
        case .d:
            DView()
        }
    }
}
