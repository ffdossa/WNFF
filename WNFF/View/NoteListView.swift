//
//  NoteListView.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import SwiftUI

struct NoteListView: View {
    @StateObject private var viewModel = NoteListViewModel()
    @State private var showingAddNote = false

    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.notes) { note in
                    NavigationLink(destination: NoteDetailView(note: note)) {
                        NoteRow(note: note)
                    }
                }
                .onDelete(perform: viewModel.deleteNote)
            }
            .navigationTitle("WeatherNotes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddNote = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    EditButton()
                }
            }
            .sheet(isPresented: $showingAddNote) {
                AddNoteView(onNoteSaved: viewModel.addNewNote)
            }
            .onAppear {
                viewModel.loadNotes()
            }
        }
    }
}

struct NoteRow: View {
    let note: Note

    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: note.timestamp)
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(note.text)
                    .font(.headline)
                    .lineLimit(1)
                Text(formattedDate)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            Spacer()

            Image(systemName: "cloud.fill")
                .foregroundColor(.blue)

            Text("\(Int(note.temperature.rounded()))°C")
                .font(.title3)
                .bold()
        }
    }
}
