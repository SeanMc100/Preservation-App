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
                      Image(systemName: "graduationcap.fill")
                      Text("Learn")
                  }

                  FullLog()
                  
                  .tabItem {
                      Image(systemName: "pencil.and.list.clipboard")
                      Text("Food Log")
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
