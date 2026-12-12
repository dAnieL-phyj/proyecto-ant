//
//  PrimaryButton.swift
//  proyecto-ant
//
//  Created by Alumno on 25/09/26.
//

import SwiftUI

struct PeriodSelector: View {
    @Binding var seleccion: ResumenViewModel.Periodo

    var body: some View {
        Picker("Periodo", selection: $seleccion) {
            ForEach(ResumenViewModel.Periodo.allCases, id: \.self) { Text($0.rawValue) }
        }
        .pickerStyle(.segmented)
        .tint(AppColor.orangePrimary)
    }
}
