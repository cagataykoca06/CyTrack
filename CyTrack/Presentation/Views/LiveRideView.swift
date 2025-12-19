//
//  LiveRideView.swift
//  CyTrack
//
//  Created by Cagatay Koca on 19.12.2025.
//
import SwiftUI
import MapKit

struct LiveRideView: View {
    @StateObject var vm: LiveRideViewModel
    @State private var initialRegion: MKCoordinateRegion?
    
    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 12) {
                Text("Distance: \(vm.distance/1000, specifier: "%.2f") km")
                    .monospacedText(size: 18, weight: .semibold)
                
                Text("Avg Speed: \(vm.avgSpeedKmh, specifier: "%.1f") km/h")
                    .monospacedText(size: 18, weight: .semibold)
            }
            .padding(.top)
            
            MapRouteView(
                coordinates: vm.ride.samples.map { $0.coordinate },
                initialRegion: initialRegion
            )
            .frame(height: 300)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            HStack(spacing: 24) {
                Button("Start") {
                    vm.start()
                }
                .monospacedText(size: 18, weight: .semibold)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(vm.state == .recording ? Color.gray : Color.purple)
                .cornerRadius(12)
                .disabled(vm.state == .recording)
                
                Button("Stop") {
                    Task { await vm.stop() }
                }
                .monospacedText(size: 18, weight: .semibold)
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(vm.state != .recording ? Color.gray : Color.red)
                .cornerRadius(12)
                .disabled(vm.state != .recording)
            }
            .padding(.horizontal)
            
            if let msg = vm.errorMessage {
                Text(msg)
                    .monospacedText(size: 14)
                    .foregroundColor(.red)
                    .padding()
            }
            
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .appBackground()
        .navigationTitle("Live")
        .onAppear {
            // Set default region initially
            if initialRegion == nil {
                initialRegion = MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
                    latitudinalMeters: 10_000,
                    longitudinalMeters: 10_000
                )
            }
        }
        .onChange(of: vm.ride.samples.count) { count in
            // When we get the first location sample, center map on it
            if count == 1, let firstSample = vm.ride.samples.first, initialRegion?.center.latitude != firstSample.coordinate.latitude {
                initialRegion = MKCoordinateRegion(
                    center: firstSample.coordinate,
                    latitudinalMeters: 10_000,
                    longitudinalMeters: 10_000
                )
            }
        }
    }
}

#Preview {
    NavigationStack {
        LiveRideView(
            vm: LiveRideViewModel(
                location: CoreLocationClient(),
                store: FileRideStore()
            )
        )
    }
}

