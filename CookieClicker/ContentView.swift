//
//  ContentView.swift
//  CookieClicker
//
//  Created by Kief on 27/01/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Hallo")
            Button(
                action: {
                    print("Click cookie")
                },
                label: {
                Image("cookie")
                    .resizable(resizingMode: .stretch)
                    .aspectRatio(contentMode: .fit)
                }
            )

            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
