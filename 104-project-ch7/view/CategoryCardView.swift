//
//  CategoryCardView.swift
//  104-project-ch7
//
//  Created by Reginald Grant on 3/16/26.
//

import SwiftUI

struct CategoryCardView: View {
    
    let icon: String
    let title: String
    
    var body: some View {
        VStack {
            ZStack {
                Circle()
                    .foregroundStyle(Color("Primary"))
                    .frame(width: 100, height: 100)
                    
                Image(systemName: icon)
                    .font(.system(size: 50))
                    .foregroundColor(.white)
            }
            Text(title)
                .font(.title2.bold())
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
    }
}


#Preview {
    CategoryCardView(icon: "eye", title: "Title")
}
