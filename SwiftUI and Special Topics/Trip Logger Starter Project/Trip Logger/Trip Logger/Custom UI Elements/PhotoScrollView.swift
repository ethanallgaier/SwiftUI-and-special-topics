//
//  PhotoScrollView.swift
//  Trip Logger
//
//  Created by Jane Madsen on 4/29/25.
//


import SwiftUI
import SwiftData
import MapKit
import PhotosUI

struct PhotoScrollView: View {
    var journalEntry: JournalEntry
    @State var isEditing: Bool = false
    
    @State private var selectedItems: [PhotosPickerItem] = []
    @State private var selectedImage: Image? = nil
    
    var body: some View {
        ScrollView(.horizontal) {
            HStack {
                // Photo Picker appears at end of list of photos
                PhotosPicker(
                    selection: $selectedItems,
                    matching: .images,
                    photoLibrary: .shared()
                ) {
                    VStack(spacing: 20) {
                        Image(systemName: "camera")
                            .resizable()
                            .frame(width: 25, height: 20)
                        
                       
                    }
                }
                .frame(width: 150, height: 150)
                .background(.regularMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 0)
                )
                .onChange(of: selectedItems) {
                    loadTransferable()
                }
                //Display photo
                ForEach(journalEntry.photos) { photo in
                    if let uiImage = UIImage(data: photo.data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 150, height: 150)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                }
            }
        }
        //.padding()
    }
    
    // Pulls the image data for each selected photo
    func loadTransferable() {
        for item in selectedItems {
            item.loadTransferable(type: Data.self) { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let data):
                        if let data = data {
                            let newPhoto = Photo(data: data)
                            journalEntry.photos.append(newPhoto)
                        }
                    case .failure(let error):
                        print("Failed to load image: \(error)")
                    }
                }
            }
        }
    }
}



