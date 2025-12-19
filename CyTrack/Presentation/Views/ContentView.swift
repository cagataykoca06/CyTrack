//
//  ContentView.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var navigateToRide = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "bicycle.circle.fill")
                    .symbolEffect(.wiggle.counterClockwise.byLayer, options: .repeat(.periodic(delay: 2.0)))
                    .font(.system(size: 80))
                    .foregroundStyle(.purple)
                Text("CyTrack")
                    .fontDesign(.monospaced)
                Color.clear.frame(height: 25)
                Button("Start Riding") {
                    navigateToRide = true
                }
                .fontDesign(.monospaced)
                .fontWeight(.bold)
                .foregroundColor(.yellow)
                .padding()
                .frame(maxWidth: 192.65)
                .background(Color.purple)
                .cornerRadius(13.14)
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .appBackground()
            .navigationDestination(isPresented: $navigateToRide) {
                RideView()
            }
        }
    }
}

#Preview {
    ContentView()
}
