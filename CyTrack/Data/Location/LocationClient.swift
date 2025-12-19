//
//  LocationClient.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import CoreLocation

protocol LocationClient: AnyObject {
    var authorizationStatus: CLAuthorizationStatus { get }
    func requestWhenInUse()
    func requestAlwaysIfNeeded()
    
    func startUpdates()
    func stopUpdates()
    
    var onLocation: ((CLLocation) -> Void)? { get set }
    var onError: ((Error) -> Void)? { get set }
    var onAuthorizationChange: (() -> Void)? { get set }
}
