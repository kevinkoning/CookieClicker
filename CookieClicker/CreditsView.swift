//
//  CreditsView.swift
//  CookieClicker
//
//  Created by Kief on 27/01/2026.
//

import SwiftUI

struct CreditsView: View {
    var body: some View {
        VStack {
            Text("Credits")
                .bold(true)
                .font(.largeTitle)
                .padding(10)
            Text("Kevin Koning")
            Text("Freek van Rijn")
                
        }
    }
}

#Preview {
    CreditsView()
}
