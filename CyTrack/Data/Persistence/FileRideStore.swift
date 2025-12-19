//
//  FileRideStore.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import Foundation

final class FileRideStore: RideStore {
    private let url: URL
    
    init(filename: String = "rides.json") {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        self.url = dir.appendingPathComponent(filename)
    }
    
    func loadAll() async throws -> [Ride] {
        guard FileManager.default.fileExists(atPath: url.path) else { return [] }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([Ride].self, from: data)
    }
    
    func save(_ ride: Ride) async throws {
        var rides = try await loadAll()
        rides.removeAll { $0.id == ride.id }
        rides.insert(ride, at: 0)
        let data = try JSONEncoder().encode(rides)
        try data.write(to: url, options: .atomic)
    }
}
