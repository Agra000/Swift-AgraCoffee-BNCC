//
//  MenuPage.swift
//  CoffeeAgra
//
//  Created by prk on 9/6/25.
//

import SwiftUI

struct MenuPage: View {
    var body: some View {
        
        ScrollView {
            Text("Our Menu")
                .bold()
                .font(.largeTitle)
                .padding()
            
            HStack{
                Spacer()
                TextField("Search your menu", text: /*@START_MENU_TOKEN@*//*@PLACEHOLDER=Value@*/.constant("")/*@END_MENU_TOKEN@*/)
                    .padding()
                    .contentMargins(.horizontal, 100, for: .scrollContent)
                    .border(.black, width: 2)
                    .bold()
                    .cornerRadius(0)
                Spacer()
            }

            VStack(spacing: 20) {

                CardView(
                    title: "Kopi Hitam",
                    subtitle: "Rasa Pahit",
                    imageName: "BlackCoffee"
                )
                
                CardView(
                    title: "White Coffee",
                    subtitle: "Lumayan Manis",
                    imageName: "WhiteCoffee"
                )
                
                CardView(
                    title: "Latte",
                    subtitle: "Mayan lah",
                    imageName: "WhiteCoffee"
                )
            }
            .padding()
        }
        
    }
}

#Preview {
    MenuPage()
}
