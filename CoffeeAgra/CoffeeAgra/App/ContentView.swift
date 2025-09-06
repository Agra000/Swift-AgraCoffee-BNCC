//
//  ContentView.swift
//  CoffeeAgra
//
//  Created by prk on 9/6/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
       
        TabView(selection: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Selection@*/.constant(1)/*@END_MENU_TOKEN@*/) {
            HomePage().tabItem { Label("Home", systemImage: "house.circle.fill") }.tag(1)
            
            MenuPage().tabItem { Label("Menu", systemImage: "book.circle.fill") }.tag(2)
            
            ProfilePage().tabItem { Label("Profile", systemImage: "person.crop.circle.fill") }.tag(3)
        }
        
    }
}

#Preview {
    ContentView()
}
