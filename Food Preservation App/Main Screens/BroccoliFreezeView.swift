//
//  BroccoliFreezeView.swift
//  Food Preservation App
//
//  Created by Asha  on 12/1/26.
//

import SwiftUI

struct BroccoliFreezeView: View {
    
    @State var method: String
    @State var foodName: String
    @State var perservationDefinition: PreservationDefinitions = PreservationDefinitions(method: .frozen, imageName: "", symbolName: "", definition: "")
    

    
    @Environment(\.dismiss) private var dismiss
    
    
    private let orange = Color(
        red: 255.0 / 255.0,
        green: 138.0 / 255.0,
        blue: 31.0 / 255.0
    )
    
    private let green = Color(
        red: 20.0 / 255.0,
        green: 130.0 / 255.0,
        blue: 65.0 / 255.0
    )
    
    var body: some View {
        
        GeometryReader { geometry in
            
            ZStack {
                Color(red: 246 / 255, green: 251/255, blue: 244/255)
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    
                    VStack(spacing: 0) {
                        
                        // TOP IMAGE
                        
                        ZStack(alignment: .topLeading) {
                            
                            Image(method)
                                .resizable()
                                .scaledToFill()
                                .frame(
                                    width: geometry.size.width,
                                    height: 225,
                                    alignment: .top
                                )
                                .clipped()
                            
                            //
                        }
                        .frame(height: 225)
                        
                        // CREAM CONTENT PANEL
                        
                        VStack(spacing: 10) {
                            
                            // TITLE
                            
                            Text(method)
                                .font(.system(
                                    size: 25,
                                    weight: .heavy,
                                    design: .rounded
                                ))
                                .foregroundStyle(Color(
                                    red: 27/255,
                                    green: 43/255,
                                    blue: 32/255
                                ))
                                .frame(maxWidth: .infinity)
                                .padding(.top, 2)
                            Text(foodName)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundStyle(.secondary)
                            
                            // DEFINITION
                            


                            
                            VStack(alignment: .leading, spacing: 6) {
                                
                                //                                Text("Definition")
                                //                                    .font(.system(size: 15, weight: .bold))
                                //                                    .foregroundStyle(.green)
                                
                                DefCardView(method: method)
                            }
                            .foregroundColor(.black)

                                
//                                Text(definitions[method] ?? "")
//                                    .font(.system(size: 15))
//                                    .foregroundStyle(.primary)
//                            }
//                            .frame(maxWidth: .infinity, alignment: .leading)
//                            .padding(15)
//                            .background(.white)
//                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            
                            // WHAT YOU NEED
                            
                            VStack(alignment: .leading, spacing: 6) {
                                
//                                Text("What you need")
//                                    .font(.system(size: 12, weight: .bold))
//                                    .foregroundStyle(green)
                                CardView(foodName: foodName, method: method, headingText: "")
                                    .foregroundColor(.black)
                                    .padding()
                                
                                //                                ForEach(preservationGuides["\(foodName)-\(method)"]?.requirements ?? [], id:\.self) { food in
                                //                                    Text("")
                                //                                    Text(food)
                                //                                        .font(.system(size: 11))
                                //                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(15)
                            .background(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                            
                            // HOW TO DO IT
                            
                           StepsCardView(foodName: foodName, method: method)
                                .foregroundColor(.black)

//
                            // BOTTOM BUTTON
                            
                            Button {
                                
                            } label: {
                                
                                Text("Add to Log")
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 49)
                                    .background(orange)
                                    .clipShape(Capsule())
                            }
                            .padding(.top, 4)
                            .padding(.bottom, 18)
                            
                        }
                        .padding(.horizontal, 17)
                        .padding(.top, 10)
                        .background {
                            UnevenRoundedRectangle(
                                topLeadingRadius: 34,
                                bottomLeadingRadius: 30,
                                bottomTrailingRadius: 30,
                                topTrailingRadius: 34
                            )
                            .fill(Color(red: 246 / 255, green: 251/255, blue: 244/255))
                        }
                        .padding(.top, -25)
                        
                    }
                }
                .ignoresSafeArea(edges: .top)
            }
        }
        //        .toolbar(.hidden, for: .navigationBar)
    }
}



#Preview {
    NavigationStack {
        BroccoliFreezeView(
            method: "Freezing",
            foodName: "Strawberries"
        )
    }
}

//import SwiftUI
//
//struct BroccoliFreezeView: View {
//    
//    @State var method: String
//    @State var foodName: String
//    
//    var body: some View {
//        ZStack {
//            
//            Color(
//                red: 246.0 / 255.0,
//                green: 251.0 / 255.0,
//                blue: 244.0 / 255.0
//            )
//            .ignoresSafeArea()
//            
//            ScrollView {
//                VStack{
//                    
//                    Text("Freezing")
//                        .font(.system(size: 50, weight: .black, design: .rounded))
//                        .foregroundStyle( Color(
//                            red: 255.0 / 255.0,
//                            green: 138.0 / 255.0,
//                            blue: 31.0 / 255.0
//                        ))
//                    
//                    Image("HomeBanner")
//                        .resizable()
//                        .scaledToFill()
//                        .frame(maxWidth: .infinity)
//                        .frame(height: 230)
//                        .clipped()
//                        .overlay(alignment: .bottom) {
//                                                    LinearGradient(
//                                                        colors: [.clear, .black.opacity(0.25)],
//                                                        startPoint: .center,
//                                                        endPoint: .bottom
//                                                    )
//                                                }
//                    
//                    
//                    Text (foodName)
//                        .font(.custom("STIX Two Math", size: 25))
//                    VStack {
//                        Text("Definition")
//                            .font(.headline)
//                            .foregroundStyle(.green)
//                        
//                        
//                    }
//                    .padding()
//                    .background(RoundedRectangle(cornerRadius: 12) .fill(Color.white))
//                    TestView(foodName: foodName, method: method, headingText: "What You Need")
////                    VStack {
////                        Text(" What You Need")
////                            .font(.headline)
////                            .foregroundStyle(.green)
////                        ForEach(preservationGuides["\(foodName)-\(method)"]?.requirements ?? [], id:\.self) { food in
////                            Text("")
////                            Text(food)
////                        }
////                    }
//                    .padding()
//                    .background(RoundedRectangle(cornerRadius: 12) .fill(Color.white))
//                    
//                  
//                    TestView(foodName: foodName, method: method, headingText: "How To")
//             
////                    VStack {
////                        Text("How To")
////                            .font(.headline)
////                            .foregroundStyle(.green)
////                        ForEach(preservationGuides["\(foodName)-\(method)"]?.steps ?? [], id:\.self) { food in
////                            Text("")
////                            Text(food)
////                        }
////                    }
////                    .padding()
////                    .background(RoundedRectangle(cornerRadius: 12) .fill(Color.white))
//                    
//                    Button {
//                        
//                    } label: {
//                        Text("Add to Log")
//                            .frame(height: 40)
//                    }
//                    .buttonStyle(.borderedProminent)
//                    .tint(Color(red: 255/255, green: 138/255, blue: 31/255))
//                    .buttonSizing(.flexible)
//                    .frame(maxWidth:350)
//                }
//            }
//        }
//    }
//}
//
//#Preview {
//    BroccoliFreezeView(method: "Sugaring", foodName: "Tomatoes")
//}
