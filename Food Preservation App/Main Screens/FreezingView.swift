//
//  FreezingView.swift
//  Food Preservation App
//
//  Created by Asha  on 11/30/26.
//

import SwiftUI

struct FreezingView: View {
    
    @State private var method = "Freezing"
    private var foregroundColor = Color(.white)
    
    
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
                    
                    Text("Freeze It!")
                        .font(.system(size: 50, weight: .black, design: .rounded))
                        .foregroundStyle( Color(
                            red: 255.0 / 255.0,
                            green: 138.0 / 255.0,
                            blue: 31.0 / 255.0
                        ))
                    
                        .offset(x: -2, y: 0)
                        .padding()
                    

                        NavigationLink {
                            BroccoliFreezeView (method: method, foodName: "Tomatoes")
                        } label: {
                            Text("Tomatoes")
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(foregroundColor)
                                .frame(maxWidth: 350)
                                .frame(height: 80)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
                        
                        
                        NavigationLink {
                            BroccoliFreezeView (method: method, foodName: "Carrots")
                        } label: {
                            Text("Carrots")
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(foregroundColor)
                                .frame(maxWidth: 350)
                                .frame(height: 80)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
//                    }
//                    .padding(.horizontal, 20)
//                    .padding(.top, 10)
//                    HStack {
                        NavigationLink {
                            BroccoliFreezeView (method: method, foodName: "Strawberries")
                        } label: {
                            Text("Strawberry")
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(foregroundColor)
                                .frame(maxWidth: 350)
                                .frame(height: 80)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
                        NavigationLink {
                            BroccoliFreezeView (method: method, foodName: "Blueberries")
                        } label: {
                            Text("Blueberries")
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(foregroundColor)
                                .frame(maxWidth: 350)
                                .frame(height: 80)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
//                    }
//                    .padding(.horizontal, 20)
//                    .padding(.top, 10)
//                    HStack {
                        NavigationLink {
                            BroccoliFreezeView (method: method, foodName: "Apples")
                        } label: {
                            Text("Apples")
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(foregroundColor)
                                .frame(maxWidth: 350)
                                .frame(height: 80)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
                        NavigationLink {
                            BroccoliFreezeView (method: method, foodName: "Pears")
                        } label: {
                            Text("Pears")
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(foregroundColor)
                                .frame(maxWidth: 350)
                                .frame(height: 80)
                                .background(
                                    Color(
                                        red: 255.0 / 255.0,
                                        green: 138.0 / 255.0,
                                        blue: 31.0 / 255.0
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                        }
//                    }
//                    
//                    .padding(.horizontal, 20)
//                    .padding(.top, 10)
                }
                Spacer()
            }
            
        }
    }
}

#Preview {
    FreezingView()
}
