//
//  BroccoliView.swift
//  Food Preservation App
//
//  Created by Asha  on 11/30/26.
//

import SwiftUI

struct BroccoliView: View {
    
    var foodName: String
    
    var body: some View {
        NavigationStack {
            ZStack {
                
                Color(
                    red: 246.0 / 255.0,
                    green: 251.0 / 255.0,
                    blue: 244.0 / 255.0
                )
                .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    
                    Text(foodName)
                        .font(.system(size: 50, weight: .black, design: .rounded))
                        .foregroundStyle( Color(
                            red: 255.0 / 255.0,
                            green: 138.0 / 255.0,
                            blue: 31.0 / 255.0
                        ))
                    
                        .offset(x: -2, y: 0)
                        .padding()
                    
                    if preservationGuides["\(foodName)-Freezing"] != nil {
                        NavigationLink {
                            BroccoliFreezeView (method: "Freezing", foodName: foodName)
                        } label: {
                            Text("Freeze It!")
                                .font(.system(size: 40, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(maxWidth: 250)
                                .frame(height: 150)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
                    }
                    
                    if preservationGuides["\(foodName)-Pickling"] != nil {
                        NavigationLink {
                            BroccoliFreezeView (method: "Pickling", foodName: foodName)
                        } label: {
                            Text("Pickle It!")
                                .font(.system(size: 40, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(maxWidth: 250)
                                .frame(height: 150)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
                        
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        
                    }
                    
                    if preservationGuides["\(foodName)-Sugaring"] != nil {
                        NavigationLink {
                            BroccoliFreezeView (method: "Sugaring", foodName: foodName)
                        } label: {
                            Text("Jar It!")
                                .font(.system(size: 40, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                                .frame(maxWidth: 250)
                                .frame(height: 150)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
                        
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                    }
                }
            }
            
        }
    }
}
#Preview {
    BroccoliView(foodName: "Strawberries")
}
