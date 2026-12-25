import Foundation
import XCTest
@testable import ManagerFutebol

/// Propriedades do calendário de datas (item 48) e dos helpers de descanso, contagem e pós-jogo (itens 45, 46, 50).
final class FootballTimeFlowTests: XCTestCase {
    private var perSeason: Int { FootballSeason.matchDaysPerSeason }
    private var slots: [MatchDaySlot] { FootballSeason.calendar }

    private func gameDay(_ season: Int, _ index: Int) -> Date {
        FootballCalendarClock.day(season: season, matchDay: index)
    }

    private func date(_ year: Int, _ month: Int, _ dayOfMonth: Int) -> Date {
        FootballCalendarClock.calendar.date(from: DateComponents(year: year, month: month, day: dayOfMonth))
            ?? Date(timeIntervalSince1970: 0)
    }

    // MARK: - Propriedades do calendário

    func testMatchDayDatesStrictlyIncreaseAcrossIndices() {
        for season in 1...5 {
            var previous = gameDay(season, 0)
            // Passa do fim do calendário: os índices extras também precisam avançar.
            for index in 1..<(perSeason + 10) {
                let current = gameDay(season, index)
                XCTAssertGreaterThan(current, previous, "temporada \(season), dia de jogo \(index)")
                previous = current
            }
        }
    }

    func testFirstMatchDayOfEachSeasonIsItsSundayStart() {
        for season in 1...5 {
            let first = gameDay(season, 0)
            XCTAssertEqual(first, FootballCalendarClock.seasonStart(season: season))
            XCTAssertEqual(FootballCalendarClock.weekdayName(first), "domingo")
        }
    }

    func testMidweekRoundFallsOnTheWednesdayBeforeTheSundayOfTheSameWeek() {
        for season in 1...3 {
            for slot in slots where slot.isMidweek {
                let midweek = gameDay(season, slot.index)
                let sunday = gameDay(season, slot.index + 1)
                XCTAssertEqual(FootballCalendarClock.weekdayName(midweek), "quarta-feira", "índice \(slot.index)")
                XCTAssertEqual(FootballCalendarClock.weekdayName(sunday), "domingo", "índice \(slot.index)")
                XCTAssertEqual(FootballCalendarClock.daysBetween(midweek, sunday), 4, "a quarta cai antes do domingo da mesma semana")
                XCTAssertEqual(FootballCalendarClock.daysBetween(gameDay(season, slot.index - 1), midweek), 3,
                               "a quarta vem logo depois do domingo da rodada anterior")
            }
        }
    }

    func testKickoffIsSundayAt1600AndWednesdayAt2130() {
        for season in 1...3 {
            for slot in slots {
                let kickoff = FootballCalendarClock.kickoff(season: season, matchDay: slot.index)
                XCTAssertEqual(FootballCalendarClock.daysBetween(gameDay(season, slot.index), kickoff), 0,
                               "a bola rola no mesmo dia do jogo")
                if slot.isMidweek {
                    XCTAssertEqual(FootballCalendarClock.weekdayName(kickoff), "quarta-feira", "índice \(slot.index)")
                    XCTAssertEqual(FootballCalendarClock.clock(kickoff), "21:30", "índice \(slot.index)")
                } else {
                    XCTAssertEqual(FootballCalendarClock.weekdayName(kickoff), "domingo", "índice \(slot.index)")
                    XCTAssertEqual(FootballCalendarClock.clock(kickoff), "16:00", "índice \(slot.index)")
                }
            }
        }
    }

    func testLastMatchDayOfEachSeasonComesBeforeTheNextSeasonStart() {
        for season in 1...5 {
            // Inclui índices além do calendário, como a temporada encerrada no fim do ano.
            let lastDay = (0..<(perSeason + 12)).map { gameDay(season, $0) }.max() ?? gameDay(season, 0)
            XCTAssertLessThan(lastDay, FootballCalendarClock.seasonStart(season: season + 1), "temporada \(season)")
        }
    }

    func testIndicesBeyondTheCalendarAddOneSundayEach() {
        let lastIndex = perSeason - 1
        for extra in 0..<6 {
            let index = perSeason + extra
            XCTAssertEqual(FootballCalendarClock.daysBetween(gameDay(1, lastIndex), gameDay(1, index)), 7 * (extra + 1))
            XCTAssertEqual(FootballCalendarClock.weekdayName(gameDay(1, index)), "domingo")
        }
    }

    // MARK: - Descanso entre jogos

    func testCalendarRestIsTwoThreeOrSixDays() {
        for index in 0..<(perSeason - 1) {
            let expected: Int
            if slots[index + 1].isMidweek {
                expected = 2 // domingo -> quarta
            } else if slots[index].isMidweek {
                expected = 3 // quarta -> domingo
            } else {
                expected = 6 // domingo -> domingo
            }
            XCTAssertEqual(FootballRestDays.restDays(season: 1, fromMatchDay: index, toMatchDay: index + 1), expected,
                           "entre os índices \(index) e \(index + 1)")
        }
    }

    func testRestDaysNeverNegativeAndZeroOnTheSameDay() {
        XCTAssertEqual(FootballRestDays.restDays(season: 1, fromMatchDay: 4, toMatchDay: 4), 0)
        XCTAssertEqual(FootballRestDays.restDays(season: 1, fromMatchDay: 5, toMatchDay: 4), 0)
    }

    func testRestDaysTextReadsDaysOrNoRest() {
        XCTAssertEqual(FootballRestDays.restDaysText(3), "3 dias de descanso")
        XCTAssertEqual(FootballRestDays.restDaysText(2), "2 dias de descanso")
        XCTAssertEqual(FootballRestDays.restDaysText(6), "6 dias de descanso")
        XCTAssertEqual(FootballRestDays.restDaysText(1), "1 dia de descanso")
        XCTAssertEqual(FootballRestDays.restDaysText(0), "sem descanso")
        XCTAssertEqual(FootballRestDays.restDaysText(-2), "sem descanso")
    }

    // MARK: - Data curta e contagem

    func testShortDateIsDayAndMonthWithoutWeekday() {
        XCTAssertEqual(FootballRestDays.shortDate(date(2027, 7, 12)), "12 jul")
        XCTAssertEqual(FootballRestDays.shortDate(date(2027, 9, 3)), "3 set")
        XCTAssertEqual(FootballRestDays.shortDate(date(2027, 3, 1)), "1 mar")
    }

    func testCountdownReadsHojeAmanhaAndDays() {
        let now = gameDay(1, 0)
        let cal = FootballCalendarClock.calendar
        func shifted(_ days: Int) -> Date { cal.date(byAdding: .day, value: days, to: now) ?? now }
        XCTAssertEqual(FootballRestDays.countdownText(to: now, from: now), "hoje")
        XCTAssertEqual(FootballRestDays.countdownText(to: shifted(1), from: now), "amanhã")
        XCTAssertEqual(FootballRestDays.countdownText(to: shifted(3), from: now), "em 3 dias")
        XCTAssertEqual(FootballRestDays.countdownText(to: shifted(7), from: now), "em 7 dias")
        XCTAssertEqual(FootballRestDays.countdownText(to: shifted(-1), from: now), "ontem")
        XCTAssertEqual(FootballRestDays.countdownText(to: shifted(-3), from: now), "há 3 dias")
    }

    func testCountdownIgnoresTheTimeOfDay() {
        let morning = FootballCalendarClock.moment(season: 1, matchDay: 0)
        let target = FootballCalendarClock.calendar.date(byAdding: .day, value: 7, to: gameDay(1, 0)) ?? morning
        XCTAssertEqual(FootballRestDays.countdownText(to: target, from: morning), "em 7 dias")
    }

    // MARK: - Horário pós-jogo

    func testPostMatchMomentIsLaterThanKickoffOnTheSameDay() {
        for slot in slots {
            let moment = FootballRestDays.postMatchMoment(season: 1, matchDay: slot.index)
            let kickoff = FootballCalendarClock.kickoff(season: 1, matchDay: slot.index)
            XCTAssertEqual(FootballCalendarClock.daysBetween(gameDay(1, slot.index), moment), 0, "índice \(slot.index)")
            XCTAssertGreaterThan(moment, kickoff, "índice \(slot.index)")
            XCTAssertNotEqual(FootballCalendarClock.clock(moment), "07:30", "o relógio sai do 07:30 depois do jogo")
        }
    }

    func testPostMatchMomentIsSevenPmOnSundayAndHalfPastElevenOnWednesday() {
        XCTAssertEqual(FootballCalendarClock.clock(FootballRestDays.postMatchMoment(season: 1, matchDay: 0)), "19:00")
        guard let cup = slots.first(where: \.isMidweek) else { return XCTFail("sem copa") }
        XCTAssertEqual(FootballCalendarClock.clock(FootballRestDays.postMatchMoment(season: 1, matchDay: cup.index)), "23:30")
    }
}
