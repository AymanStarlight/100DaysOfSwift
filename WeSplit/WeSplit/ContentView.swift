//
//  ContentView.swift
//  WeSplit
//
//  Created by Ayman Ait Laaguid on 12/1/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 10
    @FocusState private var amoutIsFocused: Bool
    
    let tipPercentages = [0, 10, 15, 20, 25]
    
    var amountPerPerson: Double {
        return (checkAmount * (Double(tipPercentage) / 100) + checkAmount) / Double(numberOfPeople + 2)
    }

   var body: some View {
       NavigationStack {
           Form {
               Section {
                   TextField("Amount", value: $checkAmount, format: .currency(code:  Locale.current.currency?.identifier ?? "USD"))
                       .keyboardType(.decimalPad)
                       .focused($amoutIsFocused)
                   Picker ("Choose the number of people", selection: $numberOfPeople) {
                       ForEach(2..<50) {
                           Text("\($0) people")
                       }
                   }
                   .pickerStyle(.navigationLink)
               }
               
               Section("How much you wanna tip?") {
                   Picker ("Tip Percentage", selection: $tipPercentage) {
                       ForEach(tipPercentages, id: \.self) {
                           Text($0, format: .percent)
                       }
                   }
                   .pickerStyle(.segmented)
               }
               
               Section("Amount per person") {
                   Text(amountPerPerson, format: .currency(code:  Locale.current.currency?.identifier ?? "USD"))
               }
           }
           .navigationTitle("WeSplit")
           .toolbar {
               if amoutIsFocused {
                   Button("Done") {
                       amoutIsFocused = false
                   }
               }
           }
       }
    }
}

#Preview {
    ContentView()
}
