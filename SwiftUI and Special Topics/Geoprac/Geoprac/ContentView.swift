//
//  ContentView.swift
//  Geoprac
//
//  Created by Ethan Allgaier on 1/6/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
//        GeometryReader { geometry in
            HStack {
                Spacer()
                Rectangle()
                    .fill(.cyan)
//                    .frame(width: geometry.size.width / 2)//half the screen all the time
                    .containerRelativeFrame(.horizontal) {
                        width, height in
                        width / 2
                    }
                Spacer()
            }
            .background(.red)
//        }
//        .background(.orange)
    }
}

#Preview {
    ContentView()
}
