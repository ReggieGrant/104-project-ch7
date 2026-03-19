//
//  SpecialistView.swift
//  104-project-ch7
//
//  Created by Reginald Grant on 3/16/26.
//

import SwiftUI

struct SpecialistView: View {
    
    let specialistList: [Specialist] = [
        Specialist(
            name: "Name 1",
            specialty: "Specialty 1",
            minPrice: 299.99,
            maxPrice: 599.99,
            rating: 5.0,
            image: "person.fill"
        ),
        Specialist(
            name: "Name 2",
            specialty: "Specialty 2",
            minPrice: 99.99,
            maxPrice: 399.99,
            rating: 4.0,
            image: "person.fill"
        ),
        Specialist(
            name: "Name 3",
            specialty: "Specialty 3",
            minPrice: 199.99,
            maxPrice: 499.99,
            rating: 4.5,
            image: "person.fill"
        )
    ]
    
    var body: some View {
        
        NavigationStack{
            
            // Background Color
            ZStack{
                Color("Primary")
                    .ignoresSafeArea()
                
                VStack(spacing: 40){
                    // MARK: - Title + Search
                    VStack(spacing: 20){
                        
                        Text("Find your \n Beauty Specialist")
                            .font(.largeTitle.bold())
                            .foregroundStyle(Color.white)
                            .multilineTextAlignment(.center)
                        
                        TextField("Search for ... ", text: .constant(""))
                            .padding()
                            .background(Color.white)
                            .cornerRadius(20)
                    }
                    .padding(.horizontal, 40)
                    
                    
                    // MARK: - Content: All Catergories + Top Specialist
                    VStack(spacing: 20){
                        
                        // Categories
                        VStack{
                            
                            HStack{
                                Text("Categories")
                                    .font(.title2.bold())
                                
                                Spacer()
                                
                                NavigationLink(destination: AllCategoriesView()){
                                    Text("See all")
                                        .font(.headline)
                                        .foregroundStyle(Color("Primary"))
                                }
                            }
                            
                            // Horizontal scroll of category cards
                            ScrollView(.horizontal, showsIndicators: false){
                                
                                HStack(spacing: 40){
                                    CategoryCardView(icon: "eye", title: "Lashes")
                                    CategoryCardView(icon: "wind", title: "Hair")
                                    CategoryCardView(icon: "person", title: "Nails")
                                }
                            }
                        }
                        .padding(.horizontal,30)
                        .padding(.vertical,20)
                        
                        
                        // Top Specialist
                        VStack(alignment: .leading, spacing: 40){
                            
                            Text("Top Specialist")
                                .font(.title2.bold())
                            
                            
                            
                            ScrollView(.vertical, showsIndicators: false) {
                                VStack(spacing: 40) {
                                    ForEach(specialistList) { specialist in
                                        SpecialistCardView(specialist: specialist)
                                        
                                    }
                                    
                                    
                                }
                            }
                        }
                        .padding(30)
                        
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color("Surface"))
                    
                    
                }
                
            }
            
        }// END NAV
    }//END body
}// END: END SpecialistView

#Preview {
    SpecialistView()
}
