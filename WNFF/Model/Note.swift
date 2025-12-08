//
//  Note.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import Foundation

struct Note: Identifiable, Codable {
    let id: UUID
    let text: String
    let timestamp: Date
    let temperature: Double
    let weatherDescription: String
    let weatherIcon: String
    let locationName: String
}

struct WeatherResponse: Codable {
    let name: String
    let main: Main
    let weather: [Weather]

    struct Main: Codable {
        let temp: Double
    }

    struct Weather: Codable {
        let description: String
        let icon: String
    }
}
