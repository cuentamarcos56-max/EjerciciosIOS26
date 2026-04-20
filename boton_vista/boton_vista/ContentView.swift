//
//  ContentView.swift
//  boton_vista
//
//  Created by Alumno on 13/04/26.
//

import SwiftUI

struct ContentView: View {
    
    // Variable para contar los clicks
    @State private var contador = 0
    // Variable pa el texto del usuario
    @State private var texto = ""
    
    @State private var vistados = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                
                Text("Contador de Botón")
                    .font(.title)
                    .fontWeight(.bold)
                
                // Cuadro de texto
                TextField("Escribe aqui.", text: $texto)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                // Mostrar cuántas veces se ha presionado
                Text("Has presionado el botón: \(contador) veces")
                    .font(.headline)
                
                // Botón para incrementar
                Button(action: {
                    contador += 1
                    if contador == 5 {
                        vistados = true
                    }
                }) {
                    Text("Presionar")
                        .padding()
                        .background(contador >= 5 ? Color.gray : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .disabled(contador >= 5)
                
                // Botón para reiniciar
                Button(action: {
                    contador = 0
                    vistados = false
                }) {
                    Text("Reiniciar")
                        .padding()
                        .background(contador == 0 ? Color.gray : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .disabled(contador == 0)
                
                // Navegación
                NavigationLink("", destination: SegundaVista(), isActive: $vistados)
                    .hidden()
            }
            .padding()
            .navigationTitle("Inicio")
        }
    }
}

struct SegundaVista: View {
    
    // Recibe el contador como Binding
    @Binding var contador: Int
    // Pa regresar a la vista anterior
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 25) {
            Text("¡Segunda vista!")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Presionaste 5 veces el botón")
            
            Button("Reiniciar y regresar") {
                contador = 0
                dismiss()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
        .navigationTitle("Acción")
    }
}

#Preview {
    ContentView()
}
