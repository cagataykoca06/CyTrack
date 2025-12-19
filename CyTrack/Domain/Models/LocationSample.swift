//
//  LocationSample.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import Foundation
import CoreLocation

struct LocationSample: Identifiable, Codable, Equatable {
    let id: UUID
    let timestamp: Date
    let latitude: Double
    let longitude: Double
    let horizontalAccuracy: Double
    let speed: Double?
    
    init(from cl: CLLocation) {
        self.id = UUID()
        self.timestamp = cl.timestamp
        self.latitude = cl.coordinate.latitude
        self.longitude = cl.coordinate.longitude
        self.horizontalAccuracy = cl.horizontalAccuracy
        self.speed = cl.speed >= 0 ? cl.speed : nil
    }
    
    var coordinate: CLLocationCoordinate2D {
        .init(latitude: latitude, longitude: longitude)
    }
}

