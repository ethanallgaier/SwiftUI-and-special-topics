//
//  Journal.swift
//  Trip Logger
//
//  Created by Jane Madsen on 4/29/25.
//

import SwiftUI
import SwiftData
import MapKit
import PhotosUI

struct Journal: View {
    @Binding var journalEntry: JournalEntry?
    
    @State private var isEditing = false
    
    var body: some View {
        VStack(alignment: .leading) {
           
            JournalTopBar(journalEntry: $journalEntry, isEditing: $isEditing)
                .padding()
            
            if let journalEntry {
               
                if isEditing {
                    JournalEditView(journalEntry: journalEntry, isEditing: $isEditing)
                } else {
                    JournalReadView(journalEntry: journalEntry)
                }
            }
        }
    }
}




// display journal entry in read-only mode
struct JournalReadView: View {
    var journalEntry: JournalEntry
    
    var body: some View {
        
        Text(journalEntry.date.formatted(date: .abbreviated, time: .omitted))
            .font(.headline)
            .padding()
        
        Text(journalEntry.text)
            .font(.body)
            .padding()
        
        PhotoScrollView(journalEntry: journalEntry, isEditing: false)
            .padding()
    }
}

// view for editing journal entries
struct JournalEditView: View {
    var journalEntry: JournalEntry
    @Binding var isEditing: Bool
    
    //State variables to hold edited values before saving
    @State private var editedName: String = ""
    @State private var editedText: String = ""
    @State private var editedDate: Date = Date()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            
            VStack(alignment: .leading, spacing: 5) {
                Text("Location Name")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                TextField("Location name", text: $editedName)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(.horizontal)
            
            // Date picker to change the journal entry date
            VStack(alignment: .leading, spacing: 5) {
                Text("Date")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                DatePicker("Date", selection: $editedDate, displayedComponents: [.date])
                    .datePickerStyle(.compact)
            }
            .padding(.horizontal)
            
            // text editor for editing notes
            VStack(alignment: .leading, spacing: 5) {
                Text("Notes")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                TextEditor(text: $editedText)
                    .frame(minHeight: 100)
                    .padding(8)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .padding(.horizontal)
            
        
            PhotoScrollView(journalEntry: journalEntry, isEditing: true)
                .padding()
            
            // Save button to commit changes
            Button {
                saveChanges()
            } label: {
                Text("Save Changes")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding()
        }
        
        .onAppear {
            editedName = journalEntry.name
            editedText = journalEntry.text
            editedDate = journalEntry.date
        }
    }
    
    // Function to save changes back to the journal entry
    private func saveChanges() {
        journalEntry.name = editedName
        journalEntry.text = editedText
        journalEntry.date = editedDate
        isEditing = false // Exit edit mode after saving
    }
}

struct JournalTopBar: View {
    @Binding var journalEntry: JournalEntry?
    
    @Binding var isEditing: Bool
    
    var body: some View {
        HStack {
          
            Button(isEditing ? "Cancel" : "Edit") {
                isEditing.toggle()
            }
            
            Spacer()
            
            Text(journalEntry?.name ?? "Journal")
                .font(.title)
            
            Spacer()
            
            
            Button("Dismiss") {
                journalEntry = nil
                isEditing = false
            }
        }
    }
}










#Preview {
    @Previewable @State var trip = Trip.mock()
    
    TripMapScreen(trip: trip, position: .automatic, selectedEntry: trip.journalEntries.first)
}
