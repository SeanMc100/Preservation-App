


import SwiftUI
import Playgrounds

struct ContentView: View {
    
    @Environment(UserLog.self) private var userLog
    @State private var showingSheet = false
        
    var body: some View {
        ZStack {
            Color(red: 246 / 255, green: 251/255, blue: 244/255)
                .ignoresSafeArea()
            
            VStack {
                VStack {
                    HStack {
                        Spacer()
                        Button("Button", systemImage: "plus.circle.fill") {
                            showingSheet = true
                        }
                        .sheet(isPresented: $showingSheet) {
                            UserLogView()
                        }
                        .padding(.trailing,30)
                        .labelStyle(.iconOnly)
                        .font(.largeTitle)
                    }
                    
                    Text("Detroit Fresh")
                        .padding(.top, 20)
                        .font(.largeTitle)
                        .bold()
                    Text("Check the Fridge!")
                    
                    Image("HomeBanner")
                    
                    HStack {
                        Text("Recently Logged")
                            .padding(.trailing, 170)
                            .padding(.top, 10)
                            .font(.title2)
                            .bold()
                    }
                    
                    if userLog.foods.isEmpty {
                        Text("There are currently no items in your log")
                            .padding(.top, 100)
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
                                                    .foregroundColor(.black)

                                                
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
                //            .safeAreaInset(edge: .bottom) {
                
                
//                Button {
//                    
//                } label: {
//                    Text("Learn to Preserve")
//                        .frame(height: 40)
//                }
//                .buttonStyle(.borderedProminent)
//                .tint(Color(red: 255/255, green: 138/255, blue: 31/255))
//                .buttonSizing(.flexible)
//                .frame(maxWidth:350)
                //            }
            }
        }
    }
    
}

#Preview {
    NavTabView()
        .environment(UserLog())
}
