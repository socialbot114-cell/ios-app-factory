import Foundation

/// Uma frase de "gancho" depois da rodada, sempre a mais relevante entre as candidatas.
/// Ordem fixa, sem sorteio (mesmo estado, mesma frase):
/// 1) proposta por jogador seu que vence na próxima rodada (decisão com prazo);
/// 2) clássico no próximo jogo;
/// 3) titular lesionado (escalação a ajustar);
/// 4) contrato que termina nesta temporada;
/// 5) qualquer outra proposta ainda válida.
struct FootballRoundHook: Equatable {
    enum Kind: Equatable { case transferDeadline, rival, injury, contract, transferOffer }

    let kind: Kind
    /// Uma frase curta, sem pressão: só aponta o que merece atenção.
    let text: String
}

extension FootballCareer {
    /// Gancho desta rodada; nil quando não há nada relevante ou sem clube.
    var roundHook: FootballRoundHook? {
        guard selectedClubID != nil else { return nil }
        return offerDeadlineHook ?? rivalHook ?? injuryHook ?? contractHook ?? offerHook
    }

    private var ownOffers: [(offer: TransferOffer, player: FootballPlayer, remaining: Int)] {
        guard let clubID = selectedClubID else { return [] }
        return offers.compactMap { offer in
            let remaining = offer.expiresAfterRound - matchDayIndex
            guard remaining >= 1, let athlete = player(offer.playerID), athlete.teamID == clubID else { return nil }
            return (offer, athlete, remaining)
        }
        .sorted { ($0.remaining, -$0.offer.amount, $0.offer.id) < ($1.remaining, -$1.offer.amount, $1.offer.id) }
    }

    private var offerDeadlineHook: FootballRoundHook? {
        guard let entry = ownOffers.first(where: { $0.remaining == 1 }) else { return nil }
        return FootballRoundHook(kind: .transferDeadline, text: offerText(entry) + " A proposta vence na próxima rodada.")
    }

    private var rivalHook: FootballRoundHook? {
        guard let clubID = selectedClubID, let fixture = upcomingUserFixtures.first,
              FootballSeason.isDerby(fixture.home, fixture.away) else { return nil }
        let rival = FootballSeason.teamName(fixture.opponent(of: clubID))
        return FootballRoundHook(kind: .rival, text: "Próximo jogo é clássico contra \(rival).")
    }

    private var injuryHook: FootballRoundHook? {
        let injured = starters.filter { $0.injuryRounds > 0 }
        guard let player = Self.strongest(injured) else { return nil }
        let weeks = player.injuryRounds == 1 ? "1 rodada" : "\(player.injuryRounds) rodadas"
        return FootballRoundHook(kind: .injury, text: "\(player.name), titular, está fora por \(weeks). Vale ajustar a escalação antes do próximo jogo.")
    }

    private var contractHook: FootballRoundHook? {
        let ending = clubRoster.filter { $0.contract.endSeason > 0 && $0.contract.endSeason == season }
        guard let player = Self.strongest(ending) else { return nil }
        return FootballRoundHook(kind: .contract, text: "O contrato de \(player.name) termina no fim desta temporada.")
    }

    private var offerHook: FootballRoundHook? {
        guard let entry = ownOffers.first else { return nil }
        return FootballRoundHook(kind: .transferOffer, text: offerText(entry) + " Ainda dá tempo de responder.")
    }

    private func offerText(_ entry: (offer: TransferOffer, player: FootballPlayer, remaining: Int)) -> String {
        let buyer = FootballSeason.teamName(entry.offer.clubID)
        if entry.offer.kind == .loan {
            return "\(buyer) pede \(entry.player.name) emprestado."
        }
        return "\(buyer) propõe \(FootballFormat.money(entry.offer.amount)) por \(entry.player.name)."
    }

    /// Maior nota primeiro; empate pelo menor id, para o resultado não depender da ordem do elenco.
    private static func strongest(_ players: [FootballPlayer]) -> FootballPlayer? {
        players.min { lhs, rhs in
            lhs.overall != rhs.overall ? lhs.overall > rhs.overall : lhs.id < rhs.id
        }
    }
}
