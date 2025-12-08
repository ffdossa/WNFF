//
//  AddNoteViewModel.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import Foundation
import Combine
import CoreLocation

final class AddNoteViewModel: ObservableObject {
    @Published var noteText: String = ""
    @Published var isSaving: Bool = false
    @Published var errorMessage: String?

    private let weatherService = WeatherService()

    var onNoteSaved: ((Note) -> Void)?

    func saveNote() async {
        guard !noteText.isEmpty else {
            errorMessage = "Please enter the text of the note."
            return
        }
        isSaving = true
        errorMessage = nil

        do {
            let weatherData = try await weatherService.fetchWeather(city: "Kyiv")

            let newNote = Note(
                id: UUID(),
                text: noteText,
                timestamp: Date(),
                temperature: weatherData.main.temp,
                weatherDescription: weatherData.weather.first?.description ?? "Unknown",
                weatherIcon: weatherData.weather.first?.icon ?? "01d",
                locationName: weatherData.name
            )

            onNoteSaved?(newNote)

            noteText = ""

        } catch {
            errorMessage = "Error retrieving weather: \(error.localizedDescription)"
        }

        isSaving = false
    }

    func weatherIconURL(iconCode: String) -> URL? {
        return URL(string: "https://openweathermap.org/img/wn/\(iconCode)@2x.png")
    }
}
