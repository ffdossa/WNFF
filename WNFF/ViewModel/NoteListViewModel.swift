//
//  NoteListViewModel.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import Foundation
import Combine
import SwiftUI

final class NoteListViewModel: ObservableObject {
    @Published var notes: [Note] = []
    private let storageService = StorageService()

    init() {
        loadNotes()
    }

    func loadNotes() {
        notes = storageService.loadNotes().sorted { $0.timestamp > $1.timestamp }
    }

    func deleteNote(offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        storageService.saveNotes(notes)
    }

    func addNewNote(_ note: Note) {
        notes.insert(note, at: 0)
        storageService.saveNotes(notes)
    }
}
