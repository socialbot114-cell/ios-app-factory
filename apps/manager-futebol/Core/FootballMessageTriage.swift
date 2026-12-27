import Foundation

// MARK: - Triagem da caixa de entrada (item 15)

/// Em qual pilha uma mensagem cai.
enum FootballMessageGroup: Equatable {
    /// Pede resposta do treinador e ainda não foi resolvida nem dispensada.
    case needsResponse
    /// Só informa: resolvida, dispensada ou de um tipo que não pede resposta.
    case informational
}

/// Separa a caixa de entrada em "exige resposta" e "informativo", e aponta as informativas que podem ser arquivadas.
/// Pura: não altera mensagens. O tempo é contado em dias de jogo, o mesmo calendário das sugestões.
struct FootballMessageTriage: Equatable {
    /// Pedidos de resposta, do mais antigo para o mais novo (quem espera há mais tempo vem primeiro).
    let needsResponse: [InboxMessage]
    /// Informativas, da mais nova para a mais antiga.
    let informational: [InboxMessage]
    /// Ids das informativas lidas há mais de `archiveAfterDays` dias de jogo.
    /// Nunca inclui mensagens não lidas nem mensagens que pedem resposta.
    let archivable: [Int]
    /// Limite usado para arquivar (nunca negativo).
    let archiveAfterDays: Int

    /// - `season` e `matchDay`: posição atual no calendário (`season` e `matchDayIndex` da carreira).
    /// - `readOnDay`: dia absoluto em que o jogador leu cada mensagem (id da mensagem → dia do calendário).
    ///   O modelo `InboxMessage` não guarda a data de leitura; sem registro aqui, a idade conta desde a chegada,
    ///   o que superestima a idade de quem leu depois de chegar.
    init(messages: [InboxMessage], season: Int, matchDay: Int, archiveAfterDays: Int = 7, readOnDay: [Int: Int] = [:]) {
        let perSeason = FootballSeason.matchDaysPerSeason
        let now = (season - 1) * perSeason + matchDay
        let limit = max(0, archiveAfterDays)
        var needs: [InboxMessage] = []
        var info: [InboxMessage] = []
        var archive: [Int] = []
        for message in messages {
            switch Self.group(of: message) {
            case .needsResponse:
                needs.append(message)
            case .informational:
                info.append(message)
                guard message.isRead else { continue }
                let arrival = Self.absoluteDay(message, perSeason: perSeason)
                let readDay = readOnDay[message.id] ?? arrival
                if now - readDay > limit { archive.append(message.id) }
            }
        }
        self.needsResponse = needs.sorted { lhs, rhs in
            let left = Self.absoluteDay(lhs, perSeason: perSeason)
            let right = Self.absoluteDay(rhs, perSeason: perSeason)
            return left != right ? left < right : lhs.id < rhs.id
        }
        self.informational = info.sorted { lhs, rhs in
            let left = Self.absoluteDay(lhs, perSeason: perSeason)
            let right = Self.absoluteDay(rhs, perSeason: perSeason)
            return left != right ? left > right : lhs.id > rhs.id
        }
        self.archivable = archive
        self.archiveAfterDays = limit
    }

    /// Classificação de uma mensagem isolada (útil para badges e filtros na tela).
    static func group(of message: InboxMessage) -> FootballMessageGroup {
        let pendingReply = message.kind.needsResponse && !message.isResolved && message.isDismissed != true
        return pendingReply ? .needsResponse : .informational
    }

    private static func absoluteDay(_ message: InboxMessage, perSeason: Int) -> Int {
        (message.season - 1) * perSeason + message.matchDay
    }
}
