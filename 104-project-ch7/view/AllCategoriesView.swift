//
//  AllCategoriesView.swift
//  104-project-ch7
//
//  Created by Reginald Grant on 3/16/26.
//

import SwiftUI

// Placeholder view to navigate from SpecialistView
struct AllCategoriesView: View {
    var body: some View {
        VStack(spacing: 20){
            Image(systemName: "progress.indicator")
                .font(.largeTitle)
            
            Text("All Categories")
                .font(.largeTitle)
            
            Text("Under Construction...")
                .foregroundStyle(Color.gray)
        }
        .navigationTitle("All Categories")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    AllCategoriesView()
}
