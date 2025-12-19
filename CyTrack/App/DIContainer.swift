//
//  DIContainer.swift
//  CyTrack
//
//  Created by Cagatay Koca on 19.12.2025.
//
import Foundation

final class DIContainer {
    let locationClient: LocationClient
    let rideStore: RideStore
    
    init() {
        self.locationClient = CoreLocationClient()
        self.rideStore = FileRideStore()
    }
}
