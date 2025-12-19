//
//  MapRouteView.swift
//  CyTrack
//
//  Created by Cagatay Koca on 19.12.2025.
//
import SwiftUI
import MapKit
import CoreLocation

struct MapRouteView: UIViewRepresentable {
    let coordinates: [CLLocationCoordinate2D]
    let initialRegion: MKCoordinateRegion?
    
    init(coordinates: [CLLocationCoordinate2D], initialRegion: MKCoordinateRegion? = nil) {
        self.coordinates = coordinates
        self.initialRegion = initialRegion
    }
    
    func makeUIView(context: Context) -> MKMapView {
        let map = MKMapView()
        map.delegate = context.coordinator
        map.showsUserLocation = true
        map.userTrackingMode = .none // Don't follow user, use region instead
        
        // Set initial region if provided
        if let region = initialRegion {
            map.setRegion(region, animated: false)
        } else {
            // Default region (San Francisco area) if no region provided
            let defaultRegion = MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
                latitudinalMeters: 10_000,
                longitudinalMeters: 10_000
            )
            map.setRegion(defaultRegion, animated: false)
        }
        
        return map
    }
    
    func updateUIView(_ map: MKMapView, context: Context) {
        map.removeOverlays(map.overlays)
        
        // Update region if coordinates exist and we have samples
        if coordinates.count >= 2 {
            let polyline = MKPolyline(coordinates: coordinates, count: coordinates.count)
            map.addOverlay(polyline)
            
            // If we have route data, fit it in view
            let rect = polyline.boundingMapRect
            map.setVisibleMapRect(rect, edgePadding: UIEdgeInsets(top: 40, left: 30, bottom: 40, right: 30), animated: true)
        } else if coordinates.isEmpty, let region = initialRegion {
            // If no coordinates yet, maintain the initial region (user location based)
            map.setRegion(region, animated: false)
        } else if let firstCoordinate = coordinates.first {
            // If we have at least one coordinate, center on it with 10km radius
            let region = MKCoordinateRegion(
                center: firstCoordinate,
                latitudinalMeters: 10_000,
                longitudinalMeters: 10_000
            )
            map.setRegion(region, animated: false)
        }
    }
    
    func makeCoordinator() -> Coordinator { Coordinator() }
    
    final class Coordinator: NSObject, MKMapViewDelegate {
        func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
            let r = MKPolylineRenderer(overlay: overlay)
            r.lineWidth = 4
            return r
        }
    }
}

#Preview {
    MapRouteView(coordinates: [
        CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        CLLocationCoordinate2D(latitude: 37.7849, longitude: -122.4094),
        CLLocationCoordinate2D(latitude: 37.7949, longitude: -122.3994)
    ])
    .frame(height: 300)
}

