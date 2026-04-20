//
//  ContentView.swift
//  HolaTec
//
//  Created by Alumno on 11/02/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("HOLA TEC TUXTLA")
                .foregroundStyle(.black)
                .font(.largeTitle.bold())
                .background(.red)
            Text("Equipo 3")
                .foregroundStyle(.black)
                .font(.largeTitle.bold())
                .background(.blue)
            Text("Milton Vladimir Paredes Guerra - Marcos Antonio Ortiz Jonapa")
                .foregroundStyle(.black)
                .font(.largeTitle.bold())
                .background(.orange)
            
            
        }
                .padding()
    }
}

#Preview {
    ContentView()
}
