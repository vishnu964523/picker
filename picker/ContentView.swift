//
//  ContentView.swift
//  picker
//
//  Created by apple on 12/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var date = Date.now
    
    var body: some View {
//        DatePicker("plz enter date here",selection:$date,in:Date.now...)
//            .labelsHidden()
        VStack{
            DatePicker("plz enter date here",selection:$date)
                .datePickerStyle(GraphicalDatePickerStyle())
                      
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
