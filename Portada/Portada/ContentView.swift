import SwiftUI

struct ContentView: View {
    
    @State private var mostrarMarcos = true
    
    var body: some View {
        VStack {
            
            Image(mostrarMarcos ? "Marcos" : "Vladi")
                .resizable()
                .scaledToFit()
                .frame(width: 148, height: 140)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.white, lineWidth: 4))
                .shadow(radius: 15)
            
            Button("Cambiar Perfil") {
                mostrarMarcos.toggle()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(18)
            
            // Información personal
            if mostrarMarcos {
                Text("Marcos Antonio Ortiz Jonapa")
                    .font(.body).bold()
                Text("Ingenieria en sistemas computacionales")
                    .font(.body)
                Text("Numero de control: L21270180")
                    .font(.body)
                    .foregroundColor(.secondary)
            } else {
                Text("Milton Vladimir Paredes Guerra")
                    .font(.body).bold()
                Text("Ingenieria en sistemas computacionales")
                    .font(.body)
                Text("Numero de control: L21270606")
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
