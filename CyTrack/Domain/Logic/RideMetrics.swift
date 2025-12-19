//
//  RideMetrics.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import Foundation
import CoreLocation

enum RideMetrics {
    static func distanceMeters(samples: [LocationSample]) -> Double {
        guard samples.count >= 2 else { return 0 }
        var total: Double = 0
        for i in 1..<samples.count {
            let a = CLLocation(latitude: samples[i-1].latitude, longitude: samples[i-1].longitude)
            let b = CLLocation(latitude: samples[i].latitude, longitude: samples[i].longitude)
            total += b.distance(from: a)
        }
        return total
    }
    
    static func durationSeconds(start: Date, end: Date?) -> TimeInterval {
        (end ?? Date()).timeIntervalSince(start)
    }
    
    static func avgSpeedMps(distance: Double, duration: TimeInterval) -> Double {
        guard duration > 0 else { return 0 }
        return distance / duration
    }
}
