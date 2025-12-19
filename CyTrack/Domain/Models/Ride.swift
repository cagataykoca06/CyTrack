//
//  Ride.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import Foundation
import CoreLocation

struct Ride: Identifiable, Codable, Equatable {
    let id: UUID
    let startedAt: Date
    var endedAt: Date?
    var samples: [LocationSample]
    
    init(startedAt: Date = Date(), samples: [LocationSample] = []) {
        self.id = UUID()
        self.startedAt = startedAt
        self.endedAt = nil
        self.samples = samples
    }
}
