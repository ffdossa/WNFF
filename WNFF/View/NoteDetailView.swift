//
//  NoteDetailView.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import SwiftUI

struct NoteDetailView: View {
    let note: Note

    var formattedFullDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .medium
        return formatter.string(from: note.timestamp)
    }

    func weatherIconURL(iconCode: String) -> URL? {
        return URL(string: "https://openweathermap.org/img/wn/\(iconCode)@2x.png")
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text(note.text)
                .font(.largeTitle)
                .bold()
                .padding(.bottom, 5)

            Text("🗓️ \(formattedFullDate)")
                .font(.headline)

            Divider()

            HStack(alignment: .top, spacing: 20) {
               let url = weatherIconURL(iconCode: note.weatherIcon)

                VStack(alignment: .leading) {
                    Text("📍 Location: \(note.locationName)")
                        .font(.title3)

                    Text("🌡️ Temperature: \(Int(note.temperature.rounded()))°C")
                        .font(.title3)

                    Text("📝 State: \(note.weatherDescription.capitalized)")
                        .font(.title3)
                }
            }
            .padding(.vertical)

            Spacer()
        }
        .padding()
        .navigationTitle("Note details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
