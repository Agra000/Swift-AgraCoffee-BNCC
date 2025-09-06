//
//  HomePage.swift
//  CoffeeAgra
//
//  Created by prk on 9/6/25.
//

import SwiftUI

struct HomePage: View {
    let cards = [
            ("Buy One Get One", "Khusus mahasiswa", "WhiteCoffee"),
            ("Morning Discount", "Diskon 20% pada jam 5-6", "BlackCoffee"),
            ("Newborn", "Promo Melimpah untuk user baru", "WhiteCoffee"),
            ("Add Friend", "Bawa teman dan dapatkan voucher latte", "BlackCoffee"),
            ("Promo Terakhir", "Apa Ya.....", "WhiteCoffee")
        ]
        
    @State private var selectedIndex = 0
    
    var body: some View {
        VStack {
            
//            Text("Home")
//                .bold()
//                .font(.largeTitle)
//                .padding()
            
            TabView(selection: $selectedIndex) {
                ForEach(0..<cards.count, id: \.self) { index in
                    PromoView(
                        title: cards[index].0,
                        subtitle: cards[index].1,
                        imageName: cards[index].2
                    )
                    .padding(.horizontal, 20)
                    .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
            .frame(height: 300)
//            .onReceive(timer) { _ in
//                withAnimation {
//                    selectedIndex = (selectedIndex + 1) % cards.count
//                }
//            }
            
            // Optional: Custom page indicator
            Text("Card \(selectedIndex + 1) of \(cards.count)")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.top, 10)
            
            HStack(spacing: 8) {
                ForEach(0..<cards.count, id: \.self) { index in
                    Circle()
                        .fill(selectedIndex == index ? Color.blue : Color.gray.opacity(0.5))
                        .frame(width: 10, height: 10)
                }
            }.padding(.top, 10)
        }
    }
}

#Preview {
    HomePage()
}
