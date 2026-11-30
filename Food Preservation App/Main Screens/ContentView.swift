import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View {
        ZStack {
            Color(red: 246 / 255, green: 251/255, blue: 244/255)
                .ignoresSafeArea()
            
            VStack {
                VStack {
                    HStack {
                        Spacer()
                        Button("Button", systemImage: "plus.circle.fill") {
                            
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
                            .padding(.leading, 25)
                            .padding(.top, 10)
                            .font(.title2)
                            .bold()
                        Spacer()
                    }
                    
                    ScrollView {
                        ForEach(0...4, id: \.self) { index in
                            LogItem()
                        }
                    }
                }
                //            .safeAreaInset(edge: .bottom) {
                
                Button {
                    
                } label: {
                    Text("Learn to Preserve")
                        .frame(height: 40)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 255/255, green: 138/255, blue: 31/255))
                .buttonSizing(.flexible)
                .frame(maxWidth:350)
                //            }
            }
        }
    }
}

#Preview {
    ContentView()
}
