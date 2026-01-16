//
//  LocationAPI.swift
//  amusé
//
//  Created by Anthony Li on 12/16/25.
//

import Foundation
import CoreLocation
import SwiftSoup

enum LocationAPI {
    static func getMaimaiLocations(from source: MaimaiSource) async throws -> [MaimaiLocation] {
        switch source {
        case .interational(let region):
            var components = URLComponents(string: "https://location.am-all.net/alm/location")!
            components.queryItems = [
                URLQueryItem(name: "gm", value: "98"),
                URLQueryItem(name: "lang", value: "en"),
                URLQueryItem(name: "ct", value: String(region))
            ]
            
            let (data, _) = try await URLSession.shared.data(from: components.url!)
            let html = try SwiftSoup.parse(String(data: data, encoding: .utf8)!)
            
            return try html.select(".store_list > li").compactMap { store -> MaimaiLocation? in
                guard let name = try store.select(".store_name").first(), let address = try store.select(".store_address").first(), let mapButton = try store.select(".store_map button").first() else {
                    return nil
                }
                
                guard let onclick = try? mapButton.attr("onclick"), let match = try /@(-?[\d\.]+),(-?[\d\.]+)/.firstMatch(in: onclick), let lat =  CLLocationDegrees(match.1), let lon = CLLocationDegrees(match.2) else {
                    return nil
                }
                
                return try MaimaiLocation(title: name.text(), address: address.text(), latitude: lat, longitude: lon)
            }
        }
    }
}
