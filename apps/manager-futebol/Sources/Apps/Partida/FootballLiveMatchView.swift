import SwiftUI

/// Partida ao vivo, minuto a minuto: relógio com velocidades, narração, tática, números e mapa do jogo.
struct FootballLiveMatchView: View {
    enum LiveSection: String, CaseIterable, Identifiable {
        case feed = "Lances", tactics = "Tática", stats = "Números", pitch = "Campo"

        var id: String { rawValue }
    }

    @Binding var career: FootballCareer
    let staticPreview: Bool
    let onClose: () -> Void

    @State private var running = false
    @State private var speed = 1
    @State private var section: LiveSection = .feed
    @State private var tickTask: Task<Void, Never>?
    @State private var showSubstitutions = false
    @State private var didStart = false
    @State private var finishing = false
    @State private var showsFirstRunToast = false
    @State private var quickFeedback = 0
    @State private var keyMoments: KeyMomentMode = .brief
    @State private var pitchExpanded = false
    /// O movimento do campo mora aqui para o relógio esperar cada jogada terminar antes do próximo minuto.
    @State private var pitchEngine = PitchEngine()
    @AppStorage("football.liveViewMode") private var viewModeRaw = LiveViewMode.narration.rawValue

    /// Como acompanhar a partida: texto (padrão) ou o campo animado.
    enum LiveViewMode: String, CaseIterable, Identifiable {
        case narration = "Narração", watch = "Ver jogo"

        var id: String { rawValue }
    }

    private var viewMode: LiveViewMode {
        if staticPreview {
            let screen = FactoryCapture.screen
            return screen == "match-narration" || screen == "match-final" ? .narration : .watch
        }
        return LiveViewMode(rawValue: viewModeRaw) ?? .narration
    }
    @State private var impactPreview: MatchImpact?
    /// Aviso curto de gol em outro jogo que mexe perto de você na tabela.
    @State private var goalNotice: LiveGoalNotice?
    @State private var noticeMinute = 0
    @State private var noticeTask: Task<Void, Never>?
    /// Motivo da última pausa automática (pênalti, expulsão ou lesão do seu time). Some quando o relógio volta ou o jogo avança.
    @State private var autoPauseNote: LiveStopReason?

    /// O que o relógio faz quando sai gol, pênalti ou lesão.
    enum KeyMomentMode: String, CaseIterable, Identifiable {
        case off = "Direto", brief = "Breve", pause = "Pausar"

        var id: String { rawValue }
    }

    private var live: LiveMatchState? { career.liveMatch }
    /// Vitória confirmada no apito final: vira verdadeiro uma vez e dispara a vibração de sucesso (ANI-02).
    private var winAtFullTime: Bool {
        guard let live, live.sim.finished else { return false }
        return live.userIsHome ? live.homeGoals > live.awayGoals : live.awayGoals > live.homeGoals
    }

    private var tickNanoseconds: UInt64 {
        if FactoryCapture.isUITesting { return 10_000_000 }
        switch speed {
        case 4: return 45_000_000
        case 2: return 120_000_000
        default: return 280_000_000
        }
    }

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var userTeamID: Int? { career.selectedClubID }

    /// A pilha da partida e as vibrações; as reações ao relógio ficam em `body`, para o compilador não engasgar com a cadeia inteira.
    private var matchStack: some View {
        NavigationStack {
            ScrollView {
                if let live {
                    VStack(alignment: .leading, spacing: 16) {
                        scoreboard(live)
                        if showsFirstRunToast, career.firstCareerGuideStep == .liveMatch {
                            FirstCareerGuideToast(step: .liveMatch) {
                                withAnimation { showsFirstRunToast = false }
                            }
                        }
                        if career.firstCareerGuideStep == .liveMatch {
                            FirstCareerGuideCard(step: .liveMatch, onContinue: nil,
                                                 onSkip: { career.skipFirstCareerGuide() })
                        }
                        // O cartão de fim de jogo sobe e aparece com mola; com "reduzir movimento", aparece sem animação (ANI-02).
                        Group {
                            if live.sim.finished {
                                fullTimePanel(live).transition(.move(edge: .bottom).combined(with: .opacity))
                            }
                        }
                        .animation(reduceMotion ? nil : .spring(duration: 0.45, bounce: 0.15), value: live.sim.finished)
                        viewModePicker
                        if viewMode == .watch {
                            watchPanel(live)
                        } else {
                            narrationCard(live)
                        }
                        controls(live)
                        // Abaixo dos controles: aparece quando pode falar (intervalo), sem empurrar os botões da partida de lugar.
                        if career.canHoldHalftimeTalk { FootballHalftimeTalkPanel(career: $career, locked: staticPreview) }
                        if !live.sim.finished { quickActions(live) }
                                        Picker("Seção", selection: $section) {
                            ForEach(LiveSection.allCases) { item in Text(item.rawValue).tag(item) }
                        }
                        .pickerStyle(.segmented)
                        .accessibilityIdentifier("live-section")
                        switch section {
                        case .feed: feedPanel(live)
                        case .tactics: FootballLiveTacticsPanel(career: $career, locked: staticPreview) { showSubstitutions = true }
                        case .stats: statsPanel(live)
                        case .pitch: pitchPanel(live)
                        }
                        othersPanel(live)
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .frame(maxWidth: 780)
                    .frame(maxWidth: .infinity)
                }
            }
            .background(FactoryColor.canvas.ignoresSafeArea())
            .overlay(alignment: .top) { goalNoticeBanner }
            .navigationTitle(live.flatMap { title(for: $0) } ?? "Partida")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if !staticPreview, let live, !live.sim.finished {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Sair") {
                            stopClock()
                            onClose()
                        }
                        .accessibilityHint("A partida fica salva neste minuto")
                    }
                }
            }
        }
        .footballHaptic(.impact(weight: .heavy), trigger: live?.homeGoals ?? 0)
        .footballHaptic(.selection, trigger: quickFeedback)
        .footballHaptic(.warning, trigger: live?.sim.events.filter { $0.kind == .redCard }.count ?? 0)
        .footballHaptic(.success, trigger: winAtFullTime)
        .footballHaptic(.impact(weight: .light), trigger: goalNotice?.id)
    }

    var body: some View {
        sheetsAndLifecycle
    }

    private var soundWatchers: some View {
        matchStack
            .onChange(of: live?.sim.minute ?? 0) { _, minute in
                showGoalNotices(upTo: minute)
                if minute == 45 { playSound(.whistle) }
            }
            .onChange(of: live?.sim.events.count ?? 0) { old, new in
                if new > old, let event = live?.sim.events.last { playEventSound(event) }
            }
            .onChange(of: totalGoals) { old, new in
                if new > old { playSound(.goal) }
            }
            .onChange(of: matchFinished) { _, finished in
                if finished {
                    FootballSounds.stopAmbience()
                    playSound(.whistleFinal)
                }
            }
            .onChange(of: running) { _, isRunning in
                if isRunning, (live?.sim.minute ?? 0) <= 1 { playSound(.kickoff) }
                updateAmbience(running: isRunning)
            }
    }

    private var sheetsAndLifecycle: some View {
        soundWatchers
            .sheet(isPresented: $showSubstitutions) {
                FootballSubstitutionSheet(career: $career, outgoingID: nil)
            }
            .onAppear(perform: onAppearStart)
            .onDisappear {
                tickTask?.cancel()
                FootballSounds.stopAmbience()
            }
    }

    private var totalGoals: Int {
        (live?.homeGoals ?? 0) + (live?.awayGoals ?? 0)
    }

    private var matchFinished: Bool {
        live?.sim.finished ?? false
    }

    private func onAppearStart() {
        start()
        let atLiveStep: Bool = career.firstCareerGuideStep == .liveMatch
        let previewCapture: Bool = FactoryCapture.screen == "first-run-live"
        if atLiveStep && (!staticPreview || previewCapture) {
            withAnimation { showsFirstRunToast = true }
        }
    }

    private func title(for live: LiveMatchState) -> String? {
        career.fixtures.first { $0.id == live.fixtureID }?.title
    }

    // MARK: - Placar

    private func scoreboard(_ live: LiveMatchState) -> some View {
        let sim = live.sim
        return VStack(spacing: 12) {
            MatchupHeader(home: FootballSeason.team(sim.home.teamID), away: FootballSeason.team(sim.away.teamID),
                          homeScore: sim.home.goals, awayScore: sim.away.goals, crestSize: 54)
                .accessibilityIdentifier("live-scoreboard")
            HStack(spacing: 8) {
                Circle().fill(running ? Color.red : Color.secondary).frame(width: 8, height: 8)
                Text(clockText(sim))
                    .font(.headline.monospacedDigit())
                    .contentTransition(.numericText())
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 6)
            .background(Color.primary.opacity(0.06), in: Capsule())
            .accessibilityIdentifier("live-clock")
            ProgressView(value: Double(min(sim.minute, sim.inExtraTime || sim.wentToExtraTime ? 120 : sim.regulationEnd)),
                         total: Double(sim.inExtraTime || sim.wentToExtraTime ? 120 : sim.regulationEnd))
                .tint(FootballTheme.accent)
            momentumBar(sim)
        }
        .padding(18)
        .background(FactoryColor.card, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private func clockText(_ sim: MatchSimulation) -> String {
        if sim.finished { return "Fim de jogo" }
        if sim.minute == 45 && !running { return "Intervalo · 45′" }
        if sim.inExtraTime || sim.wentToExtraTime { return sim.minute > 90 ? "Prorrogação · \(sim.minute)′" : "\(sim.minute)′" }
        if sim.minute > 90 { return "Acréscimos · 90+\(sim.minute - 90)′" }
        return "\(sim.minute)′"
    }

    private func momentumBar(_ sim: MatchSimulation) -> some View {
        let recent = sim.momentum.suffix(10)
        let value = recent.isEmpty ? 0 : Double(recent.reduce(0, +)) / Double(recent.count)
        let share = min(1, max(0, 0.5 + value / 200))
        let homeColor = FootballSeason.team(sim.home.teamID)?.primaryColor ?? FootballTheme.accent
        let awayColor = FootballSeason.team(sim.away.teamID)?.primaryColor ?? .gray
        return VStack(spacing: 4) {
            GeometryReader { proxy in
                HStack(spacing: 2) {
                    Capsule().fill(homeColor).frame(width: max(6, (proxy.size.width - 2) * share))
                    Capsule().fill(awayColor)
                }
            }
            .frame(height: 6)
            Text("Pressão nos últimos minutos").font(.caption2).foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Pressão recente: \(Int(share * 100))% para o mandante")
    }

    // MARK: - Controles

    private func controls(_ live: LiveMatchState) -> some View {
        VStack(spacing: 10) {
            if !live.sim.finished {
                HStack(spacing: 10) {
                    Button(action: toggleClock) {
                        Label(running ? "Pausar" : (live.sim.minute == 0 ? "Começar" : "Continuar"),
                              systemImage: running ? "pause.fill" : "play.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(staticPreview)
                    .accessibilityIdentifier("live-toggle")
                    Picker("Velocidade", selection: $speed) {
                        Text("1×").tag(1)
                        Text("2×").tag(2)
                        Text("4×").tag(4)
                    }
                    .pickerStyle(.segmented)
                    .frame(maxWidth: 150)
                    .accessibilityIdentifier("live-speed")
                }
                // Abaixo da fileira do relógio: o botão Continuar fica no mesmo lugar. A linha só existe quando a pausa foi automática.
                if let autoPauseNote {
                    Label(autoPauseNote.label, systemImage: "pause.circle")
                        .font(.caption.weight(.medium))
                        .foregroundStyle(.secondary)
                        .accessibilityIdentifier("live-auto-pause-note")
                }
                HStack(spacing: 10) {
                    Button { advance(minutes: 5) } label: {
                        Label("+5 min", systemImage: "goforward.5").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .disabled(staticPreview)
                    Button { showSubstitutions = true } label: {
                        Label("Trocar \(live.substitutionsUsed)/\(LiveMatchState.maxSubstitutions)", systemImage: "arrow.left.arrow.right")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .disabled(staticPreview || live.substitutionsUsed >= LiveMatchState.maxSubstitutions)
                    .accessibilityIdentifier("live-substitutions")
                    Button(action: skipToEnd) {
                        Label("Ao final", systemImage: "forward.end.fill").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .disabled(staticPreview)
                    .accessibilityIdentifier("live-skip")
                }
                .font(.subheadline.weight(.semibold))
                // "Trocar (0/5)" quebrava em duas linhas e ficava maior que os botões vizinhos.
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                // Ajuste raro: um menu pequeno no lugar de uma terceira fileira de controles.
                HStack {
                    Menu {
                        Picker("Lances-chave", selection: $keyMoments) {
                            ForEach(KeyMomentMode.allCases) { Text($0.rawValue).tag($0) }
                        }
                    } label: {
                        Label("Lances-chave: \(keyMoments.rawValue)", systemImage: "sparkles")
                            .font(.caption.weight(.semibold))
                    }
                    .accessibilityIdentifier("live-key-moments")
                    Spacer()
                }
                if live.sim.minute == 45 && !running {
                    Label("Intervalo: converse com o time abaixo, troque jogadores e ajuste a tática antes do 2º tempo.", systemImage: "person.2.wave.2.fill")
                        .font(.caption.weight(.medium)).foregroundStyle(FootballTheme.accent)
                }
            }
        }
    }

    // MARK: - Narração e campo

    private var viewModePicker: some View {
        Picker("Acompanhar", selection: Binding(get: { viewMode }, set: { viewModeRaw = $0.rawValue })) {
            ForEach(LiveViewMode.allCases) { mode in
                Label(mode.rawValue, systemImage: mode == .narration ? "text.bubble.fill" : "sportscourt.fill").tag(mode)
            }
        }
        .pickerStyle(.segmented)
        .disabled(staticPreview)
        .accessibilityIdentifier("live-view-mode")
    }

    private func watchPanel(_ live: LiveMatchState) -> some View {
        VStack(alignment: .trailing, spacing: 6) {
            FootballLivePitchView(live: live, career: career, running: running, speed: speed, height: pitchExpanded ? 340 : 230,
                                  phase: pitchPhase(live), engine: pitchEngine)
            Button {
                withAnimation(.snappy) { pitchExpanded.toggle() }
            } label: {
                Label(pitchExpanded ? "Reduzir" : "Ampliar", systemImage: pitchExpanded ? "arrow.down.right.and.arrow.up.left" : "arrow.up.left.and.arrow.down.right")
                    .font(.caption.weight(.semibold))
            }
            .buttonStyle(FootballSecondaryButtonStyle())
            .accessibilityIdentifier("live-pitch-expand")
            sponsorStrip(live)
        }
    }

    /// O clima do jogo e quem paga o clube, com o lugar onde a marca aparece: as placas do campo usam estas marcas.
    @ViewBuilder
    private func sponsorStrip(_ live: LiveMatchState) -> some View {
        let sponsors = career.visibleSponsors
        let weather = career.fixtures.first(where: { $0.id == live.fixtureID }).map { career.weather(for: $0) } ?? MatchWeather.clear
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                HStack(spacing: 6) {
                    Image(systemName: weather.symbol).font(.caption2)
                    Text(weather.title).font(.caption2.weight(.semibold))
                }
                .padding(.horizontal, 10).padding(.vertical, 5)
                .background(Color.primary.opacity(0.07), in: Capsule())
                .accessibilityIdentifier("live-weather")
                ForEach(sponsors) { sponsor in
                    HStack(spacing: 6) {
                        Circle()
                            .fill(Color(hue: Double(FootballCareer.brandHue(of: sponsor.name)) / 360, saturation: 0.78, brightness: 0.92))
                            .frame(width: 8, height: 8)
                        Text("\(sponsor.role) · \(sponsor.name)").font(.caption2.weight(.semibold))
                    }
                    .padding(.horizontal, 10).padding(.vertical, 5)
                    .background(Color.primary.opacity(0.07), in: Capsule())
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Clima: \(weather.title)." + (sponsors.isEmpty ? "" : " Patrocinadores: " + sponsors.map { "\($0.role), \($0.name)" }.joined(separator: "; ")))
        .accessibilityIdentifier("live-sponsors")
    }

    /// Texto grande com o lance do momento e os anteriores, como um narrador de rádio.
    private func narrationCard(_ live: LiveMatchState) -> some View {
        let recent = Array(live.sim.events.filter { $0.kind != .tactic }.suffix(3).reversed())
        return FactoryPanel(title: "Narração", systemImage: "mic.fill") {
            if recent.isEmpty {
                Text("A bola vai rolar…").font(.title3.weight(.semibold))
            }
            ForEach(Array(recent.enumerated()), id: \.offset) { position, event in
                HStack(alignment: .firstTextBaseline, spacing: 10) {
                    Text(event.minuteLabel)
                        .font((position == 0 ? Font.title3 : Font.subheadline).weight(.heavy).monospacedDigit())
                        .foregroundStyle(event.kind == .goal ? FootballTheme.accent : .secondary)
                        .frame(width: 66, alignment: .trailing)
                    Text(event.text)
                        .font(position == 0 ? Font.title3.weight(.semibold) : Font.subheadline)
                        .foregroundStyle(position == 0 ? Color.primary : Color.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .accessibilityElement(children: .combine)
            }
        }
        .accessibilityIdentifier("live-narration")
    }

    // MARK: - Ações rápidas

    private func quickActions(_ live: LiveMatchState) -> some View {
        let side = live.userSide
        let active = QuickTacticPreset.allCases.first { $0.isActive(on: side) }
        return FactoryPanel(title: "Ações rápidas", systemImage: "bolt.circle.fill") {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(QuickTacticPreset.allCases) { preset in
                        let selected = preset == active
                        Button {
                            if career.liveApplyPreset(preset) { quickFeedback += 1 }
                        } label: {
                            Label(preset.title, systemImage: preset.systemImage)
                                .font(.subheadline.weight(.semibold))
                                .padding(.horizontal, 12)
                                .padding(.vertical, 9)
                                .foregroundStyle(selected ? Color.white : Color.primary)
                                .background(selected ? FootballTheme.accent : Color.primary.opacity(0.08), in: Capsule())
                        }
                        .buttonStyle(.plain)
                        .disabled(staticPreview)
                        .accessibilityIdentifier("quick-preset-\(preset.rawValue)")
                        .accessibilityAddTraits(selected ? .isSelected : [])
                    }
                }
            }
            Text(active?.summary ?? "Plano personalizado. Escolha um atalho para trocar tudo de uma vez.")
                .font(.caption).foregroundStyle(.secondary)
            if career.tacticalPlan(.a) != nil || career.tacticalPlan(.b) != nil {
                HStack(spacing: 8) {
                    ForEach(PlanSlot.allCases) { slot in
                        Button {
                            if career.liveApplyTacticalPlan(slot).applied { quickFeedback += 1 }
                        } label: {
                            Label(slot.title, systemImage: "square.on.square").font(.subheadline.weight(.semibold)).frame(maxWidth: .infinity)
                        }
                        .buttonStyle(FootballSecondaryButtonStyle())
                        .disabled(staticPreview || career.tacticalPlan(slot) == nil)
                        .accessibilityIdentifier("quick-plan-\(slot.rawValue)")
                    }
                }
            }
            HStack(spacing: 8) {
                ForEach(QuickSubstitutionKind.allCases) { kind in
                    let plan = career.liveQuickSubstitutionPlan(kind)
                    Button {
                        if career.liveQuickSubstitute(kind) { quickFeedback += 1 }
                    } label: {
                        VStack(spacing: 3) {
                            Image(systemName: kind.systemImage)
                            Text(kind.title).font(.caption.weight(.semibold)).multilineTextAlignment(.center)
                            Text(quickSubLabel(plan))
                                .font(.caption2).foregroundStyle(.secondary).lineLimit(1)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .disabled(staticPreview || plan == nil)
                    .accessibilityIdentifier("quick-sub-\(kind.rawValue)")
                }
            }
        }
        .accessibilityIdentifier("live-quick-actions")
    }

    private func quickSubLabel(_ plan: (out: FootballPlayer, incoming: FootballPlayer)?) -> String {
        guard let plan else { return "Indisponível" }
        let outName = plan.out.name.split(separator: " ").last.map(String.init) ?? plan.out.name
        let inName = plan.incoming.name.split(separator: " ").last.map(String.init) ?? plan.incoming.name
        return "\(outName) → \(inName)"
    }

    private func fullTimePanel(_ live: LiveMatchState) -> some View {
        let userGoals = live.userIsHome ? live.homeGoals : live.awayGoals
        let rivalGoals = live.userIsHome ? live.awayGoals : live.homeGoals
        let result: FootballResult = userGoals > rivalGoals ? .win : (userGoals == rivalGoals ? .draw : .loss)
        let scorers = live.events.compactMap { event -> Bool? in
            guard event.kind == .goal, let teamID = event.teamID else { return nil }
            return teamID == live.userSide.teamID
        }
        let tier = FootballVictory.tier(VictoryContext(goalsFor: userGoals, goalsAgainst: rivalGoals, cameFromBehind: FootballVictory.wasBehind(scorers: scorers), isClassic: live.sim.isDerby, decidesTitle: career.decidesTitle(fixtureID: live.fixtureID)))
        let headline = FootballHeadline.make(club: FootballSeason.teamName(live.userSide.teamID),
                                             opponent: FootballSeason.teamName(live.userIsHome ? live.sim.away.teamID : live.sim.home.teamID),
                                             userGoals: userGoals, rivalGoals: rivalGoals, isDerby: live.sim.isDerby,
                                             cameFromBehind: userGoals > rivalGoals && FootballVictory.wasBehind(scorers: scorers),
                                             isCup: career.fixtures.first(where: { $0.id == live.fixtureID })?.competition.isCup == true,
                                             seed: live.fixtureID)
        return VStack(alignment: .leading, spacing: 12) {
            resultBanner(result, penalties: live.sim.needsShootout, margin: userGoals - rivalGoals, tier: tier, headline: headline)
            if career.canRevealShootout {
                Button { career.revealLiveShootout() } label: { Label("Ver os pênaltis", systemImage: "scope").frame(maxWidth: .infinity) }
                    .buttonStyle(.borderedProminent)
                    .accessibilityIdentifier("live-shootout")
            }
            // A ação principal fica logo abaixo do resultado: o resumo e a repercussão vêm depois.
            Button {
                finishing = true
                stopClock()
                _ = career.finishMatchDay()
                onClose()
            } label: {
                Label("Concluir rodada", systemImage: "checkmark.circle.fill")
            }
            .buttonStyle(FactoryPrimaryButtonStyle())
            .disabled(staticPreview || finishing)
            .accessibilityIdentifier("live-finish")
            if let digest = career.fullTimeDigest() { FootballFullTimeCard(digest: digest) }
            if let impactPreview { MatchImpactCard(impact: impactPreview, hypeTitle: hypeTitle(for: impactPreview)) }
        }
        .task {
            // O fechamento do dia roda numa cópia e fora da thread principal: o botão de concluir aparece na hora.
            guard impactPreview == nil else { return }
            let snapshot = career
            impactPreview = await Task.detached(priority: .userInitiated) { snapshot.previewMatchImpact() }.value
        }
    }

    private func hypeTitle(for impact: MatchImpact) -> String {
        var copy = career
        copy.clubHype = impact.hypeAfter
        return copy.hypeTitle
    }

    private func resultBanner(_ result: FootballResult, penalties: Bool, margin: Int = 0, tier: VictoryTier? = nil, headline: String? = nil) -> some View {
        // Sem tier (chamada antiga), a goleada continua sendo a margem de três gols, como antes.
        let victory = tier ?? (margin >= 3 ? VictoryTier.goleada : .regular)
        let text: String
        let tint: Color
        switch result {
        case .win:
            switch victory {
            case .goleada: text = "Goleada! Que atuação, professor."
            case .big: text = "Vitória grande! Três pontos que pesam."
            case .regular: text = "Vitória! Três pontos para a conta."
            }
            tint = victory == .goleada ? Color(red: 0.05, green: 0.55, blue: 0.25) : .green
        case .draw:
            text = penalties ? "Empate no tempo regulamentar: a decisão vai aos pênaltis." : "Empate. Um ponto na tabela."
            tint = .gray
        case .loss:
            text = "Derrota. Hora de rever o plano."
            tint = .red
        }
        // Rótulo da faixa (ANI-03): só na vitória grande e na goleada.
        let label: String? = result == .win && victory != .regular ? victory.headline : nil
        return HStack(alignment: .top, spacing: 10) {
            Image(systemName: result == .win ? "star.fill" : (result == .draw ? "equal.circle.fill" : "xmark.circle.fill"))
                .font(.title3)
                .accessibilityHidden(true)
                .modifier(FootballIconPulse(active: result == .win, classic: career.world.phone.preferences.rhythmMode == .classic))
            VStack(alignment: .leading, spacing: 4) {
                if let label {
                    Text(label).font(.caption2.weight(.heavy)).opacity(0.85)
                }
                // A manchete abre o cartão; a frase de sempre vira o apoio.
                if let headline { Text(headline).font(.title3.weight(.bold)).fixedSize(horizontal: false, vertical: true) }
                Text(text).font(headline == nil ? .headline : .subheadline).opacity(headline == nil ? 1 : 0.85)
            }
        }
            .foregroundStyle(.white)
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                // Mesma ideia da virada de temporada: a cor do resultado escurece até quase preto.
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(LinearGradient(colors: [tint, tint.opacity(0.72), Color.black.opacity(0.9)], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .overlay { FootballShineBand(active: result == .win) }
                    .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
            }
            .overlay {
                if result == .win && !staticPreview && !FactoryCapture.isUITesting {
                    FootballCelebrationBurst(count: victory == .goleada ? 64 : (victory == .big ? 48 : 34), rhythm: career.world.phone.preferences.rhythmMode)
                }
            }
    }

    // MARK: - Lance a lance

    private func feedPanel(_ live: LiveMatchState) -> some View {
        let events = live.sim.events
        return FactoryPanel(title: "Lance a lance", systemImage: "text.bubble.fill") {
            if events.isEmpty {
                Text("A bola vai rolar…").font(.subheadline).foregroundStyle(.secondary)
            }
            ForEach(Array(Array(events.enumerated()).suffix(60).reversed()), id: \.offset) { _, event in
                MatchEventRow(event: event)
            }
        }
        .accessibilityIdentifier("live-feed")
    }

    // MARK: - Números

    private func statsPanel(_ live: LiveMatchState) -> some View {
        let sim = live.sim
        let homeColor = FootballSeason.team(sim.home.teamID)?.primaryColor ?? FootballTheme.accent
        let awayColor = FootballSeason.team(sim.away.teamID)?.primaryColor ?? .gray
        let possession = sim.minute > 0 ? Int((sim.home.possessionAccumulator / Double(sim.minute) * 100).rounded()) : 50
        return FactoryPanel(title: "Estatísticas ao vivo", systemImage: "chart.bar.fill") {
            StatComparisonRow(title: "Posse de bola", home: Double(possession), away: Double(100 - possession),
                              homeText: "\(possession)%", awayText: "\(100 - possession)%", homeColor: homeColor, awayColor: awayColor)
            statRow("Finalizações", sim.home.shots, sim.away.shots, homeColor, awayColor)
            statRow("No alvo", sim.home.shotsOnTarget, sim.away.shotsOnTarget, homeColor, awayColor)
            StatComparisonRow(title: "Gols esperados (xG)", home: sim.home.expectedGoals, away: sim.away.expectedGoals,
                              homeText: FootballFormat.expectedGoals(sim.home.expectedGoals),
                              awayText: FootballFormat.expectedGoals(sim.away.expectedGoals), homeColor: homeColor, awayColor: awayColor)
            statRow("Escanteios", sim.home.corners, sim.away.corners, homeColor, awayColor)
            statRow("Faltas", sim.home.fouls, sim.away.fouls, homeColor, awayColor)
            statRow("Cartões amarelos", sim.home.yellowCards, sim.away.yellowCards, homeColor, awayColor)
            if sim.home.redCards + sim.away.redCards > 0 {
                statRow("Cartões vermelhos", sim.home.redCards, sim.away.redCards, homeColor, awayColor)
            }
            Divider()
            Text("Seus atletas em campo").font(.caption.weight(.heavy)).foregroundStyle(.secondary)
            ForEach(live.userSide.onPitch, id: \.self) { id in
                if let player = career.player(id) {
                    HStack(spacing: 10) {
                        Text(player.position.rawValue).font(.caption2.weight(.bold)).frame(width: 26)
                        Text(player.name).font(.subheadline).lineLimit(1)
                        Spacer()
                        let condition = Int(live.userSide.matchCondition[id] ?? Double(player.condition))
                        Text("\(condition)%").font(.caption.weight(.bold).monospacedDigit())
                            .foregroundStyle(ConditionBar.color(for: condition))
                    }
                }
            }
        }
    }

    private func statRow(_ title: String, _ home: Int, _ away: Int, _ homeColor: Color, _ awayColor: Color) -> some View {
        StatComparisonRow(title: title, home: Double(home), away: Double(away), homeText: "\(home)", awayText: "\(away)",
                          homeColor: homeColor, awayColor: awayColor)
    }

    // MARK: - Campo

    private func pitchPanel(_ live: LiveMatchState) -> some View {
        FactoryPanel(title: "Mapa de finalizações", systemImage: "scope") {
            VStack(alignment: .leading, spacing: 6) {
                Label("Ambiente da partida", systemImage: "figure.soccer")
                    .font(.caption.weight(.heavy))
                    .foregroundStyle(FootballTheme.accent)
                Image(matchSceneName(live))
                    .resizable()
                    .interpolation(.high)
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 170)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .accessibilityLabel("Ilustração do estádio durante a partida")
            }
            FootballShotMap(sim: live.sim)
            Text("Cada bolinha é uma finalização; as maiores têm mais chance de gol. O anel marca os gols.")
                .font(.caption).foregroundStyle(.secondary)
            Divider()
            Text("Mapa de calor do seu time").font(.caption.weight(.heavy)).foregroundStyle(.secondary)
            FootballHeatMap(heat: teamHeat(live.userSide), color: career.selectedClub?.primaryColor ?? FootballTheme.accent)
        }
    }

    /// Copa vai para a transmissão, rodadas ímpares à noite e as demais de dia.
    private func matchSceneName(_ live: LiveMatchState) -> String {
        if career.fixtures.first(where: { $0.id == live.fixtureID })?.competition.isCup == true { return "MatchSceneTv" }
        return live.matchDay % 2 == 1 ? "MatchSceneNoite" : "MatchSceneDia"
    }

    private func teamHeat(_ side: MatchSideState) -> [Int] {
        var total = [Int](repeating: 0, count: MatchSideState.heatColumns * MatchSideState.heatRows)
        for (_, cells) in side.heat {
            for (index, value) in cells.enumerated() where index < total.count { total[index] += value }
        }
        return total
    }

    // MARK: - Outros jogos

    @ViewBuilder
    private func othersPanel(_ live: LiveMatchState) -> some View {
        let games = career.liveRoundGames(live)
        if !games.isEmpty {
            FactoryPanel(title: live.sim.finished ? "Rodada completa" : "Outros jogos da rodada", systemImage: "list.bullet.rectangle") {
                if isLeagueMatch(live), let position = career.liveUserTablePosition(live) { positionLine(position) }
                ForEach(games) { game in
                    HStack(spacing: 8) {
                        Image(systemName: "star.fill").font(.caption2).foregroundStyle(FootballTheme.gold)
                            .opacity(game.isRelevant ? 1 : 0)
                            .accessibilityHidden(true)
                        Text(FootballSeason.team(game.homeID)?.shortName ?? "—").font(.caption.weight(.bold)).frame(width: 40, alignment: .trailing)
                        Text("\(game.homeScore) – \(game.awayScore)").font(.subheadline.weight(.heavy).monospacedDigit()).frame(width: 60)
                        Text(FootballSeason.team(game.awayID)?.shortName ?? "—").font(.caption.weight(.bold)).frame(width: 40, alignment: .leading)
                        Spacer()
                        Text(game.competitionName).font(.caption2).foregroundStyle(.secondary)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("\(FootballSeason.teamName(game.homeID)) \(game.homeScore) a \(game.awayScore) \(FootballSeason.teamName(game.awayID))" + (game.isRelevant ? ", perto do seu clube na tabela" : ""))
                }
                if games.contains(where: \.isRelevant) {
                    Text("A estrela marca jogos de clubes perto do seu na tabela.").font(.caption2).foregroundStyle(.secondary)
                }
            }
            .accessibilityIdentifier("live-others")
        }
    }

    /// A posição provisória só faz sentido em rodada de liga.
    private func isLeagueMatch(_ live: LiveMatchState) -> Bool {
        career.fixtures.first(where: { $0.id == live.fixtureID })?.competition.division != nil
    }

    private func positionLine(_ position: LiveTablePosition) -> some View {
        let change = position.change
        let trend = change > 0 ? "subiu \(change)" : (change < 0 ? "caiu \(-change)" : "sem mudança")
        return Label("Tabela agora: \(position.now)º (\(trend) desde o início da rodada)",
                     systemImage: change > 0 ? "arrow.up.right" : (change < 0 ? "arrow.down.right" : "equal"))
            .font(.caption.weight(.semibold))
            .foregroundStyle(change > 0 ? Color.green : (change < 0 ? Color.red : Color.secondary))
            .accessibilityIdentifier("live-table-position")
    }

    // MARK: - Aviso de gol em outro jogo

    @ViewBuilder
    private var goalNoticeBanner: some View {
        if let notice = goalNotice {
            HStack(spacing: 10) {
                Image(systemName: "soccerball").foregroundStyle(FootballTheme.gold)
                VStack(alignment: .leading, spacing: 1) {
                    Text("GOL EM OUTRO JOGO").font(.caption2.weight(.heavy)).tracking(1).foregroundStyle(.white.opacity(0.75))
                    Text(notice.text).font(.footnote.weight(.semibold)).foregroundStyle(.white).lineLimit(2)
                }
                Spacer(minLength: 0)
            }
            .padding(.horizontal, 14).padding(.vertical, 10)
            .background(Color.black.opacity(0.88), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .padding(.horizontal, 16).padding(.top, 6)
            .transition(.move(edge: .top).combined(with: .opacity))
            .accessibilityElement(children: .combine)
            .accessibilityIdentifier("live-other-goal")
        }
    }

    /// Efeito do lance recém-narrado: trave, defesa e finalização perdida, escanteio (cobrança) e cartão.
    private func playEventSound(_ event: MatchEvent) {
        switch event.kind {
        case .woodwork: playSound(.post)
        case .save: playSound(.nearMiss)
        case .chance where (event.xg ?? 0) >= 0.2: playSound(.nearMiss)
        case .corner, .penaltyAwarded: playSound(.kick)
        case .redCard, .yellowCard: playSound(.whistle)
        default: break
        }
    }

    /// Torcida de fundo só com a bola rolando e a opção "Sons" ligada.
    private func updateAmbience(running isRunning: Bool) {
        FootballSounds.enabled = career.world.phone.preferences.soundsOn
        if isRunning, viewMode == .watch { FootballSounds.startAmbience() } else { FootballSounds.stopAmbience() }
    }

    /// Toca o efeito se a opção "Sons" está ligada e o arquivo existe no app.
    private func playSound(_ cue: FootballSoundCue) {
        FootballSounds.enabled = career.world.phone.preferences.soundsOn
        FootballSounds.play(cue)
    }

    /// Mostra o gol mais recente de um jogo que importa para a tabela; saltos de relógio mostram só o último.
    private func showGoalNotices(upTo minute: Int) {
        guard let live else { return }
        let previous = noticeMinute
        noticeMinute = max(noticeMinute, minute)
        let notices = career.liveGoalNotices(live, after: previous, upTo: minute)
        guard let latest = notices.last(where: \.isRelevant) else { return }
        withAnimation(reduceMotion ? nil : .spring(response: 0.35, dampingFraction: 0.8)) { goalNotice = latest }
        noticeTask?.cancel()
        noticeTask = Task { @MainActor in
            try? await Task.sleep(nanoseconds: 4_500_000_000)
            if !Task.isCancelled { withAnimation(reduceMotion ? nil : .easeOut(duration: 0.3)) { goalNotice = nil } }
        }
    }

    // MARK: - Relógio

    private func start() {
        guard !didStart else { return }
        didStart = true
        noticeMinute = career.liveMatch?.sim.minute ?? 0
        guard career.liveMatch != nil else {
            onClose()
            return
        }
        if staticPreview {
            switch FactoryCapture.screen {
            case "match-final":
                career.liveAdvance(minutes: 200)
            case "match-halftime", "halftime-talk":
                career.liveAdvance(to: 45)
            case "match-goal":
                career.liveAdvance(to: 5)
                while let sim = career.liveMatch?.sim, !sim.finished, sim.minute < 90 {
                    career.liveAdvance(minutes: 1)
                    if career.liveMatch?.sim.events.last(where: { $0.kind == .goal })?.minute == career.liveMatch?.sim.minute { break }
                }
            default:
                career.liveAdvance(to: 38)
            }
            return
        }
        // Partida retomada fica pausada; partida nova começa sozinha.
        if (career.liveMatch?.sim.minute ?? 0) == 0 { startClock() }
    }

    private func toggleClock() {
        if running { stopClock() } else { startClock() }
    }

    private func stopClock() {
        running = false
        tickTask?.cancel()
    }

    /// Intervalo e apito final param o campo: a bola não rola enquanto o jogo está parado.
    private func pitchPhase(_ live: LiveMatchState) -> PitchPhase {
        if live.sim.finished { return live.sim.needsShootout && live.sim.events.contains { $0.kind == .penalties } ? .live : .fullTime }
        if live.sim.minute == 45, !running, live.sim.events.contains(where: { $0.kind == .halfTime }) { return .halftime }
        return .live
    }

    /// No modo "Ver jogo", segura o relógio até o gol, a defesa ou a falta narrados terminarem no campo.
    @MainActor private func waitForPitch() async {
        guard viewMode == .watch, !staticPreview, !FactoryCapture.isUITesting else { return }
        var waited = 0.0
        while !Task.isCancelled, waited < 20 {
            let count = career.liveMatch?.sim.events.count ?? 0
            guard pitchEngine.isAnimating, pitchEngine.isShowingPlay(eventCount: count) else { return }
            try? await Task.sleep(nanoseconds: 100_000_000)
            waited += 0.1
        }
    }

    /// Espera o próximo minuto. Vendo o jogo, o relógio anda pelo próprio campo: cada minuto vale `FootballPitchPacing.secondsPerMinute`
    /// segundos de jogo e as jogadas da súmula seguram o relógio. A 2× e 4× o campo corre mais rápido e os minutos acompanham.
    /// Com o campo fora da tela (rolou a página) vale o mesmo ritmo em tempo real; narração e testes de interface seguem o ritmo curto de leitura.
    @MainActor private func waitForNextMinute() async {
        let fallback = UInt64(FootballPitchPacing.realSecondsPerMinute(speed: speed) * 1_000_000_000)
        // Narração (sem campo) e testes de interface seguem o ritmo curto de leitura de antes.
        if FactoryCapture.isUITesting || staticPreview || viewMode != .watch {
            try? await Task.sleep(nanoseconds: tickNanoseconds)
            await waitForPitch()
            return
        }
        var idle = 0.0
        while !Task.isCancelled {
            let count = career.liveMatch?.sim.events.count ?? 0
            if pitchEngine.isAnimating {
                idle = 0
                if pitchEngine.consumeMinute(seconds: FootballPitchPacing.secondsPerMinute, eventCount: count) { return }
            } else {
                idle += 0.05
                if idle >= 0.4 {
                    try? await Task.sleep(nanoseconds: fallback)
                    return
                }
            }
            try? await Task.sleep(nanoseconds: 50_000_000)
        }
    }

    private func startClock() {
        tickTask?.cancel()
        guard !staticPreview, career.liveMatch?.sim.finished == false else { return }
        // Retomar o relógio apaga o motivo da pausa anterior.
        autoPauseNote = nil
        running = true
        tickTask = Task { @MainActor in
            while !Task.isCancelled {
                await waitForNextMinute()
                if Task.isCancelled { return }
                guard career.liveMatch?.sim.finished == false else {
                    running = false
                    return
                }
                let reds = career.liveMatch?.sim.events.filter { $0.kind == .redCard }.count ?? 0
                let keyBefore = keyMomentCount(career.liveMatch)
                let minuteBefore = career.liveMatch?.sim.minute ?? 0
                career.liveAdvance(minutes: 1)
                let after = career.liveMatch
                if after?.sim.finished == true {
                    running = false
                    return
                }
                // Pausa automática no intervalo e a cada expulsão para o treinador reagir; a expulsão deixa o motivo na tela.
                let redCards = after?.sim.events.filter { $0.kind == .redCard } ?? []
                if redCards.count > reds {
                    // Testes de interface não ganham a linha de motivo, para o layout dos botões não mudar.
                    if !FactoryCapture.isUITesting { autoPauseNote = .redCard(teamID: redCards.last?.teamID) }
                    running = false
                    return
                }
                if after?.sim.minute == 45 {
                    running = false
                    return
                }
                // Pênalti e lesão do seu time pedem decisão agora, como a expulsão: o relógio para em qualquer modo.
                // UI tests e capturas seguem sem essa pausa para a partida terminar sozinha.
                if !FactoryCapture.isUITesting, FactoryCapture.screen == nil,
                   let reason = FootballLiveAssist.stopReason(events: after?.sim.events ?? [], after: minuteBefore,
                                                              userTeamID: career.selectedClubID) {
                    autoPauseNote = reason
                    running = false
                    return
                }
                // Gol, pênalti e lesão: pausa total ou uma respirada para o lance render.
                if keyMoments != .off, keyMomentCount(after) > keyBefore {
                    if keyMoments == .pause {
                        running = false
                        return
                    }
                    if !FactoryCapture.isUITesting { try? await Task.sleep(nanoseconds: UInt64(1_300_000_000 / Double(max(1, speed)))) }
                }
            }
        }
    }

    private func keyMomentCount(_ live: LiveMatchState?) -> Int {
        live?.sim.events.filter { $0.kind == .goal || $0.kind == .penaltyAwarded || $0.kind == .injury }.count ?? 0
    }

    private func advance(minutes: Int) {
        stopClock()
        autoPauseNote = nil
        career.liveAdvance(minutes: minutes)
    }

    private func skipToEnd() {
        stopClock()
        autoPauseNote = nil
        career.liveAdvance(minutes: 200)
    }
}

// MARK: - Tática ao vivo

struct FootballLiveTacticsPanel: View {
    @Binding var career: FootballCareer
    let locked: Bool
    let onSubstitutions: () -> Void

    private var userSide: MatchSideState? { career.liveMatch?.userSide }

    /// Troca sugerida para quem está com condição abaixo de 40 (só leitura; fora da prévia estática).
    private var suggestion: LiveSubstitutionSuggestion? {
        guard !locked, let live = career.liveMatch else { return nil }
        return FootballLiveAssist.substitutionSuggestion(for: live, players: career.playersByID())
    }

    var body: some View {
        if let side = userSide {
            VStack(alignment: .leading, spacing: 16) {
                FactoryPanel(title: "Plano de jogo", systemImage: "point.topleft.down.to.point.bottomright.curvepath") {
                    if let opponentStyle = career.predictedOpponentStyle {
                        Label("Auxiliar sugere: \(FootballPlayStyle.bestAnswer(to: opponentStyle).rawValue)", systemImage: "lightbulb.fill")
                            .font(.caption.weight(.semibold)).foregroundStyle(FootballTheme.accent)
                    }
                    Picker("Formação", selection: Binding(get: { side.formation }, set: { career.liveSetFormation($0) })) {
                        ForEach(FootballFormation.allCases) { Text($0.rawValue).tag($0) }
                    }
                    .pickerStyle(.segmented)
                    .disabled(locked)
                    HStack {
                        Text("Estilo").font(.subheadline.weight(.semibold))
                        Spacer()
                        Picker("Estilo", selection: Binding(get: { side.style }, set: { career.liveSetStyle($0) })) {
                            ForEach(FootballPlayStyle.allCases) { Text($0.rawValue).tag($0) }
                        }
                        .pickerStyle(.menu)
                        .disabled(locked)
                        .accessibilityIdentifier("live-style-picker")
                    }
                    Text(side.style.summary).font(.caption).foregroundStyle(.secondary)
                }
                FactoryPanel(title: "Instruções", systemImage: "slider.horizontal.3") {
                    levelPicker("Altura da linha", TeamInstructions.lineHeightTitles, side.instructions.lineHeight) { $0.lineHeight = $1 }
                    levelPicker("Ritmo", TeamInstructions.tempoTitles, side.instructions.tempo) { $0.tempo = $1 }
                    levelPicker("Largura", TeamInstructions.widthTitles, side.instructions.width) { $0.width = $1 }
                    levelPicker("Pressão", TeamInstructions.pressingTitles, side.instructions.pressing) { $0.pressing = $1 }
                    Toggle("Fazer cera", isOn: Binding(
                        get: { side.instructions.timeWasting },
                        set: { value in
                            var instructions = side.instructions
                            instructions.timeWasting = value
                            career.liveSetInstructions(instructions)
                        }
                    ))
                    .font(.subheadline)
                    .disabled(locked)
                    Text("Linha alta e pressão forte cansam mais e geram mais faltas. Cera protege o placar, mas entrega a bola.")
                        .font(.caption).foregroundStyle(.secondary)
                }
                FactoryPanel(title: "Funções e marcação", systemImage: "person.crop.rectangle.stack.fill") {
                    ForEach(side.onPitch, id: \.self) { id in
                        if let player = career.player(id), player.position != .goalkeeper {
                            HStack {
                                Text(player.name).font(.subheadline).lineLimit(1)
                                Spacer()
                                Picker("Função", selection: Binding(
                                    get: { side.roles[id] ?? .balanced },
                                    set: { career.liveSetRole(playerID: id, role: $0) }
                                )) {
                                    ForEach(PlayerRole.options(for: player.detail)) { Text($0.title).tag($0) }
                                }
                                .pickerStyle(.menu)
                                .disabled(locked)
                            }
                        }
                    }
                    HStack {
                        Text("Marcação individual").font(.subheadline.weight(.semibold))
                        Spacer()
                        Picker("Marcar", selection: Binding(
                            get: { side.markTargetID },
                            set: { career.liveSetMarking(targetID: $0) }
                        )) {
                            Text("Ninguém").tag(Int?.none)
                            ForEach(career.liveRivalOnPitch.filter { $0.position != .goalkeeper }) { rival in
                                Text(rival.name).tag(Int?.some(rival.id))
                            }
                        }
                        .pickerStyle(.menu)
                        .disabled(locked)
                    }
                }
                // Linha discreta, só quando há sugestão: não aparece nos outros casos e não mexe nos botões acima.
                if let found = suggestion, let out = career.player(found.outID), let incoming = career.player(found.incomingID) {
                    Button {
                        _ = career.substitute(outgoingID: found.outID, incomingID: found.incomingID)
                    } label: {
                        Label("Sugestão: sai \(out.lastName), entra \(incoming.lastName) · \(found.reason)", systemImage: "battery.25percent")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(FootballTheme.accent)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .buttonStyle(.plain)
                    .accessibilityIdentifier("live-sub-suggestion")
                }
                Button(action: onSubstitutions) {
                    Label("Substituições (\(side.substitutionsUsed)/\(LiveMatchState.maxSubstitutions))", systemImage: "arrow.left.arrow.right")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(FootballSecondaryButtonStyle())
                .disabled(locked || side.substitutionsUsed >= LiveMatchState.maxSubstitutions)
            }
        }
    }

    private func levelPicker(_ title: String, _ names: [String], _ current: Level3,
                             _ update: @escaping (inout TeamInstructions, Level3) -> Void) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            Picker(title, selection: Binding(
                get: { current },
                set: { value in
                    var instructions = career.liveMatch?.userSide.instructions ?? TeamInstructions()
                    update(&instructions, value)
                    career.liveSetInstructions(instructions)
                }
            )) {
                ForEach(Level3.allCases) { level in Text(names[level.rawValue]).tag(level) }
            }
            .pickerStyle(.segmented)
            .disabled(locked)
        }
    }
}

// MARK: - Mapas

struct FootballShotMap: View {
    let sim: MatchSimulation

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            ZStack {
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(LinearGradient(colors: [FootballTheme.pitchTop, FootballTheme.pitchBottom], startPoint: .top, endPoint: .bottom))
                ShotMapMarkings().stroke(Color.white.opacity(0.35), lineWidth: 1.2).padding(8)
                ForEach(Array(sim.events.enumerated()), id: \.offset) { _, event in
                    if let x = event.x, let y = event.y, event.kind == .goal || event.kind == .chance || event.kind == .save {
                        let isHome = event.teamID == sim.home.teamID
                        let color = FootballSeason.team(event.teamID ?? -1)?.primaryColor ?? .white
                        let radius = 5 + CGFloat(min(0.6, event.xg ?? 0.1)) * 18
                        let px = 8 + (size.width - 16) * CGFloat(y)
                        // Mandante ataca para cima, visitante para baixo.
                        let distance = CGFloat(x) * (size.height - 16) / 2
                        let py = isHome ? 8 + distance : size.height - 8 - distance
                        Circle()
                            .fill(color.opacity(event.kind == .goal ? 1 : 0.7))
                            .overlay(Circle().stroke(event.kind == .goal ? Color.white : Color.clear, lineWidth: 2.5))
                            .frame(width: radius * 2, height: radius * 2)
                            .position(x: px, y: py)
                    }
                }
            }
        }
        .frame(height: 300)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Mapa de finalizações da partida")
    }
}

private struct ShotMapMarkings: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.addRect(rect)
        path.move(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        let radius = min(rect.width, rect.height) * 0.1
        path.addEllipse(in: CGRect(x: rect.midX - radius, y: rect.midY - radius, width: radius * 2, height: radius * 2))
        let boxWidth = rect.width * 0.55
        let boxHeight = rect.height * 0.16
        path.addRect(CGRect(x: rect.midX - boxWidth / 2, y: rect.minY, width: boxWidth, height: boxHeight))
        path.addRect(CGRect(x: rect.midX - boxWidth / 2, y: rect.maxY - boxHeight, width: boxWidth, height: boxHeight))
        return path
    }
}

struct FootballHeatMap: View {
    let heat: [Int]
    let color: Color

    var body: some View {
        let columns = MatchSideState.heatColumns
        let rows = MatchSideState.heatRows
        let peak = Double(max(1, heat.max() ?? 1))
        VStack(spacing: 2) {
            ForEach(0..<rows, id: \.self) { row in
                HStack(spacing: 2) {
                    ForEach(0..<columns, id: \.self) { column in
                        let index = row * columns + column
                        let value = index < heat.count ? Double(heat[index]) / peak : 0
                        RoundedRectangle(cornerRadius: 6, style: .continuous)
                            .fill(color.opacity(0.12 + 0.88 * value))
                            .frame(height: 44)
                    }
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Mapa de calor do time")
    }
}

// MARK: - Substituições

struct FootballSubstitutionSheet: View {
    @Binding var career: FootballCareer
    @State private var outgoingID: Int?
    @Environment(\.dismiss) private var dismiss

    init(career: Binding<FootballCareer>, outgoingID: Int?) {
        _career = career
        _outgoingID = State(initialValue: outgoingID)
    }

    private var pitchIDs: [Int] { career.liveMatch?.userSide.onPitch ?? career.startingXI }

    private var benchPlayers: [FootballPlayer] {
        if let side = career.liveMatch?.userSide { return side.bench.compactMap { career.player($0) } }
        return career.clubRoster.filter { !career.startingXI.contains($0.id) && !$0.isYouth }
    }

    var body: some View {
        NavigationStack {
            List {
                if let live = career.liveMatch {
                    Section {
                        Text("Trocas: \(live.substitutionsUsed)/\(LiveMatchState.maxSubstitutions) · paradas: \(live.substitutionStops)/\(LiveMatchState.maxSubstitutionStops). O intervalo não conta como parada.")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                }
                if let outgoingID, let outgoing = career.player(outgoingID) {
                    Section("Sai") {
                        PlayerRow(player: outgoing, isStarter: true)
                        Button("Escolher outro titular") { self.outgoingID = nil }.font(.subheadline)
                    }
                    let same = benchPlayers.filter { $0.position == outgoing.position }
                    let others = benchPlayers.filter { $0.position != outgoing.position }
                    Section("Entra · \(outgoing.position.title.lowercased())") {
                        if same.isEmpty { Text("Nenhum reserva desta posição.").font(.subheadline).foregroundStyle(.secondary) }
                        ForEach(same) { player in incomingButton(player, replacing: outgoing) }
                    }
                    if !others.isEmpty {
                        Section("Improvisar outra posição") {
                            ForEach(others) { player in incomingButton(player, replacing: outgoing) }
                        }
                    }
                } else {
                    Section("Quem sai?") {
                        ForEach(pitchIDs.compactMap { career.player($0) }) { player in
                            Button { outgoingID = player.id } label: { PlayerRow(player: player, isStarter: true) }
                                .buttonStyle(.plain)
                                .accessibilityIdentifier("sub-out-\(player.id)")
                        }
                    }
                }
            }
            .navigationTitle(career.liveMatch == nil ? "Trocar titular" : "Substituição")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Fechar") { dismiss() } } }
        }
        .tint(FootballTheme.accent)
    }

    private func incomingButton(_ player: FootballPlayer, replacing outgoing: FootballPlayer) -> some View {
        let allowed = career.canSubstitute(outgoingID: outgoing.id, incomingID: player.id)
        return Button {
            if career.substitute(outgoingID: outgoing.id, incomingID: player.id) { dismiss() }
        } label: {
            PlayerRow(player: player)
        }
        .buttonStyle(.plain)
        .disabled(!allowed)
        .opacity(allowed ? 1 : 0.45)
        .accessibilityIdentifier("sub-in-\(player.id)")
    }
}

// MARK: - Resumo de temporada

struct FootballSeasonSummaryView: View {
    let record: SeasonRecord
    let career: FootballCareer
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    if let champion = FootballSeason.team(record.championID) {
                        VStack(spacing: 10) {
                            Image(systemName: "trophy.fill").font(.system(size: 44)).foregroundStyle(FootballTheme.gold)
                                .modifier(FootballIconPulse(active: record.championID == record.clubID, classic: career.world.phone.preferences.rhythmMode == .classic))
                            ClubCrest(team: champion, size: 64)
                            Text("\(champion.name) é campeão da Série A na temporada \(record.season)")
                                .font(.title3.bold()).multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .overlay {
                            if (record.championID == record.clubID || record.promoted) && !FactoryCapture.isUITesting {
                                FootballCelebrationBurst(count: 70, rhythm: career.world.phone.preferences.rhythmMode)
                            }
                        }
                    }
                    FactoryPanel(title: "Sua campanha", systemImage: "chart.line.uptrend.xyaxis") {
                        summaryRow("Posição final", "\(record.position)º · \(record.points) pts")
                        summaryRow("Divisão", record.division.name)
                        summaryRow("Meta da diretoria", FootballCareer.objectiveText(target: record.target, division: record.division))
                        Label(record.objectiveMet ? "Meta cumprida" : "Meta não cumprida",
                              systemImage: record.objectiveMet ? "checkmark.seal.fill" : "xmark.seal.fill")
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(record.objectiveMet ? .green : .red)
                        summaryRow("Copa Nacional", record.cupResult)
                        summaryRow("Premiação recebida", FootballFormat.money(record.prizeMoney))
                        if record.promoted {
                            Label("Acesso à Série A conquistado!", systemImage: "arrow.up.circle.fill")
                                .font(.subheadline.weight(.bold)).foregroundStyle(.green)
                        } else if record.relegated {
                            Label("Rebaixado para a Série B.", systemImage: "arrow.down.circle.fill")
                                .font(.subheadline.weight(.bold)).foregroundStyle(.red)
                        }
                        if record.reputationChange != 0 {
                            summaryRow("Reputação", (record.reputationChange > 0 ? "+" : "") + "\(record.reputationChange)")
                        }
                    }
                    FactoryPanel(title: "Destaques", systemImage: "star.fill") {
                        summaryRow("Artilheiro da liga", "\(record.topScorerName) · \(record.topScorerGoals) gols")
                        summaryRow("Aposentadorias no elenco", "\(record.retiredPlayers)")
                        summaryRow("Promessas da base", "\(record.youthPromoted)")
                        Text("Na pré-temporada todos os atletas envelheceram um ano: jovens evoluem e veteranos perdem rendimento.")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                    if record.wasFired {
                        FactoryPanel(title: "Diretoria", systemImage: "person.fill.xmark") {
                            Text("A diretoria decidiu encerrar seu ciclo. Escolha um novo clube no painel para continuar a carreira.")
                                .font(.subheadline)
                        }
                    }
                    Button { dismiss() } label: {
                        Label("Começar temporada \(record.season + 1)", systemImage: "arrow.right.circle.fill")
                    }
                    .buttonStyle(FactoryPrimaryButtonStyle())
                    .accessibilityIdentifier("summary-continue")
                }
                .padding(20)
            }
            .background(FactoryColor.canvas.ignoresSafeArea())
            .navigationTitle("Fim da temporada")
            .navigationBarTitleDisplayMode(.inline)
        }
        .tint(FootballTheme.accent)
    }

    private func summaryRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).font(.subheadline).foregroundStyle(.secondary)
            Spacer()
            Text(value).font(.subheadline.weight(.semibold)).multilineTextAlignment(.trailing)
        }
    }
}

// MARK: - Repercussão do jogo

/// Nota do time, torcida, bilheteria, camisas e reputação depois do apito final.
struct MatchImpactCard: View {
    let impact: MatchImpact
    let hypeTitle: String

    var body: some View {
        FactoryPanel(title: "Repercussão do jogo", systemImage: "megaphone.fill") {
            HStack(alignment: .firstTextBaseline) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(impact.verdict).font(.headline)
                    if !hypeTitle.isEmpty { Text(hypeTitle).font(.caption.weight(.semibold)).foregroundStyle(FootballTheme.accent) }
                }
                Spacer()
                VStack(spacing: 0) {
                    Text(String(format: "%.1f", impact.teamGrade)).font(.title.weight(.heavy).monospacedDigit())
                    Text("nota do time").font(.caption2).foregroundStyle(.secondary)
                }
            }
            ForEach(impact.highlights, id: \.self) { line in
                Label(line, systemImage: "sparkle").font(.subheadline)
            }
            Divider()
            impactRow("Embalo da torcida", "\(impact.hypeChange >= 0 ? "+" : "")\(impact.hypeChange) → \(impact.hypeAfter)/100", impact.hypeChange)
            impactRow("Humor da torcida", signed(impact.fanMoodChange), impact.fanMoodChange)
            if impact.newFans > 0 { impactRow("Novos torcedores", "+\(impact.newFans)", 1) }
            if impact.gateRevenue > 0 {
                impactRow("Bilheteria", "\(FootballFormat.money(impact.gateRevenue)) · \(impact.attendance) pagantes", 1)
                if impact.crowdBonusPercent > 0 { impactRow("Bônus do embalo no público", "+\(impact.crowdBonusPercent)%", 1) }
            }
            if impact.shirtsSold > 0 { impactRow("Camisas vendidas", "\(impact.shirtsSold) · \(FootballFormat.money(impact.shirtRevenue))", 1) }
            if impact.reputationChange != 0 { impactRow("Reputação", signed(impact.reputationChange), impact.reputationChange) }
            if impact.boardChange != 0 { impactRow("Confiança da diretoria", signed(impact.boardChange), impact.boardChange) }
        }
        .accessibilityIdentifier("match-impact")
    }

    private func signed(_ value: Int) -> String { value > 0 ? "+\(value)" : "\(value)" }

    private func impactRow(_ title: String, _ value: String, _ trend: Int) -> some View {
        HStack {
            Text(title).font(.subheadline).foregroundStyle(.secondary)
            Spacer()
            Text(value).font(.subheadline.weight(.semibold).monospacedDigit())
                .foregroundStyle(trend > 0 ? Color.green : (trend < 0 ? Color.red : Color.primary))
        }
    }
}
