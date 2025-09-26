//
//  ChatBox.swift
//  MechanicGPT
//
//  Created by Cristian Caride on 26/9/25.
//

import SwiftUI

struct ChatBubbleView: View {
    let text: String
    let isUser: Bool

    var body: some View {
        HStack(alignment: .bottom, spacing: 8) {
            if !isUser {
                Image("mechanicIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
            } else {
                Spacer() // empuja el mensaje a la derecha
            }

            Text(text)
                .padding(12)
                .background(isUser ? Color.red : Color.red.opacity(0.3))
                .foregroundColor(isUser ? .white : .black)
                .cornerRadius(16)
                .frame(maxWidth: 250, alignment: isUser ? .trailing : .leading)
            
            if isUser {
                Image("userIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
            } else {
                Spacer()
            }
        }
        .padding(isUser ? .leading : .trailing, 40)
    }
}

#Preview {
    VStack(spacing: 12) {
        ChatBubbleView(text: "El motor hace un ruido raro al arrancar, ¿qué podría ser?", isUser: true)
        ChatBubbleView(text: "Podría ser un problema en los inyectores o la correa de distribución. Te recomiendo revisar primero el nivel de aceite y el estado de la correa", isUser: false)
    }
    .padding()
}
