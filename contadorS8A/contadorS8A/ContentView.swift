//
//  ContentView.swift
//  contadorS8A
//
//  Created by Alumno on 11/03/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var contador = 0
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Contador: \(contador)")
                .font(.title)
                .fontWeight(.bold)
            
            Image("bomba")
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                
                // Gesture para detectar click
                .onTapGesture {
                    contador += 1
                }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
