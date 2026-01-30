//
//  NewTripView.swift
//  Trip Logger
//
//  Created by Jane Madsen on 4/29/25.
//

import SwiftUI
import SwiftData
import MapKit
import PhotosUI

struct NewTripScreen: View {
    
    @State private var tripName: String = ""
    @State private var shortSum: String = ""
    @State private var isShowingPinScreen: Bool = false
    @State private var createdTrip: Trip?
    
    @Environment(\.modelContext) private var modelContext //swift data

    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                
                
           //MARK: - TRIP NAME
                HStack {
                    Image(systemName: "tag")
                        .padding()
                    TextField("Name your trip", text: $tripName)
                }
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray, lineWidth: 1)
                )
               
                
                //MARK: - TRIP SUMMARY
                
                HStack {
                    Image(systemName: "scribble")
                        .padding()
                    TextField("Add a short summary", text: $shortSum)
                }
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray, lineWidth: 1)
                )
              
            }
            .padding()
            .navigationTitle("New Trip")
            .navigationBarTitleDisplayMode(.inline)
            
            Spacer()
            
            // MARK: - BUTTON
                Button("Add your pin") {
     
                    let trip = Trip(name: tripName)// Saving Trip name
                    modelContext.insert(trip)// insert to swift data
                    
                    let journal = JournalEntry(text: shortSum)// saving trip summart
                    journal.trip = trip
                    trip.journalEntries.append(journal)// linking journal to the trip
                    
                    modelContext.insert(journal)
                    
                    createdTrip = trip
                    isShowingPinScreen = true
                    
                    
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.blue.opacity(0.2))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.blue, lineWidth: 1)
                )
                .disabled(tripName.trimmingCharacters(in: .whitespaces).isEmpty)// Disables button if nothing in textfield
                
            
            .sheet(item: $createdTrip) { trip in
                PlacePinScreen(trip: trip)// destination for button
            }
        }
    }
}

#Preview {
    NewTripScreen()
        .modelContainer(ModelContainer.preview)
}

