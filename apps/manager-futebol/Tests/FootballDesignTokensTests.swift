import XCTest
@testable import ManagerFutebol

final class FootballDesignTokensTests: XCTestCase {
    func testTabelaDeVibracoesMapeiaCadaEventoParaOTipoEsperado() {
        XCTAssertEqual(FootballHapticMap.kind(for: .selecao), .selection)
        XCTAssertEqual(FootballHapticMap.kind(for: .sucesso), .success)
        XCTAssertEqual(FootballHapticMap.kind(for: .aviso), .warning)
        XCTAssertEqual(FootballHapticMap.kind(for: .erro), .error)
        XCTAssertEqual(FootballHapticMap.kind(for: .gol), .impactHeavy)
    }

    func testCadaEventoTemVibracaoPropriaParaNaoSeConfundir() {
        let kinds = FootballHapticEvent.allCases.map { FootballHapticMap.kind(for: $0) }
        XCTAssertEqual(Set(kinds).count, FootballHapticEvent.allCases.count, "Dois eventos do jogo com a mesma vibração")
    }

    func testGolTemOImpactoMaisPesadoDoApp() {
        XCTAssertEqual(FootballHapticMap.kind(for: .gol), .impactHeavy)
        for event in FootballHapticEvent.allCases where event != .gol {
            XCTAssertNotEqual(FootballHapticMap.kind(for: event), .impactHeavy, "\(event) não pode usar o impacto de gol")
        }
    }
}
