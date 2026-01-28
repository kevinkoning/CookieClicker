//
//  ContentView.swift
//  CookieClicker
//
//  Created by Kief on 27/01/2026.
//

import SwiftUI
import Combine

struct ContentView: View {
    @State var timesClicked = 0
    @State var isShowingSheet = false
    @State var timerInterval: Double = 1.0
    @State var hasStarted = false
    @State var timer = Timer.publish(every: 1.0, on: .main, in: .common)
    
    var body: some View {
        NavigationView {
            VStack {
                Button(
                    action: {
                        timesClicked += 1
                    },
                    label: {
                    Image("cookie")
                        .resizable(resizingMode: .stretch)
                        .aspectRatio(contentMode: .fit)
                    }
                )

                Text("Clicked cookie " + String(timesClicked) + " times")
                Spacer()
                HStack {
                    NavigationLink(destination: CreditsView()) { Text("Credits") }
                    Spacer()
                    Button("Store",
                        action: {
                            isShowingSheet = true
                    })
                }
                Spacer()
                
            }
            .padding(.all)
            .navigationBarTitle("Cookie clicker")
            .sheet(
                isPresented: $isShowingSheet,
                content: {
                    StoreView(timesClicked: $timesClicked, timerInterval: $timerInterval, timer: $timer, hasStarted: $hasStarted)
                }
            )
            .onReceive(timer.autoconnect()) { _ in
                if hasStarted {
                    timesClicked += 1
                }
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())

    }
}

#Preview {
    ContentView()
}
