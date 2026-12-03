//
//  FullLog.swift
//  Food Preservation App
//
//  Created by Sean McDonnell on 12/3/26.
//

import SwiftUI

struct FullLog: View {
    
    @Environment(UserLog.self) private var userLog
    
    var body: some View {
        ZStack {
            Color(red: 246 / 255, green: 251/255, blue: 244/255)
                .ignoresSafeArea()
            
            VStack {
                Text("Your Log")
                    .font(.system(size: 34, weight: .black, design: .rounded))
                    .foregroundStyle( Color(
                        red: 255.0 / 255.0,
                        green: 138.0 / 255.0,
                        blue: 31.0 / 255.0 ))
                Spacer()

                
                if userLog.foods.isEmpty {
                    Text("There are currently no items in your log")
                    Spacer()

                }
                else {
                    List(
                        content: {
                            ForEach(userLog.foods, id: \.self) { food in
                                
                                //                                    private var logdate = food.logDATE
                                
                                ZStack {
                                    HStack {
                                        
                                        //                                                    RoundedRectangle(cornerRadius: 14)
                                        //                                                        .fill(.gray)
                                        //                                                        .frame(width: 65, height: 65)
                                        
                                        VStack(alignment: .leading){
                                            
                                            Text(food.itemName)
                                                .bold()
                                                .font(.title3)
                                                .padding(.top, 6)
                                            
                                            HStack {
                                                
                                                Text("Log Date: \(food.logDATE, format: .dateTime.month().day().year())")
                                                
                                            }
                                            
                                            
                                            
                                            Spacer()
                                        }
                                        .frame(height: 50)
                                        
                                        Spacer()
                                    }
                                    .frame(maxWidth: .infinity)
                                }
                            }
                        }
                    )
                    .scrollContentBackground(.hidden)
                }
            }
        }
    }
}

#Preview {
    FullLog()
        .environment(UserLog())
}
