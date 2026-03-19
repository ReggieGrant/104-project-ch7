//
//  SpecialistCardView.swift
//  104-project-ch7
//
//  Created by Reginald Grant on 3/18/26.
//

import SwiftUI

struct SpecialistCardView: View {
    
    let specialist : Specialist
    
    var body: some View {
        HStack{
            Image(systemName: specialist.image)
                .font(.system(size: 50))
                .cornerRadius(12)
                .bold()
            
            VStack(alignment: .leading) {
                Text(specialist.name)
                    .foregroundStyle(Color("Primary"))
                    .bold()
                
                Text(specialist.specialty)
                
                
                Text("$\(specialist.minPrice, specifier: "%.2f") - $\(specialist.maxPrice, specifier: "%.2f")")
                    .font(.footnote)
                    .bold()
                
            }
            Spacer()
            VStack{
                HStack{
                    Image(systemName:"star.fill")
                        .foregroundStyle(Color.yellow)
                    
                    Text(String(format:"%.1f", specialist.rating))
                    
                }
                NavigationLink(destination: BookAppointView()){
                    Text("Book")
                        .font(.headline)
                        .foregroundStyle(Color(.white))
                        .padding(.vertical,6)
                        .padding(.horizontal,12)
                        .background(Color("Primary"))
                        .cornerRadius(12)
                }
                
                
                
            }
        }
    }
    
}


#Preview {
    SpecialistCardView(
        specialist: Specialist(
            name: "Reggie Grant",
            specialty: "Lashes",
            minPrice: 100,
            maxPrice: 400,
            rating: 5.0,
            image: "person.fill"
        )
    )
        
}
