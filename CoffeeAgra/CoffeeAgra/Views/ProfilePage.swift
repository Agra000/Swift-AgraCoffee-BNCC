//
//  ProfilePage.swift
//  CoffeeAgra
//
//  Created by prk on 9/6/25.
//

import SwiftUI

struct ProfilePage: View {
    var body: some View {
        ScrollView {
            Text("User Profile")
                .bold()
                .font(.largeTitle)
                .padding()
            
            Image(systemName: "person.crop.circle")
                .resizable()
                .padding(20)
                .scaledToFit()
                .frame(height: 120)
                .frame(maxWidth: .infinity)
                .cornerRadius(16)
            
            HStack{
                Text("Agra")
                    .font(.title3)
                    .bold()
                    
                RenameButton()
            }
            
            Text("Logout")
                .foregroundColor(.red)
                .padding()
            

        }
    }
}

#Preview {
    ProfilePage()
}
