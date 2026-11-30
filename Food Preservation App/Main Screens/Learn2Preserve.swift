//
//  Learn2Preserve.swift
//  Food Preservation App
//
//  Created by Sean McDonnell on 11/30/26.
//

import SwiftUI

struct Learn2Preserve: View {
    @State private var searchItem = ""
    
    var body: some View {
        VStack {
            HStack {
                TextField("Search Food...", text: $searchItem)
                Image(systemName: "magnifyingglass")
            }
            .padding()
            .clipShape(RoundedRectangle(cornerRadius: 12))
            Button("Freezing") {
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.extraLarge)
            }
        }
    }


#Preview {
    Learn2Preserve()
}
