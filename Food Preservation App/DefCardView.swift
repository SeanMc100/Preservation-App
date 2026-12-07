//
//  DefCardView.swift
//  Food Preservation App
//
//  Created by Asha  on 12/4/26.
//

import SwiftUI

struct DefCardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            Text("Definition")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.green)
            
            Text("A preservation method using temperatures between 0°F or below. ")
                .font(.system(size: 15))
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(15)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 15))    }
}

#Preview {
    DefCardView()
}
