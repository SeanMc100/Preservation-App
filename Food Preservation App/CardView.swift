//
//  RQCardView.swift
//  Food Preservation App
//
//  Created by Asha  on 12/3/26.
//

import SwiftUI

struct CardView: View {
    @State var foodName: String
    @State var method: String
    var headingText:String
    var body: some View {
        VStack(alignment: .leading, spacing: 6)  {
//            Text("\(headingText)")
//                .font(.system(size: 20, weight: .bold))
//                .foregroundStyle(.green)
            Text("What You Need")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.green)
            
            ForEach(preservationGuides["\(foodName)-\(method)"]?.requirements ?? [], id:\.self) { food in
                
                HStack(/*alignment: .leading*/ spacing: 8) {
                    Text("•")
                    .bold()
                    Text("")
                    Text(food)
            
                }
                
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(15)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    CardView(foodName: "Tomatoes", method: "Sugaring", headingText: "What you need")
}
