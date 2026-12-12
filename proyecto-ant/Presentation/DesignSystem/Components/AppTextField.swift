//
//  AppTextField.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct AppTextField: View {
    let label: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    var autocapitalization: TextInputAutocapitalization = .sentences
    var autocorrectionDisabled: Bool = false

    @State private var mostrarTexto: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(AppColor.textSecondary)

            HStack {
                Group {
                    if isSecure && !mostrarTexto {
                        SecureField("", text: $text)
                    } else {
                        TextField("", text: $text)
                    }
                }
                .font(AppTypography.body)
                .foregroundColor(AppColor.textPrimary)
                .keyboardType(keyboardType)
                .textInputAutocapitalization(autocapitalization)
                .autocorrectionDisabled(autocorrectionDisabled)

                if isSecure {
                    Button {
                        mostrarTexto.toggle()
                    } label: {
                        Image(systemName: mostrarTexto ? "eye.slash" : "eye")
                            .foregroundColor(AppColor.textSecondary)
                    }
                }
            }

            Rectangle()
                .fill(AppColor.border)
                .frame(height: 1)
        }
    }
}
