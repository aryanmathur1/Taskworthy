//
//  ContentView.swift
//  Taskworthy
//
//  Created by Aryan Mathur on 11/1/24.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Home()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.mybackground)
            .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
