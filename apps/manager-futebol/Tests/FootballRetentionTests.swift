import Foundation
import XCTest
@testable import ManagerFutebol

final class FootballRetentionTests: XCTestCase {
    // MARK: - Sequência com perdão (item 62)

    func testOldSaveWithoutGraceDecodesWithGraceAvailable() throws {
        let json = Data(#"{"streak":3,"lastDay":"2026-12-24"}"#.utf8)
        let state = try JSONDecoder().decode(FootballVisitStreak.State.self, from: json)
        XCTAssertEqual(state, FootballVisitStreak.State(streak: 3, lastDay: "2026-12-24", graceAvailable: true))
    }

    func testEmptyJSONDecodesToDefaults() throws {
        let state = try JSONDecoder().decode(FootballVisitStreak.State.self, from: Data("{}".utf8))
        XCTAssertEqual(state, FootballVisitStreak.State())
    }

    func testStateRoundTripKeepsGrace() throws {
        let state = FootballVisitStreak.State(streak: 4, lastDay: "d4", graceAvailable: false)
        let data = try JSONEncoder().encode(state)
        XCTAssertEqual(try JSONDecoder().decode(FootballVisitStreak.State.self, from: data), state)
    }

    func testFirstOpenStartsStreakWithGrace() {
        let next = FootballVisitStreak.State().registering(today: "d1", yesterday: "d0", twoDaysAgo: "d-1")
        XCTAssertEqual(next, FootballVisitStreak.State(streak: 1, lastDay: "d1", graceAvailable: true))
    }

    func testSameDayChangesNothing() {
        let state = FootballVisitStreak.State(streak: 5, lastDay: "d3", graceAvailable: false)
        XCTAssertEqual(state.registering(today: "d3", yesterday: "d2", twoDaysAgo: "d1"), state)
    }

    func testConsecutiveDaysKeepCounting() {
        let next = FootballVisitStreak.State(streak: 2, lastDay: "d2").registering(today: "d3", yesterday: "d2", twoDaysAgo: "d1")
        XCTAssertEqual(next.streak, 3)
        XCTAssertTrue(next.graceAvailable)
    }

    func testOneMissedDayIsForgivenAndSpendsGrace() {
        let next = FootballVisitStreak.State(streak: 3, lastDay: "d1").registering(today: "d3", yesterday: "d2", twoDaysAgo: "d1")
        XCTAssertEqual(next, FootballVisitStreak.State(streak: 4, lastDay: "d3", graceAvailable: false))
    }

    func testSecondMissWithoutGraceRestarts() {
        let state = FootballVisitStreak.State(streak: 4, lastDay: "d1", graceAvailable: false)
        XCTAssertEqual(state.registering(today: "d3", yesterday: "d2", twoDaysAgo: "d1"),
                       FootballVisitStreak.State(streak: 1, lastDay: "d3", graceAvailable: true))
    }

    func testTwoMissedDaysRestartEvenWithGrace() {
        let state = FootballVisitStreak.State(streak: 5, lastDay: "d1", graceAvailable: true)
        XCTAssertEqual(state.registering(today: "d4", yesterday: "d3", twoDaysAgo: "d2"),
                       FootballVisitStreak.State(streak: 1, lastDay: "d4", graceAvailable: true))
    }

    func testGraceReturnsWhenStreakReachesSeven() {
        let next = FootballVisitStreak.State(streak: 6, lastDay: "d6", graceAvailable: false)
            .registering(today: "d7", yesterday: "d6", twoDaysAgo: "d5")
        XCTAssertEqual(next, FootballVisitStreak.State(streak: 7, lastDay: "d7", graceAvailable: true))
    }

    func testPlainCountMatchesLegacyRuleWhenNothingIsMissed() {
        let legacy = FootballVisitStreak.State(streak: 3, lastDay: "d2")
        XCTAssertEqual(legacy.registering(today: "d3", yesterday: "d2", twoDaysAgo: "d1").streak,
                       FootballVisitStreak.next(streak: 3, lastDay: "d2", today: "d3", yesterday: "d2"))
    }

    // MARK: - Meta da semana (item 61)

    func testNoWeeklyGoalWithoutClub() {
        XCTAssertNil(FootballCareer(seed: 7).weeklyGoal)
    }

    func testNoWeeklyGoalWhenSeasonIsOver() {
        var career = makeCareer()
        career.matchDayIndex = FootballSeason.matchDaysPerSeason
        XCTAssertNil(career.weeklyGoal)
    }

    func testDerbyNextMatchMakesDerbyGoalPending() {
        var career = makeCareer()
        setUserMatch(&career, derby: true)
        let goal = career.weeklyGoal
        XCTAssertEqual(goal?.kind, .derby)
        XCTAssertEqual(goal?.status, .pending)
        XCTAssertEqual(goal?.fixtureID, 90_001)
        XCTAssertTrue(goal?.title.hasPrefix("Vencer o clássico contra") ?? false)
    }

    func testDerbyWinAchievesGoal() {
        var career = makeCareer()
        setUserMatch(&career, derby: true)
        setResult(&career, home: 2, away: 0)
        XCTAssertEqual(career.weeklyGoal?.status, .achieved)
    }

    func testDerbyLossIsNeutralNotAFailure() {
        var career = makeCareer()
        setUserMatch(&career, derby: true)
        setResult(&career, home: 0, away: 1)
        XCTAssertEqual(career.weeklyGoal?.status, .notThisRound)
    }

    func testOrdinaryMatchMakesBoardGoal() {
        var career = makeCareer()
        setUserMatch(&career, derby: false)
        career.boardTarget = FootballSeason.teamsPerDivision
        XCTAssertEqual(career.weeklyGoal?.kind, .boardPosition)
        XCTAssertEqual(career.weeklyGoal?.status, .achieved)
    }

    func testBoardGoalStaysPendingBeforeTheMatch() {
        var career = makeCareer()
        setUserMatch(&career, derby: false)
        career.boardTarget = 0
        XCTAssertEqual(career.weeklyGoal?.status, .pending)
    }

    // MARK: - Conquistas perto de completar (item 67)

    func testClosestAchievementsAreSortedByFraction() {
        var career = makeCareer()
        career.counters["comebacks"] = 2
        career.counters["press"] = 10
        career.counters["matches"] = 50
        let closest = career.closestAchievements(limit: 3)
        XCTAssertLessThanOrEqual(closest.count, 3)
        XCTAssertEqual(closest.map(\.fraction), closest.map(\.fraction).sorted(by: >))
    }

    func testFractionIsCurrentOverTarget() {
        var career = makeCareer()
        career.counters["comebacks"] = 2
        let entry = career.closestAchievements(limit: 50).first { $0.achievement == .epicComeback }
        XCTAssertEqual(entry?.current, 2)
        XCTAssertEqual(entry?.target, 3)
        XCTAssertEqual(entry?.fraction ?? -1, 2.0 / 3.0, accuracy: 0.0001)
    }

    func testStartedButNotCompleteAchievementsOnly() {
        var career = makeCareer()
        career.counters["press"] = 25
        let list = career.closestAchievements(limit: 50)
        XCTAssertFalse(list.contains { $0.achievement == .pressMaster })
        XCTAssertTrue(list.allSatisfy { $0.current > 0 && $0.current < $0.target })
    }

    func testUnlockedAchievementLeavesTheList() {
        var career = makeCareer()
        career.counters["comebacks"] = 2
        XCTAssertTrue(career.closestAchievements(limit: 50).contains { $0.achievement == .epicComeback })
        career.achievements[Achievement.epicComeback.rawValue] = career.season
        XCTAssertFalse(career.closestAchievements(limit: 50).contains { $0.achievement == .epicComeback })
    }

    // MARK: - Próximo desbloqueio (item 76)

    func testNextUnlockReadsWithoutTouchingQueue() {
        var career = makeCareer()
        career.counters["comebacks"] = 2
        career.enqueueUnlock(UnlockNotice(id: "conquista-firstWin", title: "Primeira vitória", detail: "Vença.", symbol: "star", appID: "trophies"))
        let queueBefore = career.unlockQueue
        XCTAssertNotNil(career.nextUnlock)
        XCTAssertEqual(career.unlockQueue, queueBefore)
    }

    func testNextUnlockPicksQuestCloserThanAchievements() {
        var career = makeCareer()
        career.counters["comebacks"] = 2
        career.counters["bets"] = 900
        career.world.quests.active.append(Quest(id: 900, templateID: "test-quest", title: "Palpite do dia", detail: "Teste.",
                                                counter: "bets", baseline: 0, target: 1_000, reward: QuestReward(),
                                                expiresWorldDay: 999, seasonal: false))
        let next = career.nextUnlock
        XCTAssertEqual(next?.title, "Palpite do dia")
        XCTAssertEqual(next?.remaining, 100)
        XCTAssertEqual(next?.missingText, "Faltam 100 para Palpite do dia")
    }

    func testMissingTextUsesSingularForOne() {
        XCTAssertEqual(UpcomingUnlock(title: "Muralha", current: 9, target: 10).missingText, "Falta 1 para Muralha")
    }

    // MARK: - Gancho da rodada (item 63)

    func testNoRoundHookWithoutClub() {
        XCTAssertNil(FootballCareer(seed: 7).roundHook)
    }

    func testNoRoundHookWhenNothingIsPending() {
        var career = makeCareer()
        setUserMatch(&career, derby: false)
        let season = career.season
        for player in career.clubRoster {
            mutatePlayer(&career, player.id) { $0.contract.endSeason = season + 3; $0.injuryRounds = 0 }
        }
        XCTAssertNil(career.roundHook)
    }

    func testInjuredStarterGivesInjuryHook() {
        var career = makeCareer()
        setUserMatch(&career, derby: false)
        let starter = career.starters[0]
        mutatePlayer(&career, starter.id) { $0.injuryRounds = 2 }
        let hook = career.roundHook
        XCTAssertEqual(hook?.kind, .injury)
        XCTAssertTrue(hook?.text.contains(starter.name) ?? false)
        XCTAssertTrue(hook?.text.contains("2 rodadas") ?? false)
    }

    func testRivalNextMatchOutranksInjury() {
        var career = makeCareer()
        setUserMatch(&career, derby: true)
        let starter = career.starters[0]
        mutatePlayer(&career, starter.id) { $0.injuryRounds = 2 }
        XCTAssertEqual(career.roundHook?.kind, .rival)
    }

    func testOfferExpiringNextRoundOutranksEverything() {
        var career = makeCareer()
        setUserMatch(&career, derby: true)
        let athlete = career.starters[0]
        mutatePlayer(&career, athlete.id) { $0.injuryRounds = 3 }
        let buyer = FootballSeason.teams.first { $0.id != clubID(career) }!.id
        career.offers.append(TransferOffer(id: 501, playerID: athlete.id, clubID: buyer, amount: 4_000_000,
                                           expiresAfterRound: career.matchDayIndex + 1))
        let hook = career.roundHook
        XCTAssertEqual(hook?.kind, .transferDeadline)
        XCTAssertTrue(hook?.text.contains(FootballSeason.teamName(buyer)) ?? false)
    }

    func testContractEndingThisSeasonGivesContractHook() {
        var career = makeCareer()
        setUserMatch(&career, derby: false)
        let season = career.season
        for player in career.clubRoster {
            mutatePlayer(&career, player.id) { $0.contract.endSeason = season + 3; $0.injuryRounds = 0 }
        }
        let expiring = career.clubRoster[0]
        mutatePlayer(&career, expiring.id) { $0.contract.endSeason = season }
        let hook = career.roundHook
        XCTAssertEqual(hook?.kind, .contract)
        XCTAssertTrue(hook?.text.contains(expiring.name) ?? false)
    }

    func testRoundHookIsTheSameAfterSaveAndLoad() throws {
        var career = makeCareer()
        setUserMatch(&career, derby: false)
        let starter = career.starters[0]
        mutatePlayer(&career, starter.id) { $0.injuryRounds = 2 }
        let reloaded = try JSONDecoder().decode(FootballCareer.self, from: JSONEncoder().encode(career))
        XCTAssertNotNil(career.roundHook)
        XCTAssertEqual(reloaded.roundHook, career.roundHook)
    }

    // MARK: - Helpers

    /// Carreira com o clube 0 escolhido (tem clássico com o 6) e sem ofertas herdadas.
    private func makeCareer() -> FootballCareer {
        var career = FootballCareer(seed: 7)
        XCTAssertTrue(career.chooseClub(0))
        career.offers = []
        return career
    }

    private func clubID(_ career: FootballCareer) -> Int {
        career.selectedClubID ?? -1
    }

    /// Clube que faz clássico com `club`; o clube 0 tem o 6.
    private func derbyRival(of club: Int) -> Int {
        FootballSeason.rivalries.first { $0.contains(club) }?.first(where: { $0 != club }) ?? -1
    }

    private func nonRival(of club: Int) -> Int {
        FootballSeason.teams.first { $0.id != club && !FootballSeason.isDerby($0.id, club) }!.id
    }

    /// Troca a partida do usuário nesta rodada por um jogo em casa (id fixo 90_001): clássico se `derby`, senão adversário comum.
    private func setUserMatch(_ career: inout FootballCareer, derby: Bool) {
        let club = clubID(career)
        let opponent = derby ? derbyRival(of: club) : nonRival(of: club)
        career.fixtures.removeAll { $0.matchDay == career.matchDayIndex && $0.involves(club) }
        career.fixtures.append(LeagueFixture(id: 90_001, matchDay: career.matchDayIndex, round: 1,
                                             competition: .league(career.userDivision ?? .serieA), home: club, away: opponent))
    }

    private func setResult(_ career: inout FootballCareer, home: Int, away: Int) {
        guard let index = career.fixtures.firstIndex(where: { $0.id == 90_001 }) else {
            return XCTFail("partida de teste sem índice")
        }
        career.fixtures[index].homeGoals = home
        career.fixtures[index].awayGoals = away
    }

    private func mutatePlayer(_ career: inout FootballCareer, _ id: Int, _ change: (inout FootballPlayer) -> Void) {
        guard let index = career.players.firstIndex(where: { $0.id == id }) else {
            return XCTFail("jogador de teste sem índice")
        }
        change(&career.players[index])
    }
}
