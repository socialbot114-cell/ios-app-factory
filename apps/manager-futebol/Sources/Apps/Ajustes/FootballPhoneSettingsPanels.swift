import SwiftUI

/// Preferências do FutOS: avisos por prioridade e app, pausas do avanço rápido, movimento (AJU-02..04).
struct FootballPhonePreferencesPanel: View {
    @Binding var career: FootballCareer

    private var rhythm: Binding<FootballRhythm> {
        Binding(get: { career.world.phone.preferences.rhythmMode }, set: { career.world.phone.preferences.rhythm = $0 })
    }

    private var preferences: Binding<PhonePreferences> {
        Binding(get: { career.world.phone.preferences }, set: { career.world.phone.preferences = $0 })
    }

    var body: some View {
        FactoryPanel(title: "Avisos e movimento", systemImage: "bell.badge") {
            Picker("Avisos", selection: preferences.minimumPriority) {
                Text("Todos").tag(1)
                Text("Importantes").tag(2)
                Text("Só urgentes").tag(3)
            }
            .pickerStyle(.segmented)
            .accessibilityIdentifier("settings-notification-priority")
            Text("Coletivas e crises de imagem são urgentes e aparecem sempre: ignorá-las tem consequência no jogo.")
                .font(.caption).foregroundStyle(.secondary)
            ForEach(PhoneApp.allCases.filter { [.betting, .fantasy, .social, .market, .quests, .messages, .alerts, .brand, .life].contains($0) }) { app in
                Toggle(app.title, isOn: Binding(
                    get: { !preferences.wrappedValue.mutedApps.contains(app.rawValue) },
                    set: { on in
                        if on { preferences.wrappedValue.mutedApps.removeAll { $0 == app.rawValue } }
                        else if !preferences.wrappedValue.mutedApps.contains(app.rawValue) { preferences.wrappedValue.mutedApps.append(app.rawValue) }
                    }))
                    .font(.subheadline)
                    .accessibilityIdentifier("settings-notify-\(app.rawValue)")
            }
            Divider()
            Toggle("Reduzir movimento", isOn: preferences.reduceMotion).font(.subheadline)
                .accessibilityIdentifier("settings-reduce-motion")
            Divider()
            Picker("Ritmo", selection: rhythm) {
                ForEach(FootballRhythm.allCases) { option in Text(option.title).tag(option) }
            }
            .pickerStyle(.segmented)
            .accessibilityIdentifier("settings-rhythm")
            Text(rhythm.wrappedValue.detail).font(.caption).foregroundStyle(.secondary)
        }
    }
}

/// Em que situações o avanço rápido deve parar (AJU-03).
struct FootballAdvancePausesPanel: View {
    @Binding var career: FootballCareer

    var body: some View {
        FactoryPanel(title: "Pausas do avanço rápido", systemImage: "pause.circle") {
            toggle("Decisões pendentes", \.decisions)
            toggle("Lesões", \.injuries)
            toggle("Coletivas", \.press)
            toggle("Propostas por atletas", \.offers)
            Text("O avanço rápido para quando uma situação marcada surgir.").font(.caption).foregroundStyle(.secondary)
        }
    }

    private func toggle(_ title: String, _ keyPath: WritableKeyPath<AdvancePauses, Bool>) -> some View {
        Toggle(title, isOn: Binding(get: { career.world.phone.preferences.pauses[keyPath: keyPath] },
                                    set: { career.world.phone.preferences.pauses[keyPath: keyPath] = $0 }))
            .font(.subheadline)
    }
}

/// Dificuldade travada durante desafios e histórico de mudanças (AJU-06).
struct FootballDifficultyRulesPanel: View {
    @Binding var career: FootballCareer

    var body: some View {
        FactoryPanel(title: "Dificuldade e regras ativas", systemImage: "dial.medium.fill") {
            Picker("Dificuldade", selection: Binding(get: { career.difficulty }, set: { career.changeDifficulty(to: $0) })) {
                ForEach(Difficulty.allCases) { Text($0.title).tag($0) }
            }
            .pickerStyle(.segmented)
            .disabled(!career.canChangeDifficulty)
            .accessibilityIdentifier("difficulty-picker")
            Text(career.difficulty.summary).font(.caption).foregroundStyle(.secondary)
            if let reason = career.difficultyLockReason {
                Label(reason, systemImage: "lock.fill").font(.caption.weight(.semibold)).accessibilityIdentifier("difficulty-lock")
            }
            let rules = career.activeChallengeRules
            if !rules.isEmpty {
                Divider()
                Text("Regras do desafio").font(.caption.weight(.bold))
                ForEach(rules, id: \.self) { Text("• \($0)").font(.caption) }
            }
            let changes = career.world.phone.difficultyChanges
            if !changes.isEmpty {
                Divider()
                Text("Mudanças de dificuldade").font(.caption.weight(.bold))
                ForEach(Array(changes.prefix(5).enumerated()), id: \.offset) { _, change in
                    Text("T\(change.season) · dia \(change.matchDay + 1): \(change.from.title) → \(change.to.title)").font(.caption).foregroundStyle(.secondary)
                }
            }
        }
    }
}

/// Resultado das últimas ações, que sobrevive ao fechamento do aviso (OS-06).
struct FootballActionHistoryPanel: View {
    let career: FootballCareer

    var body: some View {
        FactoryPanel(title: "Histórico de ações", systemImage: "list.bullet.clipboard") {
            let log = career.world.phone.actionLog
            if log.isEmpty { Text("Os resultados das suas ações ficam registrados aqui depois que o aviso some.").font(.subheadline).foregroundStyle(.secondary) }
            ForEach(log.prefix(10)) { entry in
                VStack(alignment: .leading, spacing: 2) {
                    Text(entry.text).font(.subheadline)
                    Text("T\(entry.season) · dia \(entry.matchDay + 1)" + (entry.appID.flatMap(PhoneApp.init(rawValue:)).map { " · \($0.title)" } ?? ""))
                        .font(.caption2).foregroundStyle(.secondary)
                }
            }
        }
        .accessibilityIdentifier("action-history")
    }
}

// MARK: - Sistema do celular

/// Tema, vibração, papel de parede, ordem dos apps e relato de problema.
struct FootballSystemSettingsPanel: View {
    @Binding var career: FootballCareer

    private var preferences: Binding<PhonePreferences> {
        Binding(get: { career.world.phone.preferences }, set: { career.world.phone.preferences = $0 })
    }

    private var appVersion: String { Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "—" }
    private var appBuild: String { Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "—" }

    var body: some View {
        FactoryPanel(title: "Sistema do celular", systemImage: "iphone") {
            Picker("Tema", selection: Binding(get: { preferences.wrappedValue.themeChoice },
                                              set: { preferences.wrappedValue.theme = $0 == .system ? nil : $0 })) {
                ForEach(PhoneThemeChoice.allCases) { choice in Text(choice.title).tag(choice) }
            }
            .pickerStyle(.segmented)
            .accessibilityIdentifier("settings-theme")
            Toggle("Vibração", isOn: Binding(get: { preferences.wrappedValue.hapticsOn },
                                             set: { preferences.wrappedValue.hapticsEnabled = $0 ? nil : false }))
                .font(.subheadline)
                .accessibilityIdentifier("settings-haptics")
            Toggle("Sons", isOn: Binding(get: { preferences.wrappedValue.soundsOn },
                                         set: { preferences.wrappedValue.soundEnabled = $0 ? nil : false }))
                .font(.subheadline)
                .accessibilityIdentifier("settings-sounds")
            Picker("Foco", selection: Binding(get: { preferences.wrappedValue.focusMode },
                                              set: { preferences.wrappedValue.focus = $0 == .none ? nil : $0 })) {
                ForEach(PhoneFocusMode.allCases) { mode in Text(mode.title).tag(mode) }
            }
            .pickerStyle(.menu)
            .accessibilityIdentifier("settings-focus")
            Text(preferences.wrappedValue.focusMode.summary + " Avisos urgentes, como a coletiva, passam sempre.")
                .font(.caption).foregroundStyle(.secondary)
            Divider()
            Text("Papel de parede").font(.subheadline.weight(.semibold))
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 78), spacing: 12)], alignment: .leading, spacing: 12) {
                ForEach(PhoneWallpaperStyle.allCases) { style in swatch(style) }
            }
            Divider()
            Text("Tela inicial").font(.subheadline.weight(.semibold))
            Text("Segure um ícone na tela inicial para trocar os apps de lugar ou criar pastas.")
                .font(.caption).foregroundStyle(.secondary)
            Button("Restaurar a ordem dos apps") {
                preferences.wrappedValue.homeOrder = nil
                preferences.wrappedValue.homeFolders = nil
            }
                .buttonStyle(FootballSecondaryButtonStyle())
                .disabled(preferences.wrappedValue.homeOrder == nil && preferences.wrappedValue.homeFolders == nil)
                .accessibilityIdentifier("settings-reset-order")
            Divider()
            Button("Restaurar padrões do celular") {
                var value = preferences.wrappedValue
                value.wallpaper = nil
                value.theme = nil
                value.hapticsEnabled = nil
                value.soundEnabled = nil
                value.focus = nil
                value.homeOrder = nil
                value.homeFolders = nil
                preferences.wrappedValue = value
            }
            .buttonStyle(FootballSecondaryButtonStyle())
            .accessibilityIdentifier("settings-reset-phone")
            Divider()
            Text("Relatar um problema").font(.subheadline.weight(.semibold))
            Text("Envia um resumo curto: versão, ponto da carreira e as últimas ações. Escreva abaixo dele o que aconteceu.")
                .font(.caption).foregroundStyle(.secondary)
            ShareLink(item: career.supportReport(version: appVersion, build: appBuild),
                      subject: Text("Relato do Manager de Futebol")) {
                Label("Compartilhar o resumo", systemImage: "square.and.arrow.up")
            }
            .accessibilityIdentifier("settings-report-problem")
        }
    }

    private func swatch(_ style: PhoneWallpaperStyle) -> some View {
        let selected = preferences.wrappedValue.wallpaperStyle == style
        return Button {
            preferences.wrappedValue.wallpaper = style == .club ? nil : style
        } label: {
            VStack(spacing: 6) {
                PhoneWallpaper(team: career.selectedClub, moment: .morning, style: style)
                    .frame(width: 64, height: 96)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(selected ? FootballTheme.accent : Color.primary.opacity(0.15), lineWidth: selected ? 3 : 1)
                    }
                    .accessibilityHidden(true)
                Text(style.title).font(.caption2.weight(selected ? .bold : .regular)).foregroundStyle(.primary)
                    .lineLimit(1).minimumScaleFactor(0.8)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Papel de parede \(style.title)" + (selected ? ", escolhido" : ""))
        .accessibilityIdentifier("settings-wallpaper-\(style.rawValue)")
    }
}

/// Reabre as boas-vindas e o roteiro da primeira carreira. Não apaga nada: clube, caixa, elenco e calendário seguem como estão.
/// `onReplayIntro` deve abrir um `FootballOnboardingView` (em FootballModesView, com um fullScreenCover).
struct FootballOnboardingReplayPanel: View {
    @Binding var career: FootballCareer
    let onReplayIntro: () -> Void

    var body: some View {
        FactoryPanel(title: "Boas-vindas e roteiro", systemImage: "sparkles") {
            Text("Rever a apresentação do jogo e o roteiro da primeira partida. Nada da carreira é apagado.")
                .font(.caption).foregroundStyle(.secondary)
            Button("Rever boas-vindas e roteiro") {
                career.replayOnboardingAndGuide()
                onReplayIntro()
            }
            .buttonStyle(FootballSecondaryButtonStyle())
            .disabled(career.liveMatch != nil)
            .accessibilityIdentifier("settings-replay-onboarding")
            if career.liveMatch != nil {
                Text("Disponível quando a partida em andamento terminar.").font(.caption).foregroundStyle(.secondary)
            }
        }
    }
}
