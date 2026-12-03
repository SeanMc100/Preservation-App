//
//  JarringView.swift
//  Food Preservation App
//
//  Created by Asha  on 12/1/26.
//

import SwiftUI

struct JarringView: View {
    
    @State private var method = "Sugaring"
    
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
                    
                    Text("Jar It!")
                        .font(.system(size: 50, weight: .black, design: .rounded))
                        .foregroundStyle( Color(
                            red: 255.0 / 255.0,
                            green: 138.0 / 255.0,
                            blue: 31.0 / 255.0
                        ))
                    
                        .offset(x: -2, y: 0)
                        .padding()
                    ScrollView {
                        HStack {
                            NavigationLink {
                                BroccoliFreezeView (method: method, foodName: "Tomatoes")
                            } label: {
                                Text("Tomatoes")
                                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                                    .foregroundStyle(.black)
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
                            
                            
                            Button {
                            } label: {
                                Text("Carrots")
                                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                                    .foregroundStyle(.black)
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
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        HStack {
                            Button {
                            } label: {
                                Text("Strawberry")
                                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                                    .foregroundStyle(.black)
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
                            Button {
                            } label: {
                                Text("Blueberries")
                                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                                    .foregroundStyle(.black)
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
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        HStack {
                            Button {
                            } label: {
                                Text("Apples")
                                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                                    .foregroundStyle(.black)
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
                            Button {
                            } label: {
                                Text("Pears")
                                    .font(.system(size: 20, weight: .heavy, design: .rounded))
                                    .foregroundStyle(.black)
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
                        .padding(.horizontal, 20)
                        .padding(.top, 10)
                        
                        Button {
                        } label: {
                            Text("Cucumbers")
                                .font(.system(size: 20, weight: .heavy, design: .rounded))
                                .foregroundStyle(.black)
                                .frame(maxWidth: 350)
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
                    Spacer()
                }
                
            }

        }
    }
}

#Preview {
    JarringView()
}
