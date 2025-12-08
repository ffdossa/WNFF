//
//  StorageService.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import Foundation
import SwiftUI

final class StorageService {
    private let notesKey = "weatherNotes"

    func saveNotes(_ notes: [Note]) {
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: notesKey)
        }
    }

    func loadNotes() -> [Note] {
        if let savedData = UserDefaults.standard.data(forKey: notesKey),
           let decodedNotes = try? JSONDecoder().decode([Note].self, from: savedData) {
            return decodedNotes
        }
        return []
    }

    func deleteNote(at indexSet: IndexSet, in notes: inout [Note]) {
        notes.remove(atOffsets: indexSet)
        saveNotes(notes)
    }
}
