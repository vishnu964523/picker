//
//  image picker.swift
//  picker
//
//  Created by apple on 12/08/25.
//

import SwiftUI
import PhotosUI

struct image_picker: View {
    @State private var selectedItem: PhotosPickerItem?
    @State  private var selectedImage: UIImage?
    @State private var showingCamera: Bool = false
    var body: some View {
        VStack{
            if let selectedImage = selectedImage {
              Image(uiImage: selectedImage)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .cornerRadius(25)
            }else{
                Image("placeholder")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300, height: 300)
                    .cornerRadius(67)
            }
            
            
            Button(action: {
                showingCamera = true
            }){
                Text("Take Photo")
                    .padding()
                    .frame(maxWidth:300)
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(25)
            }
            .sheet(isPresented: $showingCamera){
                CameraView(image: $selectedImage)
            }
            
            
            
            PhotosPicker(selection: $selectedItem,
                         matching:.images,
                         photoLibrary:.shared()
            ){
                Text("Selected Photo")
                    .padding()
                    .frame(maxWidth:300)
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(25)
            }
            .onChange(of: selectedItem){ newItem in
                if let newItem = newItem {
                    Task{
                        if let data = try? await newItem.loadTransferable(type:
                            Data.self),
                           let image = UIImage(data: data){
                            selectedImage = image
                        }
                        
                    }
                }
                
                
            }
        }
    }
}

#Preview {
    image_picker()
}
