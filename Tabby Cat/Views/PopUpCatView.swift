//
//  HelloView.swift
//  Tabby Cat
//
//  Created by CET on 31/7/26.
//

import SwiftUI

struct PopUpCatView: View {
    
    @State var isSheetShown = false
    
    var body: some View {
        VStack {
            Button("Show pop-up cat")  {
                isSheetShown = true}
            .sheet(isPresented: $isSheetShown) {
                Image(.pommycat8)
                    .resizable()
                    .scaledToFill()
                    .presentationDetents([.medium, .large])
                Button("Dismiss") {
                    isSheetShown = false
                }
            }
        }
    }
    }

#Preview {
    PopUpCatView()
}
