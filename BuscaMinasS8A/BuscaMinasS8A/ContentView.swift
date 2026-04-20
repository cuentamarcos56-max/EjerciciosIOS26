//
//  ContentView.swift
//  BuscaMinasS8A
//
//  Created by Alumno on 11/03/26.
//
import SwiftUI

struct ContentView: View {
    
    // tamaño de la cuadrícula
    let columnas = Array(repeating: GridItem(.flexible()), count: 6)
    
    // estado de cada casilla (si está revelada)
    @State private var celdas = Array(repeating: false, count: 36)
    
    // posiciones de minas aleatorias
    @State private var minas: Set<Int> = []
    
    init() {
        // generar 6 minas aleatorias
        var temp: Set<Int> = []
        
        while temp.count < 6 {
            temp.insert(Int.random(in: 0..<36))
        }
        
        _minas = State(initialValue: temp)
    }
    
    var body: some View {
        
        VStack {
            
            Text("Busca Minas")
                .font(.largeTitle)
                .fontWeight(.bold)
                    
            LazyVGrid(columns: columnas, spacing: 10) {
                
                ForEach(0..<36, id: \.self) { index in
                    
                    Button(action: {
                        celdas[index] = true
                    }) {
                        
                        ZStack {
                            
                            Rectangle()
                                .fill(Color.gray)
                                .frame(width: 50, height: 50)
                            
                            if celdas[index] && minas.contains(index) {
                                Text("💣")
                                    .font(.title)
                            }
                        }
                    }
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
