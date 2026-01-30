//
//  SizeClassView.swift
//  Geoprac
//
//  Created by Ethan Allgaier on 1/6/26.
//
// This is if you wanted to have the same size for ipad and iphone.

import SwiftUI
//iphone(compact/regular) vs ipad(regular)
struct SizeClassView: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @Environment(\.verticalSizeClass) var verticalSizeClass
    
    
    var frameWidthDivisor: CGFloat {
        if verticalSizeClass == .compact {
            return 2
        } else {
            return 3
        }
    }
    var body: some View {
        VStack {
            if horizontalSizeClass == .compact {
                Text("Horizontal: Compact")
            } else {
                Text("Horizontal: Regular ")
            }
            if verticalSizeClass == .compact {
                Text("Vertical: Compact ")
            } else {
                Text("Vertical: Regular ")
            }
            GeometryReader { geometry in
                Rectangle()
                    .fill(.cyan)
                    .frame(width: geometry.size.width / frameWidthDivisor)
            }
        }
    }
}

#Preview {
    SizeClassView()
}
