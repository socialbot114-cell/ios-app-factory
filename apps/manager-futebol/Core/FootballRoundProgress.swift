import Foundation

// MARK: - Faixa de resumo ao voltar ao Gestor (PIL-05)

/// O que mudou para o clube numa rodada, em frases curtas para a faixa que aparece ao voltar ao Gestor.
struct FootballRoundProgress: Equatable {
    /// Posição na tabela antes e depois da rodada (1 é a liderança).
    var positionBefore: Int
    var positionAfter: Int
    /// Variação do caixa na rodada, em reais.
    var cashChange: Int
    /// Progresso da meta da diretoria, de 0 a 1; nil quando o clube não tem meta.
    var objectiveProgress: Double?

    /// Frases na ordem: posição, caixa e meta. Vazio quando a rodada não mexeu em nada e o clube não tem meta.
    var lines: [String] {
        var phrases: [String] = []
        let moved = positionBefore - positionAfter
        if moved == 1 { phrases.append("subiu uma posição") }
        if moved > 1 { phrases.append("subiu \(moved) posições") }
        if moved == -1 { phrases.append("caiu uma posição") }
        if moved < -1 { phrases.append("caiu \(-moved) posições") }
        if cashChange != 0 {
            phrases.append("caixa \(cashChange > 0 ? "+" : "")\(FootballFormat.money(cashChange))")
        }
        if let objectiveProgress {
            let percent = Int((min(max(objectiveProgress, 0), 1) * 100).rounded())
            phrases.append("meta da diretoria em \(percent)%")
        }
        return phrases
    }
}

/// Foto do clube antes ou depois de uma rodada. Quem chama tira a foto antes de jogar e compara depois (PIL-05 v2).
struct FootballRoundSnapshot: Equatable {
    /// Posição na tabela da divisão do usuário (1 é a liderança).
    var position: Int
    /// Caixa do clube, em reais.
    var cash: Int
    /// Progresso da meta da diretoria, de 0 a 1; nil quando não há meta a medir.
    var objectiveProgress: Double?
}

extension FootballRoundProgress {
    /// Monta a faixa a partir da foto de antes e da de depois da rodada.
    init(before: FootballRoundSnapshot, after: FootballRoundSnapshot) {
        self.init(positionBefore: before.position, positionAfter: after.position,
                  cashChange: after.cash - before.cash, objectiveProgress: after.objectiveProgress)
    }
}

extension FootballCareer {
    /// Foto do clube para a faixa; nil quando o clube não está na tabela da divisão. A meta sai da posição e do alvo da diretoria (PIL-05 v4).
    func captureRoundSnapshot() -> FootballRoundSnapshot? {
        guard let position = userPosition else { return nil }
        let progress = Self.objectiveProgress(position: position, teams: standings.count, target: boardTarget)
        return FootballRoundSnapshot(position: position, cash: transferBudget, objectiveProgress: progress)
    }

    /// Progresso da meta da diretoria, de 0 a 1: 1 quando a posição já cumpre o alvo (ou o alvo é a divisão inteira);
    /// senão, a fração do caminho do último lugar até o alvo. Ex.: alvo 16 de 20 e 17º lugar dá 0,75.
    static func objectiveProgress(position: Int, teams: Int, target: Int) -> Double {
        guard target < teams else { return 1 }
        guard position > target else { return 1 }
        return min(max(Double(teams - position) / Double(teams - target), 0), 1)
    }
}
