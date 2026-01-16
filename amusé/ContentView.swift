//
//  ContentView.swift
//  amusé
//
//  Created by Anthony Li on 12/16/25.
//

import SwiftUI
import SwiftData
import MapKit

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var locations: [MaimaiLocation]
    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $cameraPosition) {
            ForEach(locations) { location in
                Marker(location.title, systemImage: location.systemImage, coordinate: CLLocationCoordinate2D(latitude: location.latitude, longitude: location.longitude))
                    .tint(location.tint)
            }
        }
        .mapStyle(.standard(elevation: .realistic))
    }
}

#Preview {
    ContentView()
        .modelContainer(for: MaimaiLocation.self, inMemory: true)
}
