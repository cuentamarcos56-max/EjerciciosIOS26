//
//  ContentView.swift
//  boton_vista2
//
//  Created by Alumno on 14/04/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var contador = 0
    @State private var texto = ""
    // Booleano para controlar la navegación automática
    @State private var irASegundaVista = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                
                Text("Contador de Botón")
                    .font(.title)
                    .fontWeight(.bold)
                
                TextField("Escribe algo...", text: $texto)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                Text("Has presionado el botón: \(contador) veces")
                    .font(.headline)
                
                // --- SECCIÓN DE BOTONES ---
                HStack(spacing: 20) {
                    // 1. Botón Presionar (con lógica de deshabilitar)
                    Button("Presionar") {
                        contador += 1
                        
                        if contador == 5 {
                            // Activamos la navegación automática
                            irASegundaVista = true
                        }
                    }
                    // ESTILO EXACTO AL BOTÓN "REGRESAR"
                    .padding()
                    // Mantenemos la lógica de color gris si está deshabilitado,
                    // pero azul (igual que regresar) si está activo.
                    .background(contador >= 5 ? Color.gray : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .disabled(contador >= 5)
                    
                    // 2. Botón Reiniciar (NUEVO)
                    Button("Reiniciar") {
                        contador = 0
                    }
                    // ESTILO EXACTO AL BOTÓN "REGRESAR" (Siempre azul)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                
                // 3. Botón "Ir" (NUEVO)
                Button("Ir") {
                    // Lógica para ir manualmente si se desea,
                    // o puedes dejarlo vacío si solo quieres que navegue a los 5 toques.
                    irASegundaVista = true
                }
                // ESTILO EXACTO AL BOTÓN "REGRESAR"
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                
            }
            .padding()
            // Nueva forma de gestionar la navegación programática
            .navigationDestination(isPresented: $irASegundaVista) {
                SegundaVista(contador: $contador)
            }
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
            
            // ESTE ES EL BOTÓN MODELO
            Button("Regresar") {
                //contador = 0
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
