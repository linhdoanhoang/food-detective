//
//  GameFlowView.swift
//  FoodDetective
//
//  Hosts the three phases of a round: playing -> reveal -> results.
//

import SwiftUI

struct GameFlowView: View {
    @Environment(AppState.self) private var app

    enum Phase { case playing, reveal, results }
    @State private var phase: Phase = .playing

    var body: some View {
        ZStack {
            switch phase {
            case .playing:
                if let engine = app.activeEngine {
                    GameView(engine: engine) {
                        app.finishRound()
                        withAnimation(.easeInOut(duration: 0.35)) { phase = .reveal }
                    }
                    .transition(.opacity)
                }
            case .reveal:
                if let result = app.lastResult {
                    RoundRevealView(result: result) {
                        withAnimation(.easeInOut(duration: 0.35)) { phase = .results }
                    }
                    .transition(.move(edge: .trailing).combined(with: .opacity))
                }
            case .results:
                if let result = app.lastResult {
                    ResultsView(result: result) {
                        app.endRoundFlow()
                    }
                    .transition(.move(edge: .trailing).combined(with: .opacity))
                }
            }
        }
    }
}
