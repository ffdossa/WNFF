//
//  WeatherService.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case networkFailed(Error)
    case invalidResponse
    case decodingFailed(Error)
}

final class WeatherService {
    private let apiKey = "c8495e05da1e33c44c1a637b64bc4e45"
    private let baseURL = "https://api.openweathermap.org/data/2.5/weather"

    func fetchWeather(city: String = "Kyiv") async throws -> WeatherResponse {
        guard var components = URLComponents(string: baseURL) else {
            throw NetworkError.invalidURL
        }

        components.queryItems = [
            URLQueryItem(name: "q", value: city),
            URLQueryItem(name: "appid", value: apiKey),
            URLQueryItem(name: "units", value: "metric"),
            URLQueryItem(name: "lang", value: "ua")
        ]

        guard let url = components.url else {
            throw NetworkError.invalidURL
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                throw NetworkError.invalidResponse
            }

            let decoder = JSONDecoder()
            let weatherResponse = try decoder.decode(WeatherResponse.self, from: data)
            return weatherResponse

        } catch let error as NetworkError {
            throw error
        } catch {
            throw NetworkError.networkFailed(error)
        }
    }
}
