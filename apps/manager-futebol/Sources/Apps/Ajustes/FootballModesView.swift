import SwiftUI

// MARK: - Modos: dificuldade, desafios e tutorial

struct FootballModesView: View {
    @Binding var career: FootballCareer
    let onStartChallenge: (ChallengeScenario) -> Void
    var onAlert: (String) -> Void = { _ in }
    var saveSlots: FootballSaveSlotsView? = nil
    @State private var showsIntro = false
    @State private var showsGlossary = false

    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            FootballScreenHeader(career: career, title: "Ajustes e modos",
                                 subtitle: "Dificuldade, carreiras salvas, avisos e desafios.")
            FootballDifficultyRulesPanel(career: $career)
            if let saveSlots { saveSlots }
            FootballPhonePreferencesPanel(career: $career)
            FootballSystemSettingsPanel(career: $career)
            FootballAdvancePausesPanel(career: $career)
            FootballActionHistoryPanel(career: career)
            if let challenge = career.challenge, let scenario = ChallengeScenario.scenario(id: challenge.scenarioID) {
                FactoryPanel(title: "Desafio ativo", systemImage: "flag.checkered") {
                    Text(scenario.title).font(.subheadline.weight(.bold))
                    Text(scenario.summary).font(.caption).foregroundStyle(.secondary)
                    switch challenge.status {
                    case .active: Label("Em andamento · \(FootballFormat.plural(scenario.seasonsAllowed, "temporada", "temporadas"))", systemImage: "hourglass").font(.caption)
                    case .won: Label("Vencido!", systemImage: "checkmark.seal.fill").font(.caption).foregroundStyle(.green)
                    case .failed: Label(challenge.failureReason ?? "Falhou", systemImage: "xmark.seal.fill").font(.caption).foregroundStyle(.red)
                    }
                }
            }
            FactoryPanel(title: "Cenários de desafio", systemImage: "target") {
                Text("Começam uma carreira nova (a carreira atual continua salva no espaço).").font(.caption).foregroundStyle(.secondary)
                ForEach(ChallengeScenario.all) { scenario in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(scenario.title).font(.subheadline.weight(.bold))
                        Text(scenario.summary).font(.caption).foregroundStyle(.secondary)
                        Button("Aceitar desafio") { onStartChallenge(scenario) }
                            .buttonStyle(.borderedProminent).font(.caption.weight(.bold))
                            .accessibilityIdentifier("challenge-\(scenario.id)")
                    }
                    if scenario.id != ChallengeScenario.all.last?.id { Divider() }
                }
            }
            FactoryPanel(title: "Primeiros passos · \(career.tutorialProgress.done)/\(career.tutorialProgress.total)", systemImage: "graduationcap.fill") {
                ForEach(career.tutorialSteps) { step in
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: step.done ? "checkmark.circle.fill" : "circle").foregroundStyle(step.done ? .green : .secondary)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(step.title).font(.subheadline.weight(.semibold))
                            Text(step.detail).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                Toggle("Mostrar dicas no painel", isOn: Binding(get: { !career.tutorialDismissed }, set: { career.tutorialDismissed = !$0 }))
                    .font(.subheadline)
                Divider()
                Text("Boas-vindas")
                    .font(.subheadline.weight(.semibold))
                Text("Reveja a apresentação do jogo: o celular, o ritmo dos dias e as decisões entre temporadas. Só a dificuldade, na última página, muda a carreira.")
                    .font(.caption).foregroundStyle(.secondary)
                Button("Rever as boas-vindas") { showsIntro = true }
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .accessibilityIdentifier("intro-replay")
                Button("Glossário do jogo") { showsGlossary = true }
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .accessibilityIdentifier("glossary-open")
                if career.selectedClubID != nil {
                    Divider()
                    Text("Roteiro da primeira partida")
                        .font(.subheadline.weight(.semibold))
                    Text("Reveja como conferir o time, iniciar a partida e chegar ao resumo.")
                        .font(.caption).foregroundStyle(.secondary)
                    Button(career.isFirstCareerGuideActive ? "Recomeçar roteiro" : "Ver roteiro da primeira partida") {
                        career.replayFirstCareerGuide()
                    }
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .accessibilityIdentifier("first-run-guide-replay")
                }
            }
        }
        .factoryPage()
        .navigationTitle("Modos de jogo")
        .fullScreenCover(isPresented: $showsIntro) {
            FootballOnboardingView(career: $career) { showsIntro = false }
        }
        .sheet(isPresented: $showsGlossary) { FootballGlossarySheet() }
    }
}
