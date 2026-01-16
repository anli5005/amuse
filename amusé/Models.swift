//
//  Item.swift
//  amusé
//
//  Created by Anthony Li on 12/16/25.
//

import Foundation
import CoreLocation
import SwiftData
import SwiftUI

enum MaimaiSource {
    case interational(region: Int)
}

@Model
final class MaimaiLocation {
    var title: String
    var address: String
    var latitude: CLLocationDegrees
    var longitude: CLLocationDegrees
    
    init(title: String, address: String, latitude: CLLocationDegrees, longitude: CLLocationDegrees) {
        self.title = title
        self.address = address
        self.latitude = latitude
        self.longitude = longitude
    }
    
    var tint: Color {
        if title.starts(with: /ROUND1/.ignoresCase()) {
            return .red
        }
        
        if title.starts(with: /DAVE & BUSTER'S/.ignoresCase()) {
            return .orange
        }
        
        if title.starts(with: /H MART/.ignoresCase()) {
            return .blue
        }
        
        if title.starts(with: /TOM'S WORLD/.ignoresCase()) {
            return .brown
        }
        
        if title.contains(/ALIBABA/.ignoresCase()) {
            return .orange
        }
        
        if title.starts(with: /TIMEZONE/.ignoresCase()) {
            return .yellow
        }
        
        if title.starts(with: /COW PLAY COW MOO/.ignoresCase()) {
            return .pink
        }
        
        if title.starts(with: /QUANTUM/.ignoresCase()) {
            return .blue
        }
        
        if title.starts(with: /DREAM GAMES/.ignoresCase()) {
            return .red
        }
        
        if title.contains(/MOLLY ?FANTASY|AEON|PALO/.ignoresCase()) {
            return .green
        }
        
        if title.starts(with: /Q[- ]POWER STATION/.ignoresCase()) {
            return .indigo
        }
        
        if title.starts(with: /FUN SCAPE/.ignoresCase()) {
            return .cyan
        }
        
        if title.contains(/PACO/.ignoresCase()) {
            return .yellow
        }
        
        if title.contains(/GIGO/.ignoresCase()) {
            return .blue
        }
        
        if title.contains(/COBAY/.ignoresCase()) {
            return .red
        }
        
        if title.starts(with: /HALA/.ignoresCase()) {
            return .teal
        }
        
        if title.starts(with: /TIGER'S WORLD/.ignoresCase()) {
            return .cyan
        }
        
        return .purple
    }
    
    var systemImage: String {
        if title.starts(with: /ROUND1/.ignoresCase()) {
            return "1.circle"
        }
        
        if title.starts(with: /DAVE & BUSTER'S/.ignoresCase()) {
            return "basketball"
        }
        
        if title.starts(with: /H MART/.ignoresCase()) {
            return "h.square.fill"
        }
        
        if title.starts(with: /TOM'S WORLD/.ignoresCase()) {
            return "teddybear"
        }
        
        if title.contains(/ALIBABA/.ignoresCase()) {
            return "a"
        }
        
        if title.starts(with: /TIMEZONE/.ignoresCase()) {
            return "deskclock"
        }
        
        if title.starts(with: /COW PLAY COW MOO/.ignoresCase()) {
            return "wand.and.sparkles"
        }
        
        if title.starts(with: /QUANTUM/.ignoresCase()) {
            return "teddybear"
        }
        
        if title.starts(with: /DREAM GAMES/.ignoresCase()) {
            return "d.square"
        }
        
        if title.contains(/MOLLY ?FANTASY|AEON|PALO/.ignoresCase()) {
            return "tree.fill"
        }
        
        if title.starts(with: /Q[- ]POWER STATION/.ignoresCase()) {
            return "q.circle"
        }
        
        if title.starts(with: /FUN SCAPE/.ignoresCase()) {
            return "f.square"
        }
        
        if title.contains(/PACO/.ignoresCase()) {
            return "hare"
        }
        
        if title.contains(/GIGO/.ignoresCase()) {
            return "g.circle"
        }
        
        if title.contains(/COBAY/.ignoresCase()) {
            return "c.circle"
        }
        
        if title.starts(with: /HALA/.ignoresCase()) {
            return "ring"
        }
        
        if title.starts(with: /TIGER'S WORLD/.ignoresCase()) {
            return "cat"
        }
        
        return "mappin"
    }
}
