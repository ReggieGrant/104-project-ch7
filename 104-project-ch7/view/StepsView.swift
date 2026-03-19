//
//  StepsView.swift
//  104-project-ch7
//
//  Created by Reginald Grant on 3/11/26.
//

import SwiftUI

struct StepsView: View {
    
    
    var body: some View {
        

        VStack(spacing: 60) {
                // .background(Color.red)
                
                // MARK: - Title
                VStack(spacing: 14) {
                    Text("Goal Achieved!")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color("Accent"))
                        .brightness(-0.2)
                    Text("Share with Friends")
                        .font(.title2)
                        .bold()
                                   }
                
                // MARK: - Card
                VStack(spacing: 14) {
                    HStack{
                        Image(systemName: "person")
                            .resizable()
                            .scaledToFit()
                            .frame(width:30, height:30)
                            .clipShape(Circle())
                        
                        Text("Reggie")
                            .font(.headline)
                        
                        Spacer()
                            
                        Image(systemName: "waveform.path.ecg")
                            .font(.headline)
                            .foregroundStyle(Color("Accent"))
                        
                        ZStack{
                            Circle()
                                .stroke(lineWidth: 12)
                                .foregroundStyle(Color("Accent"))
                            
                            VStack {
                                Image(systemName: "figure.walk")
                                
                                Text("10000 steps")
                                    .font(.title2)
                                    .bold()
                                
                                Text("Steps Today")
                                    .font(.subheadline)
                            }
                            
                        }
                        .frame(width: 160, height: 160)
                    }
                    .padding()
                    
                    
                    
                    HStack{
                        VStack{
                            Text("300")
                                .font(.subheadline.bold())
                            Text("Daily Goal")
                                .font(.footnote)
                                .foregroundStyle(.gray)
                        }
                    }
                }
                .background(.white)
                .cornerRadius(12)
                .shadow(color: Color.gray.opacity(0.3), radius: 6, x: 0, y: 0)
                .padding(.horizontal, 32)
                
                // MARK: - Buttons
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color("Background"))
        
        
      
    }
}

#Preview {
    StepsView()
}
