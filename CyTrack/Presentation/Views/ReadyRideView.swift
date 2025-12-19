//
//  ReadyRideView.swift
//  CyTrack
//
//  Created by Cagatay Koca on 19.12.2025.
//
import SwiftUI

struct ReadyRideView: View {
    @StateObject var vm: ReadyRideViewModel
    let liveVMFactory: () -> LiveRideViewModel
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                Spacer()
                
                Text("CyTrack")
                    .monospacedText(size: 32, weight: .bold)
                
                Text(vm.statusText)
                    .monospacedText(size: 16)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                Spacer()
                
                NavigationLink("Go to Live Tracking") {
                    LiveRideView(vm: liveVMFactory())
                }
                .monospacedText(size: 18, weight: .semibold)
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
            .navigationTitle("Ready")
            .onAppear {
                vm.requestPermissionIfNeeded()
            }
        }
    }
}

#Preview {
    NavigationStack {
        ReadyRideView(
            vm: ReadyRideViewModel(location: CoreLocationClient()),
            liveVMFactory: {
                LiveRideViewModel(
                    location: CoreLocationClient(),
                    store: FileRideStore()
                )
            }
        )
    }
}

