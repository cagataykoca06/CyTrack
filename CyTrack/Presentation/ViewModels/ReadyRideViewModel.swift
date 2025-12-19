//
//  ReadyRideViewModel.swift
//  CyTrack
//
//  Created by Cagatay Koca on 19.12.2025.
//
import Foundation
import CoreLocation
import Combine

@MainActor
final class ReadyRideViewModel: ObservableObject {
    @Published var statusText: String = "Checking permissions..."
    
    private let location: any LocationClient
    
    private var hasRequestedPermission = false
    
    init(location: any LocationClient) {
        self.location = location
        refreshStatus()
        
        // Set up authorization change callback
        location.onAuthorizationChange = { [weak self] in
            Task { @MainActor in
                self?.refreshStatus()
            }
        }
    }
    
    func requestPermissionIfNeeded() {
        guard !hasRequestedPermission else { return }
        
        if location.authorizationStatus == .notDetermined {
            hasRequestedPermission = true
            location.requestWhenInUse()
        }
    }
    
    func refreshStatus() {
        switch location.authorizationStatus {
        case .notDetermined:
            statusText = "Location permission not requested yet."
        case .restricted, .denied:
            statusText = "Location permission denied. Please enable it in Settings."
        case .authorizedAlways:
            statusText = "Ready to track."
        case .authorizedWhenInUse:
            statusText = "Ready to track (When in use)."
        @unknown default :
            statusText = "Unknown permission state."
        }
    }
    
    func requestWhenInUse() {
        location.requestWhenInUse()
        // Refresh status after a brief delay to allow authorization dialog to appear
        Task { @MainActor in
            try? await Task.sleep(nanoseconds: 100_000_000) // 0.1 second
            refreshStatus()
        }
    }
}

