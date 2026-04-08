import Foundation
import SwiftUI
import CoreLocation

struct Landmark: Hashable, Codable, Identifiable {
    var id: Int
    var name: String
    var description: String
    var state: String
    var payment: [Payment]
    var isFavorite: Bool
    fileprivate var imageName: String
    fileprivate var coordinates: Coordinates

    var locationCoordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(
            latitude: coordinates.latitude,
            longitude: coordinates.longitude)
    }

    enum State: String, CaseIterable, Codable, Hashable {
        case rotto = "Rotto"
        case buono = "Buono"
        case ottimo = "Ottimo"
        case nuovo = "Nuovo"
    }

    enum Payment: String, Codable, CaseIterable, Hashable {
        case contanti = "Contanti"
        case paypal = "Paypal"
        case bancomat = "Bancomat"
    }
}

extension Landmark {
    var image: Image {
        ImageStore.shared.image(name: imageName)
    }
}

struct Coordinates: Hashable, Codable {
    var latitude: Double
    var longitude: Double
}