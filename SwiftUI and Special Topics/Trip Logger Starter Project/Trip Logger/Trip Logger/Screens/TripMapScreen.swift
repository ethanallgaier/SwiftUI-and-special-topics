//
//  TripMapScreen.swift
//  Trip Logger
//
//  Created by Jane Madsen on 4/29/25.
//


import SwiftUI
import SwiftData
import MapKit//map+pins
import PhotosUI


//Tap a pin - details pop up and show trip info
//Shows map for one trip
struct TripMapScreen: View {
    var trip: Trip// The trip we are looking at
    
    @State var position: MapCameraPosition
    @State var selectedEntry: JournalEntry?//This remembers which map pin was tapped
    @State private var isShowingEdit: Bool = false
    @State var newTripName: String = ""
    
    var body: some View {
        VStack {
            ZStack {
                Map(position: $position, selection: $selectedEntry) {
                    ForEach(trip.journalEntries) { journalEntry in
                        // Creates a pin on the map for every journal entry using its stored name and coordinates
                        if let coordinate = journalEntry.location.coordinate {
                            Marker(journalEntry.name, coordinate: coordinate)
                                .tag(journalEntry) // Allows the journal entry to be selected and stored in selectedEntry
                        }
                    }
                }
            }
            
            if selectedEntry != nil {
                //if pin was tapped Show Journal bar with name, date, notes, and photos
                Journal(journalEntry: $selectedEntry)
                
            }
        }
        
        .navigationTitle(trip.name)
        
    }
}

#Preview {
    NavigationStack {
        TripMapScreen(trip: Trip.mock(), position: .automatic)
    }
}
