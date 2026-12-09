//
//  UserLogView.swift
//  Food Preservation App
//
//  Created by Asha  on 11/25/26.
//

import SwiftUI

struct UserLogView: View {
    
        
        @Environment(UserLog.self) private var userLog
        @State private var foods = Foods()
        @State private var itemNAME = ""
        @State private var logDATE = Date()
        @State private var calendar = Date()
        @Environment(\.dismiss) private var dismiss
        @FocusState private var isFocused: Bool

    
    
        
        var body: some View {
            ZStack {
                Color(red: 246 / 255, green: 251/255, blue: 244/255)
                    .ignoresSafeArea()
                ScrollView {
                    HStack {
                        
                            Text("Add New Produce")
                                .font(.custom("Helvetica Light", size: 20))
                                .bold()
                                .frame(maxWidth: .infinity, alignment: .center)

//                        Button("Button", systemImage: "plus.circle.fill")
//                        {
//                            AddItem()
//                        }
//                        .padding(.trailing,5)
//                        .labelStyle(.iconOnly)
//                        .font(.largeTitle)
//                        .foregroundStyle(Color(red: 255/255, green: 138/255, blue: 31/255))

                        
                    }
                    .labelStyle(.iconOnly)
                    .frame(maxHeight: .infinity, alignment: .top)
                    VStack {

                        TextField("Item Name" , text:$foods.itemName)
                            .font(.custom("Helvetica Light", size: 20))
                            .padding()
                            .textFieldStyle(.plain)
                            .frame(maxWidth: .infinity)
                            .frame(height: 60)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.white)
                                    .stroke(Color.gray, lineWidth: 2)
                                )
                            .padding()
                            .contentShape(Rectangle())
                            .onTapGesture {
                                isFocused = true
                            }
//                        Canvas { context, size in
//                            var path = Path()
//                            path.move(to: CGPoint (x: 16, y: 0))
//                            path.addLine(to: CGPoint(x: size.width - 16, y: 0))
//                            context.stroke(path, with: .color(.black), lineWidth: 6)
//                        }
//                        .frame(height: 1)
                        
                        
//                        Toggle("Fresh?" , isOn: $foods.fresh)
//                            .font(.custom("Helvetica Light", size: 20))
//                            .padding()
//                        
//                        Toggle("Frozen?" , isOn: $foods.frozen)
//                            .font(.custom("Helvetica Light", size: 20))
//                            .padding()
//                        
//                        Toggle("Cooked?" , isOn: $foods.cooked)
//                            .font(.custom("Helvetica Light", size: 20))
//                            .padding()
                        
                        VStack {
                            Text ("Set A Reminder")
                                .font(.custom("Helvetica Bold", size: 20))
                                .padding(10)
                                .padding(.bottom, -15)
                        }
                        
                        VStack {
                            
                            DatePicker(
                                "Start Date",
                                selection: $calendar,
                                displayedComponents: [.date]
                            )
                            .datePickerStyle(.graphical)
                            .tint(Color(red: 255/255, green: 138/255, blue: 31/255))
                            DatePicker (
                                "Reminder Time",
                                selection: $logDATE ,
                                displayedComponents: [.hourAndMinute]
                            )
                            .font(.system(size: 20))
                            .padding ()
                        }
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(.white)
                                .stroke(Color.gray, lineWidth: 2)
                        )
                        .padding()
                        
                        
                        Toggle("Preserved?" , isOn: $foods.preserved)
                            .font(.custom("Helvetica Light", size: 20))
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(.white)
                                    .stroke(Color.gray, lineWidth: 2)
                            )
                            .padding(.leading)
                            .padding(.trailing)
                        
                        if foods.preserved == true {
                            TextField("Type of Preservation" , text:$itemNAME)
                                .font(.custom("Helvetica Light", size: 20))
                                .padding()
                                .textFieldStyle(.plain)
                                .frame(maxWidth: .infinity)
                                .frame(height: 60)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(.white)
                                        .stroke(Color.gray, lineWidth: 2)
                                )
                                .padding()
                                .contentShape(Rectangle())
                                .onTapGesture {
                                    isFocused = true
                                }
                        }
//                        Canvas { context, size in
//                            var path = Path()
//                            path.move(to: CGPoint (x: 16, y: 0))
//                            path.addLine(to: CGPoint(x: size.width - 16, y: 0))
//                            context.stroke(path, with: .color(.black), lineWidth: 6)
//                        }
//                        .frame(height: 1)
                        Button {
                            
                            if foods.itemName != "" {
                                AddItem()
                                dismiss()
                            }
                        } label: {
                            Text("Add Item")
                                .frame(height: 40)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(red: 255/255, green: 138/255, blue: 31/255))
                        .buttonSizing(.flexible)
                        .frame(maxWidth:350)
                        .padding(.top, 20)
                    }
                    
                }
                .padding(.bottom, 20)
                .padding(.top, 25)
                
            }
        }
        
        func AddItem() {
            
            var newFood = Foods(itemName: foods.itemName, fresh: foods.fresh)
            
            userLog.foods.append(newFood)
            
        }
}

#Preview {
    UserLogView()
        .environment(UserLog())
}

