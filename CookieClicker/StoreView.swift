//
//  StoreView.swift
//  CookieClicker
//
//  Created by Kief on 27/01/2026.
//

import SwiftUI
import Combine

struct StoreView: View {
    @Binding var timesClicked: Int
    @Binding var timerInterval: Double
    @Binding var timer: Timer.TimerPublisher
    @Binding var hasStarted: Bool

    var body: some View {
        VStack {
            Text("Store")
                .bold()
            Spacer()
            Text("Buy goodies from the store with your cookies.")
            Text("Amount of cookies: \(timesClicked)")
            Spacer()
            Button("Buy a grandma (15 cookies)",
                action: {
                if timesClicked >= 15 {
                    timesClicked -= 15
                    timerInterval = max(0.1, timerInterval - 0.1)
                    timer = Timer.publish(every: timerInterval, on: .main, in: .common)
                    hasStarted = true
                }
            })
            Button("Buy a robot (100 cookies)",
                action: {
                if timesClicked >= 100 {
                    timesClicked -= 100
                    timerInterval = max(0.1, timerInterval - 0.2)
                    timer = Timer.publish(every: timerInterval, on: .main, in: .common)
                    hasStarted = true
                }
            })
            Button("Buy a farm (200 cookies)",
                action: {
                if timesClicked >= 200 {
                    timesClicked -= 200
                    timerInterval = max(0.1, timerInterval - 0.4)
                    timer = Timer.publish(every: timerInterval, on: .main, in: .common)
                    hasStarted = true
                }
            })
            Button("Buy a mine (1000 cookies)",
                action: {
                if timesClicked >= 1000 {
                    timesClicked -= 1000
                    timerInterval = max(0.1, timerInterval - 0.8)
                    timer = Timer.publish(every: timerInterval, on: .main, in: .common)
                    hasStarted = true
                }
            })
            Spacer()
        }
    }
}

#Preview {
    PreviewContainer()
}
private struct PreviewContainer: View {
    @State private var timesClicked = 0
    @State private var timerInterval: Double = 1.0
    @State private var timer = Timer.publish(every: 1.0, on: .main, in: .common)
    @State private var hasStarted = false

    var body: some View {
        StoreView(timesClicked: $timesClicked, timerInterval: $timerInterval, timer: $timer, hasStarted: $hasStarted)
            .onReceive(timer.autoconnect()) { _ in
                if hasStarted {
                    timesClicked += 1
                }
            }
    }
}

