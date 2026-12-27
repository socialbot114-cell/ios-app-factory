import Foundation
import XCTest
@testable import ManagerFutebol

final class FootballLiveFlowTests: XCTestCase {
    private func event(_ minute: Int, _ kind: MatchEvent.Kind, team: Int?, player: Int? = nil) -> MatchEvent {
        MatchEvent(minute: minute, kind: kind, teamID: team, text: "lance", playerID: player)
    }

    /// Carreira com o clube 0 em partida ao vivo, aos 30 minutos, com o time do usuário descansado.
    private func liveCareer(seed: Int = 55) throws -> FootballCareer {
        var career = FootballCareer(seed: seed)
        XCTAssertTrue(career.chooseClub(0))
        XCTAssertTrue(career.beginMatchDay())
        career.liveAdvance(to: 30)
        try editUserSide(&career) { side in
            for id in side.onPitch { side.matchCondition[id] = 80 }
        }
        return career
    }

    /// Altera o lado do usuário na partida ao vivo (condição, banco, trocas feitas).
    private func editUserSide(_ career: inout FootballCareer, _ edit: (inout MatchSideState) -> Void) throws {
        var live = try XCTUnwrap(career.liveMatch)
        let key: MatchTeamSide = live.userIsHome ? .home : .away
        edit(&live.sim[key])
        career.liveMatch = live
    }

    // MARK: - Pausa do relógio (item 8)

    func testStopReasonIgnoresEventsThatAreNotBigMoments() {
        let events = [event(12, .chance, team: 1), event(20, .goal, team: 1, player: 7),
                      event(31, .yellowCard, team: 0, player: 3), event(40, .corner, team: 1)]
        XCTAssertNil(FootballLiveAssist.stopReason(events: events, after: 0, userTeamID: 0))
    }

    func testStopReasonStopsForPenaltyAndRedCardOfAnyTeam() {
        let penalty = [event(30, .penaltyAwarded, team: 4, player: 9)]
        XCTAssertEqual(FootballLiveAssist.stopReason(events: penalty, after: 29, userTeamID: 0), .penalty(teamID: 4))
        let red = [event(55, .redCard, team: 4, player: 2)]
        XCTAssertEqual(FootballLiveAssist.stopReason(events: red, after: 54, userTeamID: 0), .redCard(teamID: 4))
    }

    func testStopReasonStopsForInjuryOnlyOfTheUsersTeam() {
        let rivalInjury = [event(40, .injury, team: 4, player: 9)]
        XCTAssertNil(FootballLiveAssist.stopReason(events: rivalInjury, after: 39, userTeamID: 0), "Lesão do rival não segura o relógio")
        let ownInjury = [event(40, .injury, team: 0, player: 5)]
        XCTAssertEqual(FootballLiveAssist.stopReason(events: ownInjury, after: 39, userTeamID: 0), .userInjury(playerID: 5))
        XCTAssertNil(FootballLiveAssist.stopReason(events: ownInjury, after: 39, userTeamID: nil), "Sem time do usuário, lesão não pausa")
    }

    func testStopReasonLooksOnlyAfterTheGivenMinuteAndPrefersTheUsersInjury() {
        let events = [event(10, .penaltyAwarded, team: 0, player: 1), event(50, .redCard, team: 4, player: 2),
                      event(50, .injury, team: 0, player: 6), event(50, .penaltyAwarded, team: 4, player: 3)]
        XCTAssertEqual(FootballLiveAssist.stopReason(events: events, after: 9, userTeamID: 0), .penalty(teamID: 0),
                       "O pênalti do minuto 10 é o primeiro depois do minuto 9")
        XCTAssertEqual(FootballLiveAssist.stopReason(events: events, after: 10, userTeamID: 0), .userInjury(playerID: 6),
                       "No minuto 50 a lesão do seu time vem antes da expulsão e do pênalti")
        XCTAssertNil(FootballLiveAssist.stopReason(events: events, after: 50, userTeamID: 0))
    }

    func testStopReasonLabelNamesPenalty() {
        XCTAssertEqual(LiveStopReason.penalty(teamID: 4).label, "Pausa: pênalti")
        XCTAssertEqual(LiveStopReason.penalty(teamID: nil).label, "Pausa: pênalti", "O time não muda o texto")
    }

    func testStopReasonLabelNamesRedCard() {
        XCTAssertEqual(LiveStopReason.redCard(teamID: 4).label, "Pausa: expulsão")
        XCTAssertEqual(LiveStopReason.redCard(teamID: nil).label, "Pausa: expulsão", "O time não muda o texto")
    }

    func testStopReasonLabelNamesUserInjury() {
        XCTAssertEqual(LiveStopReason.userInjury(playerID: 5).label, "Pausa: lesão no seu time")
        XCTAssertEqual(LiveStopReason.userInjury(playerID: nil).label, "Pausa: lesão no seu time", "O jogador não muda o texto")
    }

    func testStopReasonLabelFollowsTheEventThatStoppedTheClock() {
        let penalty = [event(30, .penaltyAwarded, team: 4, player: 9)]
        let penaltyReason = FootballLiveAssist.stopReason(events: penalty, after: 29, userTeamID: 0)
        XCTAssertEqual(penaltyReason?.label, "Pausa: pênalti")
        let ownInjury = [event(40, .injury, team: 0, player: 5)]
        let injuryReason = FootballLiveAssist.stopReason(events: ownInjury, after: 39, userTeamID: 0)
        XCTAssertEqual(injuryReason?.label, "Pausa: lesão no seu time")
        let rivalInjury = [event(40, .injury, team: 4, player: 9)]
        XCTAssertNil(FootballLiveAssist.stopReason(events: rivalInjury, after: 39, userTeamID: 0)?.label,
                     "Lesão do rival não pausa, logo não há texto de pausa")
    }

    // MARK: - Sugestão de troca (item 9)

    func testSubstitutionSuggestionIsNilWhileEveryoneIsFresh() throws {
        let career = try liveCareer()
        let live = try XCTUnwrap(career.liveMatch)
        XCTAssertNil(FootballLiveAssist.substitutionSuggestion(for: live, players: career.playersByID()))
    }

    func testSubstitutionSuggestionTakesTheTiredPlayerForASameLineBenchPlayer() throws {
        var career = try liveCareer()
        let players = career.playersByID()
        let side = try XCTUnwrap(career.liveMatch).userSide
        let tiredID = try XCTUnwrap(side.onPitch.first { players[$0]?.position == .midfielder })
        try editUserSide(&career) { $0.matchCondition[tiredID] = 35 }

        let live = try XCTUnwrap(career.liveMatch)
        let suggestion = try XCTUnwrap(FootballLiveAssist.substitutionSuggestion(for: live, players: players))
        XCTAssertEqual(suggestion.outID, tiredID)
        XCTAssertEqual(players[suggestion.incomingID]?.position, .midfielder, "Quem entra tem a mesma posição")
        XCTAssertTrue(live.userSide.bench.contains(suggestion.incomingID))
        XCTAssertTrue(suggestion.reason.contains("35"), suggestion.reason)

        // A sugestão é executável agora, com as regras normais de troca.
        XCTAssertTrue(career.substitute(outgoingID: suggestion.outID, incomingID: suggestion.incomingID))
        let after = try XCTUnwrap(career.liveMatch).userSide
        XCTAssertTrue(after.onPitch.contains(suggestion.incomingID))
        XCTAssertFalse(after.onPitch.contains(suggestion.outID))
    }

    func testSubstitutionSuggestionNeedsASameLinePlayerOnTheBench() throws {
        var career = try liveCareer()
        let players = career.playersByID()
        let side = try XCTUnwrap(career.liveMatch).userSide
        let tiredID = try XCTUnwrap(side.onPitch.first { players[$0]?.position == .defender })
        try editUserSide(&career) { side in
            side.matchCondition[tiredID] = 20
            side.bench.removeAll { players[$0]?.position == .defender }
        }
        let live = try XCTUnwrap(career.liveMatch)
        XCTAssertNil(FootballLiveAssist.substitutionSuggestion(for: live, players: players),
                     "Sem zagueiro no banco, nada de zagueiro entra no lugar")
    }

    func testSubstitutionSuggestionRespectsTheSubstitutionLimitsAndWindows() throws {
        var career = try liveCareer()
        let players = career.playersByID()
        let side = try XCTUnwrap(career.liveMatch).userSide
        let tiredID = try XCTUnwrap(side.onPitch.first { players[$0]?.position == .defender })
        try editUserSide(&career) { $0.matchCondition[tiredID] = 20 }
        XCTAssertNotNil(FootballLiveAssist.substitutionSuggestion(for: try XCTUnwrap(career.liveMatch), players: players))

        // Trocas esgotadas: nada a sugerir.
        var spent = career
        try editUserSide(&spent) { $0.substitutionsUsed = MatchSimulation.maxSubstitutions }
        let spentLive = try XCTUnwrap(spent.liveMatch)
        XCTAssertNil(FootballLiveAssist.substitutionSuggestion(for: spentLive, players: players))

        // Três janelas já usadas (e o minuto 30 não é uma delas): a janela está fechada.
        var closed = career
        try editUserSide(&closed) { side in
            side.substitutionMinutes = [10, 20, 25]
            side.substitutionsUsed = 3
        }
        let closedLive = try XCTUnwrap(closed.liveMatch)
        XCTAssertNil(FootballLiveAssist.substitutionSuggestion(for: closedLive, players: players))

        // Só duas janelas usadas: a terceira continua aberta e a sugestão volta.
        var open = career
        try editUserSide(&open) { side in
            side.substitutionMinutes = [10, 20]
            side.substitutionsUsed = 2
        }
        let openLive = try XCTUnwrap(open.liveMatch)
        XCTAssertNotNil(FootballLiveAssist.substitutionSuggestion(for: openLive, players: players))
    }

    func testSubstitutionSuggestionSkipsInjuredBenchPlayers() throws {
        var career = try liveCareer()
        let players = career.playersByID()
        let side = try XCTUnwrap(career.liveMatch).userSide
        let tiredID = try XCTUnwrap(side.onPitch.first { players[$0]?.position == .midfielder })
        try editUserSide(&career) { $0.matchCondition[tiredID] = 20 }
        let live = try XCTUnwrap(career.liveMatch)
        let first = try XCTUnwrap(FootballLiveAssist.substitutionSuggestion(for: live, players: players))

        // O substituto sugerido se machuca: a sugestão passa para outro atleta da mesma posição (ou some).
        var injuredPlayers = players
        if var hurt = injuredPlayers[first.incomingID] {
            hurt.injuryRounds = 2
            injuredPlayers[first.incomingID] = hurt
        }
        let next = FootballLiveAssist.substitutionSuggestion(for: live, players: injuredPlayers)
        XCTAssertNotEqual(next?.incomingID, first.incomingID)
    }

    // MARK: - Só leitura: o motor não muda

    func testHelpersOnlyReadTheMatchSoTheSameSeedPlaysTheSameGame() throws {
        let career = FootballCareer(seed: 5)
        let fixture = career.fixtures.first { $0.home == 0 && $0.away == 1 && $0.competition.division != nil }
            ?? LeagueFixture(id: 9_999, matchDay: 0, round: 1, competition: .league(.serieA), home: 0, away: 1)
        let base = career.makeSimulation(fixture: fixture, detailed: true)
        let players = career.playersByID()
        func fresh() -> MatchSimulation {
            MatchSimulation.make(fixtureID: 1, seed: 77, isCup: base.isCup, isDerby: false, detailed: true, home: base.home, away: base.away)
        }

        var plain = fresh()
        plain.runToEnd(players: players)

        // Mesmo jogo minuto a minuto, consultando as funções novas a cada minuto.
        var watched = fresh()
        while !watched.finished {
            let live = LiveMatchState(sim: watched, matchDay: 0, userIsHome: true, homeStart: [], awayStart: [],
                                      others: [], styleAtKickoff: .balanced)
            _ = FootballLiveAssist.stopReason(events: live.sim.events, after: live.sim.minute - 1, userTeamID: 0)
            _ = FootballLiveAssist.substitutionSuggestion(for: live, players: players)
            watched.step(players: players)
        }
        XCTAssertEqual(watched, plain, "Consultar as funções novas não muda o jogo")
        XCTAssertEqual(watched.events.filter { $0.kind == .halfTime }.count, 1)
    }

    // MARK: - Retomar a partida (item 60)

    func testLiveMatchSavedAtMinute63ComesBackAtTheSameMinuteAndContinuesTheSame() throws {
        var career = FootballCareer(seed: 55)
        XCTAssertTrue(career.chooseClub(0))
        XCTAssertTrue(career.beginMatchDay())
        career.liveAdvance(to: 63)
        let saved = try XCTUnwrap(career.liveMatch)

        // O mesmo JSON que o app grava na carreira.
        let data = try JSONEncoder().encode(career)
        var restored = try JSONDecoder().decode(FootballCareer.self, from: data)
        let reopened = try XCTUnwrap(restored.liveMatch)
        XCTAssertEqual(reopened, saved)
        XCTAssertEqual(reopened.minute, 63, "Reabre no minuto em que foi salvo")

        // Continuar daqui dá o mesmo fim de jogo que a partida nunca fechada.
        career.liveAdvance(minutes: 200)
        restored.liveAdvance(minutes: 200)
        XCTAssertEqual(restored.liveMatch, career.liveMatch)
        XCTAssertTrue(try XCTUnwrap(restored.liveMatch).sim.finished)
    }
}
