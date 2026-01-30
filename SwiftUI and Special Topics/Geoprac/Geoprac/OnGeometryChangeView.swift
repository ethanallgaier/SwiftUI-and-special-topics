//
//  OnGeometryChangeView.swift
//  Geoprac
//
//  Created by Ethan Allgaier on 1/6/26.
//

import SwiftUI

struct OnGeometryChangeView: View {
    @State private var text = ""
    @State private var textSize: CGSize = .zero
    
    
    var body: some View {
        Text(text)
            .onGeometryChange(for: CGSize.self) {
                geometry in
                geometry.size
            } action: { newValue in
            textSize = newValue
    }
        Rectangle()
            .fill(Color.black)
            .frame(width: textSize.width,
                   height: 5)
        
        
        TextField("Enter text", text: $text)
    }
}









#Preview {
    OnGeometryChangeView()
}
