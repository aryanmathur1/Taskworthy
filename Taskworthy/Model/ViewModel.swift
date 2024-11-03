//
//  ViewModel.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/2/24.
//

import SwiftUI

class ViewModel: ObservableObject {
    @Published var currentTime = ""

    var timer = Timer()

    init() {
        let repeatEveryXSeconds: TimeInterval = 1
        timer = Timer.scheduledTimer(withTimeInterval: repeatEveryXSeconds, repeats: true, block: { [weak self] timer in
            self?.currentTime = DateFormatter.myFormatter.string(from: Date())
        })
    }
}

extension DateFormatter {
    static let myFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "hh:mm:ss"
        return formatter
    }()
}
