//
//  StepsCardView.swift
//  Food Preservation App
//
//  Created by Asha  on 12/3/26.
//
//
import SwiftUI

struct StepsCardView: View {
    var foodName:  String
    var method: String
    
    var body: some View {
        
        VStack(alignment: .leading, spacing: 2) {
            
            Text("How To Do It")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.green)
            
            ForEach(preservationGuides["\(foodName)-\(method)"]?.steps ?? [], id:\.self) { food in
                Text("")
                Text(food)
                    .font(.system(size: 15))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(15)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
}

#Preview {
    StepsCardView(foodName: "Tomatoes", method: "Freezing")
}
