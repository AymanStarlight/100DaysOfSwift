//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Ayman Ait Laaguid on 13/1/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = [
        "Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland",
        "Spain", "Ukraine", "US", "UK",
    ].shuffled()

    @State private var correctAnswer = Int.random(in: 0...2)
    
    @State private var userScore = 0
    @State private var scoreAlertTitle = ""
    @State private var showingScoreAlert = false

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Color.blue
                Color.red
            }.ignoresSafeArea()
            VStack(spacing: 30) {
                VStack {
                    Text("Tap the flag of")
                        .foregroundStyle(.secondary)
                        .font(.subheadline.weight(.heavy))
                    Text(countries[correctAnswer])
                        .foregroundStyle(.secondary)
                        .font(.largeTitle.weight(.semibold))
                }
                ForEach(0..<3) { number in
                    Button {
                        flagTapped(number)
                    } label: {
                        Image(countries[number])
                            .clipShape(.capsule)
                            .shadow(radius: 5)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .background(.regularMaterial)
            .padding(20)
            .clipShape(.rect(cornerRadius: 20))
        }
        .alert(scoreAlertTitle, isPresented: $showingScoreAlert) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("You current score is \(userScore)")
        }
    }
    
    func flagTapped(_ number: Int) {
        if countries[number] == countries[correctAnswer] {
            scoreAlertTitle = "You are right"
            userScore += 10
        } else {
            scoreAlertTitle = "You are wrong"
        }
        
        showingScoreAlert = true
    }
    
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
        showingScoreAlert = false
    }
}

#Preview {
    ContentView()
}
