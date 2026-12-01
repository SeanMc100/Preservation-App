//
//  FreezingView.swift
//  Food Preservation App
//
//  Created by Asha  on 11/30/26.
//

import SwiftUI

struct FreezingView: View {
    var body: some View {
        ZStack {
          
            Color(
                red: 246.0 / 255.0,
                green: 251.0 / 255.0,
                blue: 244.0 / 255.0
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {

                Text("Freeze It!")
                    .font(.system(size: 34, weight: .black, design: .rounded))
                       .foregroundStyle( Color(
                          red: 255.0 / 255.0,
                          green: 138.0 / 255.0,
                          blue: 31.0 / 255.0
                      ))
                       
                       .offset(x: -2, y: 0)
                       .padding()
                
                HStack {
                    Button {
                    } label: {
                        Text("Tomatoes")
                            .font(.custom("Helvetica", size: 22))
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
                            .font(.custom("Helvetica", size: 22))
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
                            .font(.custom("Helvetica", size: 22))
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
                            .font(.custom("Helvetica", size: 22))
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
                            .font(.custom("Helvetica", size: 22))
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
                            .font(.custom("Helvetica", size: 22))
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
                }
            }
        }
    }


#Preview {
    FreezingView()
}
