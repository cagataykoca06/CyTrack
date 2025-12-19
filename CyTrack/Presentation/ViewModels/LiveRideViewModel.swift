//
//  LiveRideViewModel.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import Foundation
import Combine
import CoreLocation

@MainActor
final class LiveRideViewModel: ObservableObject {
    enum State { case idle, recording, finished }
    
    @Published private(set) var state: State = .idle
    @Published private(set) var ride = Ride()
    @Published private(set) var errorMessage: String?
    
    private var location: any LocationClient
    private let store: RideStore
    
    init(location: any LocationClient, store: RideStore) {
        self.location = location
        self.store = store
        
        self.location.onLocation = { [weak self] loc in
            guard let self else { return }
            self.ride.samples.append(LocationSample(from: loc))
        }
        self.location.onError = { [weak self] err in
            self?.errorMessage = err.localizedDescription
        }
    }
    
    func requestPermissions() {
        if location.authorizationStatus == .notDetermined {
            location.requestWhenInUse()
        }
    }
    
    func start() {
        errorMessage = nil
        ride = Ride()
        state = .recording
        location.startUpdates()
    }
    
    func stop() async {
        location.stopUpdates()
        ride.endedAt = Date()
        state = .finished
        do { try await store.save(ride) }
        catch { errorMessage = error.localizedDescription }
    }
    
    var distance: Double { RideMetrics.distanceMeters(samples: ride.samples) }
    var duration : TimeInterval { RideMetrics.durationSeconds(start: ride.startedAt, end: ride.endedAt) }
    var avgSpeedKmh : Double { RideMetrics.avgSpeedMps(distance: distance, duration: duration) * 3.6 }
    
}

