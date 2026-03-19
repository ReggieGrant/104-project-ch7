//
//  BookAppointView.swift
//  104-project-ch7
//
//  Created by Reginald Grant on 3/16/26.
//

import SwiftUI

struct BookAppointView: View {
    var body: some View {
        VStack(spacing: 20){
            Image(systemName: "progress.indicator")
                .font(.largeTitle)
            
            Text("Book Appointment")
                .font(.largeTitle)
            
            Text("Under Construction...")
                .foregroundStyle(Color.gray)
        }
        .navigationTitle("Book Appointment")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    BookAppointView()
}
