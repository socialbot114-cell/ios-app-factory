import SwiftUI

/// Mostra a introdução uma única vez por instalação; UI tests e capturas de tela nunca passam por ela.
enum FootballOnboardingGate {
    static let key = "football.onboarding.seen.v1"

    static var shouldShow: Bool {
        if FactoryCapture.isUITesting || FactoryCapture.screen != nil { return false }
        return !UserDefaults.standard.bool(forKey: key)
    }

    static func markSeen() {
        UserDefaults.standard.set(true, forKey: key)
    }
}

/// Introdução em cinco páginas antes da primeira proposta: o clima do jogo, o celular, o ritmo dos dias,
/// as decisões entre temporadas e a escolha da dificuldade.
struct FootballOnboardingView: View {
    @Binding var career: FootballCareer
    let onFinish: () -> Void
    /// Reexibição a partir da Opções da abertura: só as páginas de história.
    let replay: Bool

    @State private var page: Int
    @State private var shown: Set<Int> = []
    @State private var drift = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private struct Row: Identifiable {
        let symbol: String
        let title: String
        let detail: String
        var id: String { title }
    }

    private struct Page {
        let symbol: String
        let title: String
        let body: String
        let rows: [Row]
    }

    private let pages: [Page] = [
        Page(symbol: "soccerball", title: "Seja bem-vindo, professor",
             body: "Você é o treinador. A diretoria cobra resultado, a torcida pressiona e cada dia de jogo muda a história do clube.",
             rows: []),
        Page(symbol: "iphone.gen3", title: "O FutOS é o seu centro de comando",
             body: "Tudo acontece no seu celular, app por app.",
             rows: [Row(symbol: "person.3.fill", title: "Tática", detail: "Escalação, formação e treinos."),
                    Row(symbol: "trophy.fill", title: "Liga", detail: "Tabela, artilharia e rodadas."),
                    Row(symbol: "arrow.left.arrow.right", title: "Transfer", detail: "Contratos, empréstimos e mercado."),
                    Row(symbol: "bubble.left.and.bubble.right.fill", title: "Contatos", detail: "Família, comissão e jogadores falam com você.")]),
        Page(symbol: "calendar", title: "Um dia de cada vez",
             body: "O calendário só anda quando você decide. Nada passa de uma vez.",
             rows: [Row(symbol: "figure.run", title: "Treino e preparação", detail: "Prepare o time antes de entrar em campo."),
                    Row(symbol: "sportscourt.fill", title: "Partida ao vivo", detail: "Pause, substitua e mude a tática."),
                    Row(symbol: "person.2.wave.2.fill", title: "Intervalo", detail: "A conversa de vestiário muda o segundo tempo.")]),
        Page(symbol: "sun.horizon.fill", title: "Entre as temporadas, decisões",
             body: "Quando o campeonato acaba, o ritmo muda: uma etapa por vez, sem pular nenhuma.",
             rows: [Row(symbol: "crown.fill", title: "Craque eterno", detail: "Você começa a carreira com uma lenda e ganha outra a cada temporada. Cada uma joga o ano inteiro com você."),
                    Row(symbol: "beach.umbrella.fill", title: "Férias e pré-temporada", detail: "Descanso ou ritmo? Cada escolha tem preço."),
                    Row(symbol: "building.2.fill", title: "Patrocinador", detail: "Segurança ou risco na camisa do clube.")]),
        Page(symbol: "gauge.with.dots.needle.67percent", title: "Escolha o seu desafio",
             body: "Você pode mudar isso depois em Ajustes.", rows: []),
    ]

    /// Sem `startPage`, reabre na página salva: o app pode ter fechado no meio da introdução. A reexibição (`replay`) começa na história.
    init(career: Binding<FootballCareer>, startPage: Int? = nil, replay: Bool = false, onFinish: @escaping () -> Void) {
        _career = career
        _page = State(initialValue: startPage.map(FootballOnboardingMemory.clamp) ?? (replay ? 0 : FootballOnboardingMemory.savedPage(in: .standard)))
        self.onFinish = onFinish
        self.replay = replay
    }

    /// Última página mostrada. Na reexibição, a da história; a escolha de desafio não volta, porque grava direto na carreira.
    private var lastPage: Int { replay ? pages.count - 2 : pages.count - 1 }
    private var isLast: Bool { page == lastPage }
    /// Reabrir pelos Ajustes com carreira em andamento não escolhe um clube: só volta ao jogo.
    private var finishTitle: String { career.selectedClubID == nil ? "Escolher meu clube" : "Voltar ao jogo" }

    var body: some View {
        VStack(spacing: 0) {
                HStack {
                    if page > 0 {
                        Button("Voltar") { withAnimation(.easeInOut(duration: 0.35)) { page -= 1 } }
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white.opacity(0.75))
                            .accessibilityIdentifier("onboarding-back")
                    }
                    Spacer()
                    if !isLast {
                        Button("Pular") { page = lastPage }
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(.white.opacity(0.75))
                            .accessibilityIdentifier("onboarding-skip")
                    }
                }
                .frame(height: 36)
                .padding(.horizontal, 22)
                TabView(selection: $page) {
                    ForEach(0...lastPage, id: \.self) { index in
                        pageView(index).tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                dots
                Button {
                    if isLast {
                        remember(0)
                        onFinish()
                    } else {
                        withAnimation(.easeInOut(duration: 0.35)) { page += 1 }
                    }
                } label: {
                    Label(isLast ? (replay ? "Fechar" : finishTitle) : "Continuar", systemImage: isLast ? (replay ? "checkmark" : "flag.checkered") : "arrow.right")
                }
                .buttonStyle(FactoryPrimaryButtonStyle())
                .padding(.horizontal, 22)
                .frame(maxWidth: 520)
                .padding(.top, 14)
                .padding(.bottom, 20)
                .accessibilityIdentifier("onboarding-continue")
        }
        .background { FootballBackdrop(drift: drift, imageOpacity: 0.5, zoom: 1.14, topShade: 0.35, glow: 0.18) }
        .preferredColorScheme(.dark)
        .footballHaptic(.selection, trigger: page)
        .onAppear {
            shown.insert(page)
            if !reduceMotion { drift = true }
        }
        .onChange(of: page) { _, newPage in
            shown.insert(newPage)
            remember(newPage)
        }
        .accessibilityIdentifier("onboarding")
    }

    /// Guarda a página atual para reabrir nela. Capturas e UI tests não gravam nada.
    private func remember(_ value: Int) {
        guard !FactoryCapture.isUITesting, FactoryCapture.screen == nil else { return }
        FootballOnboardingMemory.save(value, in: .standard)
    }

    private var dots: some View {
        HStack(spacing: 8) {
            ForEach(0...lastPage, id: \.self) { index in
                Capsule()
                    .fill(index == page ? FootballTheme.gold : Color.white.opacity(0.3))
                    .frame(width: index == page ? 26 : 8, height: 8)
                    .animation(.spring(response: 0.35, dampingFraction: 0.75), value: page)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Página \(page + 1) de \(lastPage + 1)")
    }

    // MARK: Páginas

    private func pageView(_ index: Int) -> some View {
        let content = pages[index]
        let visible = shown.contains(index)
        // O conteúdo ocupa pelo menos a altura da tela: páginas curtas ficam centralizadas e a da dificuldade ainda rola.
        return GeometryReader { proxy in ScrollView {
            VStack(spacing: 18) {
                Spacer(minLength: 24)
                Image(systemName: content.symbol)
                    .font(.system(size: 52))
                    .foregroundStyle(FootballTheme.gold)
                    .shadow(color: FootballTheme.gold.opacity(0.5), radius: 20)
                    .symbolEffect(.bounce, value: page == index)
                    .scaleEffect(visible ? 1 : 0.6)
                    .opacity(visible ? 1 : 0)
                    .animation(.spring(response: 0.55, dampingFraction: 0.6), value: visible)
                Text(content.title)
                    .font(.system(size: 26, weight: .black, design: .rounded))
                    .minimumScaleFactor(0.8)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityAddTraits(.isHeader)
                    .opacity(visible ? 1 : 0)
                    .offset(y: visible ? 0 : 12)
                    .animation(.easeOut(duration: 0.5).delay(0.1), value: visible)
                Text(content.body)
                    .font(.callout)
                    .foregroundStyle(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .opacity(visible ? 1 : 0)
                    .offset(y: visible ? 0 : 12)
                    .animation(.easeOut(duration: 0.5).delay(0.2), value: visible)
                VStack(spacing: 10) {
                    ForEach(Array(content.rows.enumerated()), id: \.element.id) { offset, row in
                        HStack(spacing: 14) {
                            Image(systemName: row.symbol).font(.title3).foregroundStyle(FootballTheme.gold).frame(width: 34)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(row.title).font(.headline).foregroundStyle(.white)
                                Text(row.detail).font(.caption).foregroundStyle(.white.opacity(0.7))
                            }
                            Spacer(minLength: 0)
                        }
                        .padding(14)
                        .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .opacity(visible ? 1 : 0)
                        .offset(y: visible ? 0 : 16)
                        .animation(.spring(response: 0.5, dampingFraction: 0.8).delay(0.3 + Double(offset) * 0.12), value: visible)
                    }
                    if index == pages.count - 1 { difficultyPicker(visible: visible) }
                }
                Spacer(minLength: 24)
            }
            .padding(.horizontal, 24)
            .frame(maxWidth: 520)
            .frame(minHeight: proxy.size.height)
            .frame(maxWidth: .infinity)
        }
        .scrollBounceBehavior(.basedOnSize)
        }
    }

    private func difficultyPicker(visible: Bool) -> some View {
        VStack(spacing: 10) {
            ForEach(Array(Difficulty.allCases.enumerated()), id: \.element.id) { offset, level in
                let selected = career.difficulty == level
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                        // Carreira já começada (rever pelos Ajustes): a troca respeita o desafio e entra no histórico.
                        if career.selectedClubID == nil { career.difficulty = level } else { career.changeDifficulty(to: level) }
                    }
                } label: {
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 3) {
                            Text(level.title).font(.headline)
                            Text(level.summary).font(.caption).foregroundStyle(.white.opacity(0.75)).multilineTextAlignment(.leading)
                            Text(level.whatChanges).font(.caption2.weight(.semibold)).foregroundStyle(FootballTheme.gold).multilineTextAlignment(.leading)
                        }
                        Spacer(minLength: 0)
                        Image(systemName: selected ? "checkmark.circle.fill" : "circle")
                            .font(.title3)
                            .foregroundStyle(selected ? FootballTheme.gold : Color.white.opacity(0.4))
                    }
                    .foregroundStyle(.white)
                    .padding(14)
                    .background(selected ? FootballTheme.gold.opacity(0.18) : Color.white.opacity(0.08),
                                in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(selected ? FootballTheme.gold : Color.white.opacity(0.1), lineWidth: selected ? 2 : 1)
                    }
                    .scaleEffect(selected ? 1.02 : 1)
                }
                .buttonStyle(.plain)
                .disabled(career.selectedClubID != nil && !career.canChangeDifficulty)
                .opacity(visible ? 1 : 0)
                .offset(y: visible ? 0 : 16)
                .animation(.spring(response: 0.5, dampingFraction: 0.8).delay(0.3 + Double(offset) * 0.12), value: visible)
                .accessibilityAddTraits(selected ? .isSelected : [])
                .accessibilityIdentifier("onboarding-difficulty-\(level.rawValue)")
            }
            if let reason = career.difficultyLockReason {
                Text(reason).font(.caption).foregroundStyle(.white.opacity(0.75)).multilineTextAlignment(.center)
            }
        }
    }
}
