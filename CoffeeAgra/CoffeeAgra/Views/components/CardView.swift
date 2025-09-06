//
//  SwiftCardExample.swift
//  IntroSwift
//
//  Created by Juli Yanti on 05/09/25.
//

import SwiftUI

struct CardView: View {
    var title: String
    var subtitle: String
    var imageName: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
//            Image(systemName: imageName)
            Image(imageName)
                .resizable()
                .padding(20)
                .scaledToFit()
                .frame(height: 120)
                .frame(maxWidth: .infinity)
                .background(Color.brown.opacity(0.2))
                .cornerRadius(16)
            
            HStack{
                Text(title)
                    .font(.title2)
                    .fontWeight(.bold)
                    
                Spacer()
                Text("$5")
            }
            
            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Text("Order Now")
                .foregroundColor(.green)
                .bold()

            Spacer(minLength: 0)
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    CardView(
        title: "SwiftUI Card",
        subtitle: "Reusable UI component",
        imageName: "BlackCoffee"
    )
    .padding()
}
        


