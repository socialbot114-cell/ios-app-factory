import Foundation
import XCTest
@testable import ManagerFutebol

final class FootballMatchdayStepTests: XCTestCase {
    /// Coletiva pendente vem antes de tudo: sem responder, o dia não anda (FLX-03).
    func testPendingPressComesFirst() {
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: true, hasUserMatch: true, lineupWarnings: 2, canAdvanceWithoutPlaying: false), .press)
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: true, hasUserMatch: false, lineupWarnings: 0, canAdvanceWithoutPlaying: true), .press)
    }

    /// Jogo com alertas na escalação pede revisão; sem alertas, o passo é jogar.
    func testMatchDayAsksForPreparationOnlyWhenTheLineupHasWarnings() {
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: false, hasUserMatch: true, lineupWarnings: 1, canAdvanceWithoutPlaying: false), .prepare)
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: false, hasUserMatch: true, lineupWarnings: 0, canAdvanceWithoutPlaying: false), .play)
    }

    /// Dia sem jogo do clube: o passo é avançar.
    func testDayWithoutUserMatchAdvances() {
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: false, hasUserMatch: false, lineupWarnings: 0, canAdvanceWithoutPlaying: true), .advance)
    }

    /// Sem nada pendente e sem dia para avançar, não há passo a mostrar.
    func testNothingPendingGivesNoStep() {
        XCTAssertNil(MatchdayStep.next(hasPendingPress: false, hasUserMatch: false, lineupWarnings: 0, canAdvanceWithoutPlaying: false))
    }

    /// Semana com decisões pendentes abre o meio da semana antes da checagem da escalação (FLX-03).
    func testMidweekComesBeforeTheLineupCheck() {
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: false, hasUserMatch: true, lineupWarnings: 2, canAdvanceWithoutPlaying: false, midweekWaiting: true), .midweek)
    }

    /// A coletiva continua na frente do meio da semana. Com jogo marcado e sem alertas, o passo é jogar, mesmo podendo avançar.
    func testPressBeatsMidweekAndAMatchDayPlaysInsteadOfAdvancing() {
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: true, hasUserMatch: true, lineupWarnings: 0, canAdvanceWithoutPlaying: true, midweekWaiting: true), .press)
        XCTAssertEqual(MatchdayStep.next(hasPendingPress: false, hasUserMatch: true, lineupWarnings: 0, canAdvanceWithoutPlaying: true, midweekWaiting: false), .play)
    }
}
