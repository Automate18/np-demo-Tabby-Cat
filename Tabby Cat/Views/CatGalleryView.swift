
//  CatGalleryView.swift
//  Tabby Cat
//
//  Created by CET on 31/7/26.
//

import SwiftUI

struct CatGalleryView: View {
    var body: some View {
        
        NavigationStack {
            List {
                NavigationLink {
                    Image(.pommycat11)
                }  label:  {
                    Text("Cat picture 1")
                }
                NavigationLink {
                    Image(.pommycat12)
                }  label: {
                    Text("Cat picture 2")
                }
                NavigationLink {
                    Image(.pommycat13)
                } label: {
                    Text("Cat picture 3")
                }
            }
            .navigationTitle("Cat Gallery")
        }
    }
    }

#Preview {
    CatGalleryView()
}
