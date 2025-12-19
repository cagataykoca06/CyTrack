//
//  CoreLocationClient.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import CoreLocation

final class CoreLocationClient: NSObject, LocationClient, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    
    var onLocation: ((CLLocation) -> Void)?
    var onError: ((Error) -> Void)?
    var onAuthorizationChange: (() -> Void)?
    
    override init() {
        super.init()
        manager.delegate = self
        manager.activityType = .fitness
        manager.desiredAccuracy = kCLLocationAccuracyBestForNavigation
        manager.distanceFilter = 5
        manager.pausesLocationUpdatesAutomatically = true
    }
    
    var authorizationStatus: CLAuthorizationStatus {
        manager.authorizationStatus
    }
    
    func requestWhenInUse() { manager.requestWhenInUseAuthorization() }
    
    func requestAlwaysIfNeeded() {
        manager.requestAlwaysAuthorization()
    }
    
    func startUpdates() {
        manager.startUpdatingLocation()
    }
    
    func stopUpdates() {
        manager.stopUpdatingLocation()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        for loc in locations {
            //throw out garbage data points
            guard loc.horizontalAccuracy >= 0, loc.horizontalAccuracy <= 25 else { continue }
            onLocation?(loc)
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        onError?(error)
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        onAuthorizationChange?()
    }
}

