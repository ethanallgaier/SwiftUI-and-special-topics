//
//  SetUpPinScreen.swift
//  Trip Logger
//
//  Created by Jane Madsen on 4/29/25.
//


import SwiftUI
import SwiftData
import MapKit
import PhotosUI

struct SetUpPinScreen: View {
    var trip: Trip?
    @Binding var isPresented: Bool//idk if i need

    @State private var isShowingPinView: Bool = false
    
    @Environment(\.dismiss) private var dismiss

    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                
                
                Spacer()
                    .frame(height: 20)
                
                
                // MARK: - PIN NAME
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        Image(systemName: "pin")
                            .font(.title2)

                        Text("Pin name")
                            .font(.headline)
                    }

                    TextField("Name your pin", text: Binding(
                        get: { trip?.journalEntries.last?.name ?? "" },
                        set: { trip?.journalEntries.last?.name = $0 }
                    ))
                    .textFieldStyle(.plain)
                    .padding(.vertical, 8)

                    Divider()
                }
                .padding(.horizontal)


                // MARK: - DATE
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        Image(systemName: "calendar")
                            .font(.title2)

                        Text("Arrival date")
                            .font(.headline)
                    }

                    DatePicker(
                        "",
                        selection: Binding(
                            get: { trip!.journalEntries.first!.date },
                            set: { trip!.journalEntries.first!.date = $0 }
                        ),
                        displayedComponents: [.date]
                    )
                    .labelsHidden()

                    Divider()
                }
                .padding(.horizontal)
                
                //MARK: -  Add IMAGES (PHOTOSCROLLVIEW)
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 12) {
                        Image(systemName: "camera")
                            .font(.title2)

                        Text("Add photos and videos")
                            .font(.headline)
                        
                    }
                    

                    PhotoScrollView(journalEntry: trip!.journalEntries.last!)
                    


                    Divider()
                }
                .padding(.horizontal)
                
                
           
              Spacer()
            }
            .navigationTitle("Edit pin")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("save") {
                   isShowingPinView.toggle()
                       dismiss()
                        
                        // TODO: - go back to PlacePinScreen so you can add more pins
                    }
                }
                
            }
//            .sheet(isPresented: $isShowingPinView) {
//                TripMapScreen(trip: trip!)//add button destination
//            }
        }
    }
}

#Preview {
    SetUpPinScreen(trip: Trip.mock(), isPresented: .constant(true))
        .modelContainer(ModelContainer.preview)
}
