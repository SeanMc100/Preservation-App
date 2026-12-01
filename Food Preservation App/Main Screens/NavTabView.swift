//
//  NavTabView.swift
//  Food Preservation App
//
//  Created by Asha  on 11/30/26.
//

import SwiftUI

struct NavTabView: View {
    var body: some View {
              TabView {
                  
                  ContentView()
                    .tabItem {
                        Image(systemName: "house")
                        Text("Home")
                    }

                  Learn2Preserve()
            
                  .tabItem {
                      Image(systemName: "leaf")
                      Text("Learn")
                  }

                  NavigationStack {
                      Text("Check the Fridge")
                  }
                  .tabItem {
                      Image(systemName: "archivebox")
                      Text("User Log")
                  }
              }
              .tint(
                  Color(
                      red: 255.0 / 255.0,
                      green: 138.0 / 255.0,
                      blue: 31.0 / 255.0
                  )
              )
          }
      }
    

#Preview {
    NavTabView().environment(UserLog())
}
