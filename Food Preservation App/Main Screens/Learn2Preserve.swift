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
    
    
    @State var preservationDefintion: [PreservationDefinitions] = [
        PreservationDefinitions(method: .frozen, imageName: "frozenFOOD",symbolName: "snowflake", definition: "A preservation method using temperatures between 0°F or below. "),
        PreservationDefinitions(method: .jarred, imageName: "jarringFOOD", symbolName: "waterbottle.fill", definition: "Packing food into glass jars and heating them to kill bacteria and create an airtight vacuum seal."),
        PreservationDefinitions(method: .pickled, imageName: "picklingFOOD",symbolName: "archivebox.fill", definition: "A method that extends shelf life by soaking foods in an acidic vinegar solution or a salty brine.")
    ]
    
    let foodCatalog = [
        Foods(itemName: "Carrots"),
        Foods(itemName: "Strawberries"),
        Foods(itemName: "Blueberries"),
        Foods(itemName: "Raspberries"),
        Foods(itemName: "Tomatoes"),
        Foods(itemName: "Cucumbers"),
        Foods(itemName: "Apples"),
        Foods(itemName: "Pears")
    ]
    
    let bgColor: Color = Color(red: 255.0 / 255.0, green: 138.0 / 255.0, blue: 31.0 / 255.0)
    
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
                    blue: 244.0 / 255.0)
                .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    
                    Text("Learn to Preserve")
                        .font(.system(size: 34, weight: .black, design: .rounded))
                        .foregroundStyle( Color(
                            red: 255.0 / 255.0,
                            green: 138.0 / 255.0,
                            blue: 31.0 / 255.0 ))
                    
                    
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
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(.black.opacity(0.3), lineWidth: 1)
                        }
                        
                        
                        if !searchItem.isEmpty {
                            ForEach(filteredFoods) { food in
                                NavigationLink {
                                    BroccoliView(foodName: food.itemName)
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
                    
                
//                    ForEach(preservationDefintion, id: \.self) { method in
//                        NavigationLink{
//                            BroccoliFreezeView(method: method.method.rawValue , foodName: "",perservationDefinition: method)
//                        }label: {
//                            HStack {
//                                Image(systemName: method.symbolName)
//                                    .font(.largeTitle)
//                                    .foregroundStyle(bgColor)
//                                
//                                    .frame(width: 80)
//                                    .frame(height: 80)
//                                    .background(Color.white)
//                                    .clipShape(RoundedRectangle(cornerRadius: 20))
//                                    .padding(.leading, -27)
//                                    .padding(.trailing, 10)
//                            
//                                Text(method.method.rawValue)
//                                    .font(.system(size: 50, weight: .heavy, design: .rounded))
//                                    .foregroundStyle(.white)
//                            }
//                                    .frame(maxWidth: 450)
//                                    .frame(height: 110)
//                                    .background(
//                                        Color(
//                                            bgColor
//                                        )
//                                    )
//                                    .clipShape(RoundedRectangle(cornerRadius: 30))
//                        }
//                        
//                    }
                    NavigationLink{
                        FreezingView()
                    }label: {
                        HStack {
                            Image(systemName: "snowflake")
                                .font(.largeTitle)
                                .foregroundStyle(bgColor)
                            
                                .frame(width: 80)
                                .frame(height: 80)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .padding(.leading, -27)
                                .padding(.trailing, 10)
                        
                            Text("Freezing")
                                .font(.system(size: 50, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                        }
                                .frame(maxWidth: 450)
                                .frame(height: 110)
                                .background(
                                    Color(
                                        bgColor
                                    )
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 30))
                    }
                    .accessibilityLabel("Freezing")
                    
                    
                    NavigationLink{
                        PicklingView()
                    } label: {
                        HStack {
                            Image(systemName: "waterbottle.fill")
                                .font(.largeTitle)
                                .foregroundStyle(bgColor)
                            
                                .frame(width: 80)
                                .frame(height: 80)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .padding(.leading, -40)
                                .padding(.trailing, 10)
                            
                            Text("Pickling")
                                .font(.system(size: 50, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)

                        }
                            .frame(maxWidth: 450)
                            .frame(height: 110)
                            .background(
                                Color(
                                    bgColor
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 30))
                    }
                    
                    NavigationLink{
                        JarringView ()
                    } label: {
                        
                        HStack {
                            Image(systemName: "archivebox.fill")
                                .font(.largeTitle)
                                .foregroundStyle(bgColor)
                            
                                .frame(width: 80)
                                .frame(height: 80)
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                .padding(.leading, -58)
                                .padding(.trailing, 10)
                            
                            Text("Jarring")
                                .font(.system(size: 50, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                        }
                            .frame(maxWidth: 450)
                            .frame(height: 110)
                            .background(
                                Color(
                                    bgColor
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
