//
//  ContentView.swift
//  Counter App
//
//  Created by Jeriel Alvarez on 7/27/26.
//

import SwiftUI

import SwiftUI

struct ContentView: View {
    // Variable para controlar la cuenta
    @State private var count: Int = 0

    var body: some View {
        ZStack {
            // Fondo oscuro para la aplicación
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 30) {
                // Título de la aplicación
                Text("Counter App")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 40)

                Spacer()

                // Tarjeta central con el número
                ZStack {
                    RoundedRectangle(cornerRadius: 25)
                        .fill(Color(red: 0.12, green: 0.12, blue: 0.15))
                        .frame(width: 260, height: 180)
                        .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 5)

                    Text("\(count)")
                        .font(.system(size: 90, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                }

                Spacer()

                // Panel de botones inferiores
                HStack(spacing: 20) {
                    // Botón Restar (-)
                    Button(action: {
                        if count > 0 {
                            count -= 1
                        }
                    }) {
                        Image(systemName: "minus")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 70, height: 70)
                            .background(Color.red)
                            .clipShape(Circle())
                    }

                    // Botón Reiniciar (Reset)
                    Button(action: {
                        count = 0
                    }) {
                        Text("Reset")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 90, height: 50)
                            .background(Color.gray.opacity(0.4))
                            .cornerRadius(15)
                    }

                    // Botón Sumar (+)
                    Button(action: {
                        count += 1
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 70, height: 70)
                            .background(Color.green)
                            .clipShape(Circle())
                    }
                }
                .padding(.bottom, 50)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
