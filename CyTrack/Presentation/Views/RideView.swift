//
//  RideView.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//

import SwiftUI

struct RideView: View {
    @State private var navigateToReadyRide = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()
                
                Image(systemName: "bicycle.circle.fill")
                    .font(.system(size: 120))
                    .foregroundStyle(.purple)
                
                Text("CyTrack")
                    .monospacedText(size: 32, weight: .bold)
                
                Text("Track Your Daily Cycling Activities")
                    .monospacedText(size: 20, weight: .semibold)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Spacer()
                
                Button("Start Tracking") {
                    navigateToReadyRide = true
                }
                .monospacedText(size: 18, weight: .bold)
                .foregroundColor(.purple)
                .padding()
                .frame(maxWidth: 300)
                .background(Color.purple.opacity(0.1))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.purple, lineWidth: 2)
                )
                
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .appBackground()
            .navigationDestination(isPresented: $navigateToReadyRide) {
                ReadyRideView(
                    vm: ReadyRideViewModel(location: DIContainer().locationClient),
                    liveVMFactory: {
                        let di = DIContainer()
                        return LiveRideViewModel(location: di.locationClient, store: di.rideStore)
                    }
                )
            }
        }
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}

#Preview {
    NavigationStack {
        RideView()
    }
}

