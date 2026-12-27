import Foundation

/// Meta da semana, derivada do estado da carreira (não é guardada em lugar nenhum).
/// Regra: se a partida do usuário nesta rodada for clássico, a meta é vencer o clássico;
/// senão, a meta é a da diretoria (estar no `boardTarget` ou acima na tabela).
/// Status sem punição: "pendente" antes da partida, "cumprida" quando vale, "fica para a próxima" depois de jogada sem a meta.
struct FootballWeeklyGoal: Equatable {
    enum Kind: Equatable { case derby, boardPosition }
    enum Status: Equatable { case pending, achieved, notThisRound }

    let kind: Kind
    /// Texto curto da meta.
    let title: String
    /// Como saber se a meta foi cumprida.
    let measure: String
    let status: Status
    /// Partida que mede a meta, quando o usuário joga nesta rodada.
    let fixtureID: Int?
}

extension FootballCareer {
    /// Meta desta rodada; nil sem clube ou com a temporada encerrada.
    var weeklyGoal: FootballWeeklyGoal? {
        guard let userID = selectedClubID, !isSeasonComplete else { return nil }
        let fixture = nextUserFixture ?? currentFixtures.first { $0.involves(userID) }

        if let fixture, FootballSeason.isDerby(fixture.home, fixture.away) {
            let rival = FootballSeason.teamName(fixture.opponent(of: userID))
            let won = fixture.isPlayed && fixture.winner == userID
            return FootballWeeklyGoal(kind: .derby, title: "Vencer o clássico contra \(rival)",
                                      measure: "Vitória sobre \(rival) na partida desta rodada.",
                                      status: Self.weeklyStatus(achieved: won, played: fixture.isPlayed), fixtureID: fixture.id)
        }

        guard let position = userPosition else { return nil }
        let target = boardTarget
        let played = fixture?.isPlayed ?? false
        return FootballWeeklyGoal(kind: .boardPosition, title: "Meta da diretoria: \(target)º lugar ou melhor",
                                  measure: "Depois desta rodada, sua posição na tabela precisa ser \(target)º ou melhor.",
                                  status: Self.weeklyStatus(achieved: position <= target, played: played), fixtureID: fixture?.id)
    }

    private static func weeklyStatus(achieved: Bool, played: Bool) -> FootballWeeklyGoal.Status {
        if achieved { return .achieved }
        return played ? .notThisRound : .pending
    }
}
