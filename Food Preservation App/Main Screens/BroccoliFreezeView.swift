//
//  BroccoliFreezeView.swift
//  Food Preservation App
//
//  Created by Asha  on 12/1/26.
//

import SwiftUI

struct BroccoliFreezeView: View {
    var body: some View {
        ZStack {
            
            Color(
                red: 246.0 / 255.0,
                green: 251.0 / 255.0,
                blue: 244.0 / 255.0
            )
            .ignoresSafeArea()
            
            VStack{
                
                Text("Freezing")
                    .font(.system(size: 50, weight: .black, design: .rounded))
                    .foregroundStyle( Color(
                        red: 255.0 / 255.0,
                        green: 138.0 / 255.0,
                        blue: 31.0 / 255.0
                    ))
        
                Image("HomeBanner")
                
                Text ("Broccoli")
                    .font(.custom("Helvetica", size: 25))
                VStack {
                    Text(" Definition")
                        .font(.headline)
                        .foregroundStyle(.green)
                    Text("vnfjekbnfgkbngufknsvkldafnbjngjkfsnvkfl ")
                   
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 12) .fill(Color.white))
                VStack {
                    Text(" What You Need")
                        .font(.headline)
                        .foregroundStyle(.green)
                    Text("• Blahvnufjdkbnkgfnbjgknvfdkjbnjgkf ")
                    Text("• vdnsjkfb ngfjbknjdvnbjfdsbnjkbvjfd")
                    Text("•snfj ngfjbknjdvnbjfdsbnjkbvjfdksbvfj")
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 12) .fill(Color.white))
                VStack {
                    Text("How To")
                        .font(.headline)
                        .foregroundStyle(.green)
                    Text("1. Blahvnufjdkbnkgfnbjgknvfdkjbnjg ")
                    Text("2.vdnsjkfb ngfjbknjdvnbjfd")
                    Text("3.asnfj ngfjbknjdvnbjfdsbnjkbvjfdksbvfj")
                }
                .padding()
                .background(RoundedRectangle(cornerRadius: 12) .fill(Color.white))
               
                Button {
               
                               } label: {
                                   Text("Add to Log")
                                       .frame(height: 40)
                               }
                               .buttonStyle(.borderedProminent)
                               .tint(Color(red: 255/255, green: 138/255, blue: 31/255))
                               .buttonSizing(.flexible)
                               .frame(maxWidth:350)
                                           }
            }
        }
    }

#Preview {
    BroccoliFreezeView()
}
