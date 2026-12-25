import Foundation

// MARK: - Progresso do ritual entre temporadas (item 19)

/// Onde o ritual de virada está: "etapa 3 de 8", fração concluída e a próxima etapa que o fluxo vai mostrar.
struct FootballOffseasonProgress: Equatable {
    /// Etapa atual.
    let step: OffseasonStep
    /// Etapas que o fluxo real não mostra agora (ex.: "Craque eterno" sem pacote pendente).
    let skipped: Set<OffseasonStep>

    /// Quantas etapas o enum tem (8).
    static var total: Int { OffseasonStep.allCases.count }

    /// Posição da etapa atual, de 1 a `total`.
    var number: Int { step.rawValue + 1 }

    /// Texto da posição: "etapa 3 de 8".
    var label: String { "etapa \(number) de \(Self.total)" }

    /// Fração de progresso contando a etapa atual: etapa n de N vale n/N (1.0 na última).
    var fraction: Double { Double(number) / Double(Self.total) }

    var title: String { step.title }

    /// Próxima etapa que o fluxo vai mostrar; nil na última.
    var nextStep: OffseasonStep? {
        OffseasonStep.allCases.first { $0.rawValue > step.rawValue && !skipped.contains($0) }
    }

    /// Nome da próxima etapa, se houver.
    var nextTitle: String? { nextStep?.title }

    var isLast: Bool { nextStep == nil }

    init(step: OffseasonStep, skipped: Set<OffseasonStep> = []) {
        self.step = step
        self.skipped = skipped
    }

    /// Progresso de uma carreira. Nil fora do ritual.
    /// Etapas opcionais são puladas quando não há nada para decidir nelas, como o fluxo real faz.
    init?(career: FootballCareer) {
        guard let state = career.offseason else { return nil }
        var skipped = Set<OffseasonStep>()
        if career.iconState.pendingPack == nil { skipped.insert(.iconPack) }
        if career.sponsorOffers.isEmpty { skipped.insert(.sponsor) }
        if career.expiringContractPlayers.isEmpty { skipped.insert(.contracts) }
        self.init(step: state.step, skipped: skipped)
    }
}
