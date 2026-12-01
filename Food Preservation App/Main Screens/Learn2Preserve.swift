//
//  Learn2Preserve.swift
//  Food Preservation App
//
//  Created by Sean McDonnell on 11/30/26.
//

import SwiftUI

struct Learn2Preserve: View {
    struct Foods: Identifiable {
        let id = UUID()
        var itemName: String
    }
    @State private var searchItem = ""
    @State private var showSuggestions = false
    
    
    let foodCatalog = [
        Foods(itemName: "Carrot"),
        Foods(itemName: "Strawberry"),
        Foods(itemName: "Blueberries"),
        Foods(itemName: "Tomatoes"),
        Foods(itemName: "Cucumber"),
        Foods(itemName: "Broccoli"),
        Foods(itemName: "Apple"),
        Foods(itemName: "Pear")
    ]
    
    var filteredFoods: [Foods] {
        foodCatalog.filter {
            $0.itemName.localizedCaseInsensitiveContains(searchItem)
        }
    }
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

                      Text("Learn to Preserve")
                          .font(.system(size: 34, weight: .black, design: .rounded))
                             .foregroundStyle( Color(
                                red: 255.0 / 255.0,
                                green: 138.0 / 255.0,
                                blue: 31.0 / 255.0
                            ))
                             
//                             .offset(x: -2, y: 0)
             
                      VStack(spacing: 0) {
                          HStack {
                              TextField("Search foods...", text: $searchItem)
                              Image(systemName: "magnifyingglass")
                          }
                          .padding()
                          .background(
                              Color(
                                  red: 246.0 / 255.0,
                                  green: 251.0 / 255.0,
                                  blue: 244.0 / 255.0
                              )
                          )
                          .clipShape(RoundedRectangle(cornerRadius: 15))
                          .overlay {
                              RoundedRectangle(cornerRadius: 15)
                                  .stroke(.gray.opacity(0.3), lineWidth: 1)
                          }

                        
                          if !searchItem.isEmpty {
                              ForEach(filteredFoods) { food in
                                  NavigationLink {
                                      if food.itemName == "Broccoli" {
                                          BroccoliView ()
                                      } else {
                                          Text(food.itemName)
                                      }

                                  } label: {
                                      Text(food.itemName)
                                          .foregroundStyle(.black)
                                          .frame(maxWidth: .infinity, alignment: .leading)
                                          .padding()
                                          .background(
                                              Color(
                                                  red: 246.0 / 255.0,
                                                  green: 251.0 / 255.0,
                                                  blue: 244.0 / 255.0
                                              )
                                          )
                                  }
                              }
                          }
                      }

                      NavigationLink{
                          FreezingView()
                      }label: {
                          Text("Freezing")
                              .font(.system(size: 50, weight: .heavy, design: .rounded))
                              .foregroundStyle(.black)
                              .frame(maxWidth: 450)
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
                          Text("Pickling")
                              .font(.system(size: 50, weight: .heavy, design: .rounded))
//                              .font(.custom("Helvetica", size: 45))
                              .foregroundStyle(.black)
                              .frame(maxWidth: 450)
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
                          Text("Jarring")
                              .font(.system(size: 50, weight: .heavy, design: .rounded))
                              .foregroundStyle(.black)
                              .frame(maxWidth: 450)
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

                      Spacer()
                  }
                  .padding(.horizontal, 20)
                  .padding(.top, 10)
              }
          }
      
      }
   
    }

#Preview {
    Learn2Preserve()
}
