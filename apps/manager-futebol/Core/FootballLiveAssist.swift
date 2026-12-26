import Foundation

// MARK: - Apoio ao treinador na partida ao vivo
//
// Funções puras: leem eventos e o estado da partida e devolvem uma sugestão.
// Nada aqui altera a simulação, a semente ou as probabilidades do motor.

/// Lance que pede a atenção do treinador e, por isso, pode segurar o relógio.
enum LiveStopReason: Equatable {
    case penalty(teamID: Int?)
    case redCard(teamID: Int?)
    case userInjury(playerID: Int?)

    /// Texto curto do motivo da pausa automática, para a linha discreta ao lado do relógio.
    var label: String {
        switch self {
        case .penalty: return "Pausa: pênalti"
        case .redCard: return "Pausa: expulsão"
        case .userInjury: return "Pausa: lesão no seu time"
        }
    }
}

/// Troca sugerida para um atleta do seu time com a condição baixa.
struct LiveSubstitutionSuggestion: Equatable {
    let outID: Int
    let incomingID: Int
    /// Motivo curto, para mostrar na linha da sugestão.
    let reason: String
}

enum FootballLiveAssist {
    /// Abaixo deste valor (escala de 0 a 100) o atleta já está cansado demais para seguir.
    static let tiredThreshold = 40.0

    /// Primeiro lance importante depois de `afterMinute` que pede pausa do relógio.
    /// Conta pênalti e cartão vermelho de qualquer time, e lesão só do seu time (`userTeamID`).
    /// Se mais de um lance cair no mesmo minuto, vence a lesão do seu time, depois a expulsão, depois o pênalti.
    static func stopReason(events: [MatchEvent], after afterMinute: Int, userTeamID: Int?) -> LiveStopReason? {
        let candidates: [(minute: Int, priority: Int, reason: LiveStopReason)] = events.compactMap { event in
            guard event.minute > afterMinute else { return nil }
            switch event.kind {
            case .injury where userTeamID != nil && event.teamID == userTeamID:
                return (event.minute, 0, .userInjury(playerID: event.playerID))
            case .redCard:
                return (event.minute, 1, .redCard(teamID: event.teamID))
            case .penaltyAwarded:
                return (event.minute, 2, .penalty(teamID: event.teamID))
            default:
                return nil
            }
        }
        return candidates.min { ($0.minute, $0.priority) < ($1.minute, $1.priority) }?.reason
    }

    /// Sugestão de troca quando alguém do seu time em campo está com condição abaixo de `tiredThreshold`.
    /// Respeita a posição (o substituto é da mesma posição, de preferência do mesmo setor exato), disponibilidade
    /// (sem lesão, suspensão ou convocação) e as regras da partida (`canSubstitute`: limite de trocas e janelas).
    /// Devolve nil se ninguém precisa sair ou se nenhuma troca válida existe agora.
    static func substitutionSuggestion(for live: LiveMatchState, players: [Int: FootballPlayer]) -> LiveSubstitutionSuggestion? {
        guard !live.sim.finished else { return nil }
        let key: MatchTeamSide = live.userIsHome ? .home : .away
        let side = live.sim[key]

        func condition(_ id: Int) -> Double { side.matchCondition[id] ?? Double(players[id]?.condition ?? 100) }

        // Quem está mais cansado sai primeiro.
        let tired = side.onPitch
            .filter { players[$0] != nil && condition($0) < tiredThreshold }
            .sorted { (condition($0), $0) < (condition($1), $1) }

        for outID in tired {
            guard let out = players[outID] else { continue }
            let options = side.bench.compactMap { players[$0] }
                .filter { $0.position == out.position && $0.isAvailable(matchDay: live.matchDay) }
                .filter { live.sim.canSubstitute(side: key, out: outID, in: $0.id) }
                .sorted { left, right in
                    let leftSector = left.detail == out.detail ? 1 : 0
                    let rightSector = right.detail == out.detail ? 1 : 0
                    return (leftSector, left.effectiveOverall) > (rightSector, right.effectiveOverall)
                }
            if let incoming = options.first {
                let value = Int(condition(outID))
                return LiveSubstitutionSuggestion(outID: outID, incomingID: incoming.id,
                                                  reason: "Condição \(value)%, cansado para seguir")
            }
        }
        return nil
    }
}
