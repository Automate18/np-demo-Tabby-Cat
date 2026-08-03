//
//  ContentView.swift
//  Tabby Cat
//
//  Created by CET on 31/7/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Hello", systemImage: "pawprint")  {
                HelloView()
            }
            Tab("Cat Gallery", systemImage: "photo") {
                Text("This is the cat gallery")
               CatGalleryView()
            }
            
            Tab("Pop-up Cat", systemImage:
                    "inset.filled.bottomhalf.rectangle")  {
                Text("This is the pop-up cat")
             PopUpCatView()
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
