//
//  PlacePinScreen.swift
//  Trip Logger
//
//  Created by Jane Madsen on 4/29/25.
//


import SwiftUI
import SwiftData
import MapKit
import PhotosUI

struct PlacePinScreen: View {
    
    @Environment(\.modelContext) private var modelContext//Save to swiftData
    @Environment(\.dismiss) private var dismiss

    
    var trip: Trip?
    @State private var location = CGPoint.zero
    @State private var isShowingSetUp: Bool = false

    //Changing the title depending on how many pins
    private var navigationTitle: String {
        guard let trip = trip else { return "Place Pin" }
        
        switch trip.journalEntries.count {
        case 0:
            return "\(trip.name)Place First Pin"
        default:
            return "Place Pin \(trip.journalEntries.count)"
        }
    }


    
    var body: some View {
        NavigationStack {
            
            VStack {
                
                
                
                MapReader { reader in // Allows conversion of a touch gesture into coordinates
                    Map {
                        if let trip {
                            ForEach(trip.journalEntries) { entry in
                                if let coordinate = entry.location.coordinate {
                                    Marker(entry.name, coordinate: coordinate)//This is the visable pin
                                }
                            }
                        }
                    }
                    .simultaneousGesture(SpatialTapGesture()
                        .onEnded { event in
                            
                            let location = event.location
                            placePin(reader: reader, location: location)
                        }
                    )
                }
                
            }
            .navigationTitle(navigationTitle)
            .toolbar{
                ToolbarItem {
                    Button("Next") {
                        isShowingSetUp.toggle()//Button to setUpPinScreen
                    }
                    
                    .disabled(trip?.journalEntries.isEmpty ?? true)
                }
                ToolbarItem(placement: .bottomBar) {
                    Text("Tap to place a pin anywhere")
                        .fixedSize()
                }
                
                ToolbarItem {
                    Button("Done") {
                        dismiss()
                        
                        
                    }
                }
                
            }
        }
        .sheet(isPresented: $isShowingSetUp) {
            if let trip {
                SetUpPinScreen(trip: trip, isPresented: $isShowingSetUp)
            }
        }
        
    }
    // Func for pin placement 
    func placePin(reader: MapProxy, location: CGPoint) {
        if let coordinate = reader.convert(location, from: .local) {
            // Remove this line: trip?.journalEntries.removeAll()
            
            let newEntry = JournalEntry(location: Location(latitude: coordinate.latitude, longitude: coordinate.longitude))
            trip?.journalEntries.append(newEntry)
            
            isShowingSetUp = true // Automatically show setup sheet after placing pin
        }
    }
    
    
 
    
}

#Preview {
    PlacePinScreen(trip: Trip.mock())
        .modelContainer(ModelContainer.preview)
}
