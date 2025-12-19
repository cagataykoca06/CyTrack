//
//  RideStore.swift
//  CyTrack
//
//  Created by Cagatay Koca on 18.12.2025.
//
import Foundation

protocol RideStore {
    func loadAll() async throws -> [Ride]
    func save(_ ride: Ride) async throws
}

