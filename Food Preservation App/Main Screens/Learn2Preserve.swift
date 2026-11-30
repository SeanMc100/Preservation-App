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
        ZStack {
            Color(red: 246 / 255, green: 251/255, blue: 244/255)
                .ignoresSafeArea()
            VStack {
                HStack {
                    TextField("Search Food...", text: $searchItem)
                    Image(systemName: "magnifyingglass")
                    
                    Spacer()
                }
                .padding()
                .clipShape(Capsule())
//                .padding(.bottom)
                
                Button {
                    
                } label: {
                    Text("Freezing")
                        .font(.custom("Helvetica Light" , size: 22))
                        .foregroundStyle(.black)
                        .frame(maxWidth: 250)
                        .frame(height: 150)
                        .background(Color(red: 255/255, green: 138/255, blue: 31/255)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                    )
                }
                
                Button {
                    
                } label: {
                    Text("Pickling")
                        .font(.custom("Helvetica Light" , size: 22))
                        .foregroundStyle(.black)
                        .frame(maxWidth: 250)
                        .frame(height: 150)
                        .background(Color(red: 255/255, green: 138/255, blue: 31/255)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                    )
                }
                
                Button {
                    
                } label: {
                    Text("Jarring")
                        .font(.custom("Helvetica Light" , size: 22))
                        .foregroundStyle(.black)
                        .frame(maxWidth: 250)
                        .frame(height: 150)
                        .background(Color(red: 255/255, green: 138/255, blue: 31/255)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                  )
                }
                
             Spacer()
            }
        }
    }
}

#Preview {
    Learn2Preserve()
}
