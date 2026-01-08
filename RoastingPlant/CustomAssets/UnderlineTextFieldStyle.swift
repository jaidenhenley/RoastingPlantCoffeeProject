//
//  UnderlineTextFieldStyle.swift
//  RoastingPlant
//
//  Created by Jaiden Henley on 10/15/25.
//

import SwiftUI



struct UnderlineTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        VStack {
            configuration
            Rectangle()
                .frame(height: 1)
                .foregroundColor(.gray)
        }
    }
}
