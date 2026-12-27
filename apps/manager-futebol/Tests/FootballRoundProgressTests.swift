import Foundation
import XCTest
@testable import ManagerFutebol

final class FootballRoundProgressTests: XCTestCase {
    /// Subir uma posição, ganhar caixa e estar em 60% da meta: as três frases, nesta ordem (PIL-05).
    func testRoundWithGainsReadsInOrder() {
        let progress = FootballRoundProgress(positionBefore: 5, positionAfter: 4, cashChange: 750_000, objectiveProgress: 0.6)
        XCTAssertEqual(progress.lines, ["subiu uma posição", "caixa +R$ 750 mil", "meta da diretoria em 60%"])
    }

    /// Perder posições e caixa mostra o sinal de menos; mais de uma posição usa o plural.
    func testLossesAndPluralPositions() {
        let progress = FootballRoundProgress(positionBefore: 3, positionAfter: 7, cashChange: -120_000, objectiveProgress: nil)
        XCTAssertEqual(progress.lines, ["caiu 4 posições", "caixa -R$ 120 mil"])
    }

    /// Rodada sem mudança nenhuma não gera faixa; a meta fica entre 0% e 100%.
    func testQuietRoundGivesNoLinesAndTheGoalIsCapped() {
        XCTAssertTrue(FootballRoundProgress(positionBefore: 2, positionAfter: 2, cashChange: 0, objectiveProgress: nil).lines.isEmpty)
        XCTAssertEqual(FootballRoundProgress(positionBefore: 2, positionAfter: 2, cashChange: 0, objectiveProgress: 1.3).lines, ["meta da diretoria em 100%"])
    }

    /// As fotos de antes e de depois montam a faixa na mesma ordem (PIL-05 v2): posição e caixa, sem meta medida.
    func testSnapshotsBuildTheBandInOrder() {
        let before = FootballRoundSnapshot(position: 5, cash: 1_000_000, objectiveProgress: nil)
        let after = FootballRoundSnapshot(position: 4, cash: 1_750_000, objectiveProgress: nil)
        XCTAssertEqual(FootballRoundProgress(before: before, after: after).lines, ["subiu uma posição", "caixa +R$ 750 mil"])
    }

    /// Fotos iguais não geram faixa.
    func testSameSnapshotsGiveNoLines() {
        let snapshot = FootballRoundSnapshot(position: 2, cash: 500_000, objectiveProgress: nil)
        XCTAssertTrue(FootballRoundProgress(before: snapshot, after: snapshot).lines.isEmpty)
    }

    /// A foto da rodada vem da posição, do caixa e da meta do clube; sem clube escolhido não há foto (PIL-05 v4).
    func testCareerSnapshotReadsPositionAndCash() throws {
        XCTAssertNil(FootballCareer(seed: 7).captureRoundSnapshot(), "Sem clube escolhido não há foto da rodada")
        var career = FootballCareer(seed: 7)
        XCTAssertTrue(career.chooseClub(0))
        let snapshot = try XCTUnwrap(career.captureRoundSnapshot())
        let position = try XCTUnwrap(career.userPosition)
        XCTAssertEqual(snapshot.position, position)
        XCTAssertEqual(snapshot.cash, career.transferBudget)
        let progress = try XCTUnwrap(snapshot.objectiveProgress, "A meta da diretoria agora é medida pelo app")
        XCTAssertEqual(progress, FootballCareer.objectiveProgress(position: position, teams: career.standings.count, target: career.boardTarget))
        XCTAssertTrue((0...1).contains(progress))
    }

    /// A meta da diretoria vai de 0 a 1: 100% quando a posição já cumpre o alvo, e logo abaixo dele a fração do caminho do último lugar (PIL-05 v4).
    func testObjectiveProgressMeasuresTheWayToTheBoardTarget() {
        XCTAssertEqual(FootballCareer.objectiveProgress(position: 1, teams: 20, target: 1), 1)
        XCTAssertEqual(FootballCareer.objectiveProgress(position: 2, teams: 20, target: 1), 18.0 / 19.0, accuracy: 0.000001)
        XCTAssertEqual(FootballCareer.objectiveProgress(position: 20, teams: 20, target: 1), 0)
        // Evitar o rebaixamento com 20 clubes (alvo 16): dentro da meta, 100%; o 17º, 75%; o último, 0%.
        XCTAssertEqual(FootballCareer.objectiveProgress(position: 16, teams: 20, target: 16), 1)
        XCTAssertEqual(FootballCareer.objectiveProgress(position: 17, teams: 20, target: 16), 0.75, accuracy: 0.000001)
        XCTAssertEqual(FootballCareer.objectiveProgress(position: 20, teams: 20, target: 16), 0)
        // "Terminar entre os 20 primeiros": qualquer posição cumpre.
        XCTAssertEqual(FootballCareer.objectiveProgress(position: 19, teams: 20, target: 20), 1)
        // A faixa mostra a meta arredondada, depois da frase da posição.
        let band = FootballRoundProgress(before: FootballRoundSnapshot(position: 16, cash: 0, objectiveProgress: 1),
                                         after: FootballRoundSnapshot(position: 17, cash: 0, objectiveProgress: 0.75))
        XCTAssertEqual(band.lines, ["caiu uma posição", "meta da diretoria em 75%"])
    }
}
