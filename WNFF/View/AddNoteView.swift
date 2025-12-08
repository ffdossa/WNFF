//
//  AddNoteView.swift
//  WNFF
//
//  Created by Andrii Marchuk on 08.12.2025.
//

import SwiftUI

struct AddNoteView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel = AddNoteViewModel()
    var onNoteSaved: (Note) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Your note")) {
                    TextField("For example: Write something here", text: $viewModel.noteText)
                }

                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .foregroundColor(.red)
                }
            }
            .navigationTitle("New note")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        Task {
                            await viewModel.saveNote()

                            if viewModel.errorMessage == nil {
                                dismiss()
                            }
                        }
                    } label: {
                        if viewModel.isSaving {
                            ProgressView()
                        } else {
                            Text("Save")
                        }
                    }
                    .disabled(viewModel.noteText.isEmpty || viewModel.isSaving)
                }
            }
            .onAppear {
                viewModel.onNoteSaved = { note in
                    onNoteSaved(note)
                }
            }
        }
    }
}
