//
//  ProfileHeaderView_Previews.swift
//  Navigation
//
//  Created by Евгений Войтехович on 21.11.25.
//

import SwiftUI

// 1. Обертка для вашей UIKit-вью
struct ProfileHeaderViewWrapper: UIViewRepresentable {
    func makeUIView(context: Context) -> ProfileHeaderView {
        ProfileHeaderView(frame: .zero)
    }
    func updateUIView(_ uiView: ProfileHeaderView, context: Context) {
        // Обычно используют для передачи данных — нам не нужно
    }
}

// 2. Структура для предпросмотра
struct ProfileHeaderView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileHeaderViewWrapper()
            .frame(height: 260)
            .previewLayout(.sizeThatFits)
            .background(Color.gray.opacity(0.1))
    }
}
