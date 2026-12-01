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

                  NavigationStack {
                      Learn2Preserve()
                  }
                  .tabItem {
                      Image(systemName: "leaf")
                      Text("Learn")
                  }

                  NavigationStack {
                      Text("User Log")
                  }
                  .tabItem {
                      Image(systemName: "book")
                      Text("User Log")
                  }

                  NavigationStack {
                      Text("Check the Fridge")
                  }
                  .tabItem {
                      Image(systemName: "checkmark.circle")
                      Text("Check the Fridge")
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
    NavTabView()
}
