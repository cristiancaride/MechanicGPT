//
//  MainView.swift
//  MechanicGPT
//
//  Created by Cristian Caride on 26/9/25.
//

import SwiftUI

struct MainView: View {
    var body: some View {
        @State var userTypingText = ""

        NavigationStack {
            VStack {
                ScrollView
                {
                    ChatBubbleView(text: "El motor hace un ruido raro al arrancar, ¿qué podría ser?", isUser: true)
                    ChatBubbleView(text: "Podría ser un problema en los inyectores o la correa de distribución. Te recomiendo revisar primero el nivel de aceite y el estado de la correa", isUser: false)

                }
                .padding(.vertical)
                
                HStack(spacing: 8) {
                    TextField("Describe your car problem...", text: $userTypingText)
                        .padding(12)
                        .background(Color.gray.opacity(0.5))
                        .cornerRadius(10)
                    
                    Button(action: {
                        print("Botón pulsado")
                    }) {
                        Image("SendBtn")
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 52)
                    }
                }
                .padding(.horizontal)
                

                
            }
            //.navigationTitle("Welcome")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                    }) {
                        Image(.historyBtn)
                        .resizable()
                        .scaledToFit()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Text("Mechanic")
                        .foregroundColor(.red)
                    + Text("GPT🔧")
                        .foregroundColor(.white)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    MainView()
}
