import Foundation
import XCTest
@testable import ManagerFutebol

/// Um arquivo, uma classe: o filtro `FootballDecisionQueueTests` roda todos os testes desta frente.
final class FootballDecisionQueueTests: XCTestCase {
    private func career() -> FootballCareer {
        var career = FootballCareer(seed: 26)
        XCTAssertTrue(career.chooseClub(0))
        return career
    }

    private func suggestion(_ id: String, score: Int) -> FootballSuggestion {
        FootballSuggestion(id: id, title: id, detail: "", appID: "manager", symbol: "circle", score: score)
    }

    private func message(_ id: Int, season: Int = 1, matchDay: Int, kind: InboxKind = .general,
                         read: Bool = false, resolved: Bool = false, dismissed: Bool? = nil) -> InboxMessage {
        var message = InboxMessage(id: id, season: season, matchDay: matchDay, kind: kind, title: "Mensagem \(id)", body: "")
        message.isRead = read
        message.isResolved = resolved
        message.isDismissed = dismissed
        return message
    }

    private func notice(_ id: String, _ type: FootballNoticeType, day: Int, title: String, context: String? = nil) -> FootballNotice {
        FootballNotice(id: id, type: type, day: day, title: title, detail: "detalhe \(id)", symbol: "bell", context: context)
    }

    // MARK: Fila de decisões (item 14)

    func testQueueCapsItemsAndExposesTheNextOne() {
        let list = [suggestion("a", score: 30), suggestion("b", score: 90), suggestion("c", score: 60), suggestion("d", score: 10)]
        let queue = FootballDecisionQueue(suggestions: list, limit: 2)
        XCTAssertEqual(queue.items.map(\.id), ["b", "c"])
        XCTAssertEqual(queue.nextItem?.id, "b")
        XCTAssertEqual(queue.totalCount, 4)
        XCTAssertEqual(queue.hiddenCount, 2)
        XCTAssertEqual(queue.limit, 2)
    }

    func testDeadlinesOrderItemsInsideTheSameImpactBand() {
        // Todos na faixa 2 (score de 50 a 79): quem vence antes vem primeiro; sem prazo, vai para o fim da faixa.
        let list = [suggestion("late", score: 55), suggestion("soon", score: 52),
                    suggestion("overdue", score: 52), suggestion("none", score: 60)]
        let queue = FootballDecisionQueue(suggestions: list, dueInDays: ["late": 6, "soon": 1, "overdue": -2], limit: 10)
        XCTAssertEqual(queue.items.map(\.id), ["overdue", "soon", "late", "none"])
    }

    func testHigherImpactBandBeatsAnEarlierDeadline() {
        let list = [suggestion("routine", score: 3), suggestion("urgent", score: 85)]
        let queue = FootballDecisionQueue(suggestions: list, dueInDays: ["routine": 0])
        XCTAssertEqual(queue.items.map(\.id), ["urgent", "routine"])
    }

    func testEqualDeadlineFallsBackToScore() {
        let list = [suggestion("low", score: 52), suggestion("high", score: 70)]
        let queue = FootballDecisionQueue(suggestions: list, dueInDays: ["low": 2, "high": 2])
        XCTAssertEqual(queue.items.map(\.id), ["high", "low"])
    }

    func testLimitZeroKeepsNextItemAndNegativeLimitIsClamped() {
        let list = [suggestion("a", score: 30), suggestion("b", score: 90)]
        let none = FootballDecisionQueue(suggestions: list, limit: 0)
        XCTAssertTrue(none.items.isEmpty)
        XCTAssertEqual(none.nextItem?.id, "b")
        XCTAssertEqual(none.hiddenCount, 2)
        let negative = FootballDecisionQueue(suggestions: list, limit: -3)
        XCTAssertTrue(negative.items.isEmpty)
        XCTAssertEqual(negative.limit, 0)
    }

    func testEmptyQueueAndDuplicateIDsAreCountedOnce() {
        let empty = FootballDecisionQueue(suggestions: [])
        XCTAssertNil(empty.nextItem)
        XCTAssertTrue(empty.items.isEmpty)
        XCTAssertEqual(empty.totalCount, 0)
        let duplicated = FootballDecisionQueue(suggestions: [suggestion("a", score: 30), suggestion("a", score: 90)])
        XCTAssertEqual(duplicated.totalCount, 1)
        XCTAssertEqual(duplicated.nextItem?.score, 30, "Vale a primeira ocorrência da lista original")
    }

    func testCareerQueueFollowsSuggestionsAndAgendaDeadlines() {
        var game = career()
        game.world.events.pending = [WorldEvent(id: 92, templateID: "test", category: .board,
            season: game.season, matchDay: game.matchDayIndex, title: "Decisão urgente", body: "", choices: [],
            expiresWorldDay: game.worldDay + 1, defaultChoice: 0)]
        let suggestions = game.suggestions()
        let due = FootballDecisionQueue.dueInDays(game, suggestions: suggestions)
        XCTAssertEqual(due["event-92"], 1, "O prazo do acontecimento vem da agenda")

        let full = FootballDecisionQueue(career: game, limit: 1000)
        XCTAssertEqual(full.totalCount, suggestions.count)
        XCTAssertEqual(full.items.count, suggestions.count)
        XCTAssertEqual(full.nextItem, full.items.first)
        XCTAssertEqual(full.items.first { $0.id == "event-92" }?.priority, 3)
        for (left, right) in zip(full.items, full.items.dropFirst()) {
            XCTAssertGreaterThanOrEqual(left.priority, right.priority)
            if left.priority == right.priority {
                XCTAssertLessThanOrEqual(due[left.id] ?? Int.max, due[right.id] ?? Int.max)
            }
        }
        XCTAssertEqual(FootballDecisionQueue(career: game, limit: 3).items, Array(full.items.prefix(3)))
    }

    // MARK: Triagem de mensagens (item 15)

    func testGroupSeparatesPendingReplyFromInformational() {
        XCTAssertEqual(FootballMessageTriage.group(of: message(1, matchDay: 1, kind: .playerContract)), .needsResponse)
        XCTAssertEqual(FootballMessageTriage.group(of: message(2, matchDay: 1, kind: .offer)), .needsResponse)
        XCTAssertEqual(FootballMessageTriage.group(of: message(3, matchDay: 1, kind: .event)), .needsResponse)
        XCTAssertEqual(FootballMessageTriage.group(of: message(4, matchDay: 1, kind: .playerContract, resolved: true)), .informational)
        XCTAssertEqual(FootballMessageTriage.group(of: message(5, matchDay: 1, kind: .playerContract, dismissed: true)), .informational)
        XCTAssertEqual(FootballMessageTriage.group(of: message(6, matchDay: 1, kind: .general)), .informational)
    }

    func testNeedsResponseOldestFirstAndInformationalNewestFirst() {
        let triage = FootballMessageTriage(messages: [
            message(1, matchDay: 10, kind: .playerContract),
            message(2, matchDay: 3, kind: .offer),
            message(3, season: 2, matchDay: 1, kind: .event),
            message(4, matchDay: 2, kind: .general, read: true),
            message(5, matchDay: 9, kind: .general, read: true),
        ], season: 2, matchDay: 5)
        XCTAssertEqual(triage.needsResponse.map(\.id), [2, 1, 3])
        XCTAssertEqual(triage.informational.map(\.id), [5, 4])
    }

    func testArchivesOnlyReadInformationalMessagesOlderThanTheLimit() {
        let triage = FootballMessageTriage(messages: [
            message(10, matchDay: 5, kind: .general, read: true),          // lida há 15 dias: arquiva
            message(11, matchDay: 13, kind: .general, read: true),         // lida há exatamente 7 dias: fica
            message(12, matchDay: 12, kind: .general, read: true),         // lida há 8 dias: arquiva
            message(13, matchDay: 1, kind: .general),                      // não lida: fica
            message(14, matchDay: 1, kind: .playerContract, read: true),   // pede resposta: fica
            message(15, matchDay: 1, kind: .general, read: true, resolved: true), // informativa resolvida: arquiva
        ], season: 1, matchDay: 20)
        XCTAssertEqual(triage.archivable.sorted(), [10, 12, 15])
        XCTAssertEqual(triage.archiveAfterDays, 7)
    }

    func testReadDayOverridesArrivalAndInvalidLimitIsClamped() {
        let old = message(20, matchDay: 1, kind: .general, read: true)
        let withoutRecord = FootballMessageTriage(messages: [old], season: 1, matchDay: 20)
        XCTAssertEqual(withoutRecord.archivable, [20], "Sem data de leitura, conta desde a chegada")
        let withRecord = FootballMessageTriage(messages: [old], season: 1, matchDay: 20, readOnDay: [20: 19])
        XCTAssertEqual(withRecord.archivable, [], "Lida ontem: não arquiva")
        let clamped = FootballMessageTriage(messages: [old], season: 1, matchDay: 20, archiveAfterDays: -4)
        XCTAssertEqual(clamped.archiveAfterDays, 0)
        XCTAssertEqual(clamped.archivable, [20])
    }

    // MARK: Agrupamento de notificações (item 16 / CLR-02)

    func testSameTypeDayAndContextBecomeOneCountedGroup() {
        let groups = FootballNotificationGrouping.groups(from: [
            notice("z1", .upset, day: 4, title: "Zebra A", context: "na copa"),
            notice("z2", .upset, day: 4, title: "Zebra B", context: "na copa"),
            notice("z3", .upset, day: 4, title: "Zebra C", context: "na copa"),
        ])
        XCTAssertEqual(groups.count, 1)
        XCTAssertEqual(groups[0].title, "3 zebras na copa")
        XCTAssertEqual(groups[0].count, 3)
        XCTAssertEqual(groups[0].notices.map(\.id), ["z3", "z2", "z1"], "A entrada mais recente vem primeiro")
        XCTAssertEqual(groups[0].detail, "Mais recente: Zebra C")
    }

    func testDifferentContextStaysSeparateAndNewestDayComesFirst() {
        let groups = FootballNotificationGrouping.groups(from: [
            notice("z1", .upset, day: 4, title: "Zebra A", context: "na copa"),
            notice("z2", .upset, day: 4, title: "Zebra B", context: "na liga"),
            notice("z3", .upset, day: 5, title: "Zebra C", context: "na copa"),
        ])
        XCTAssertEqual(groups.map(\.title), ["Zebra C", "Zebra A", "Zebra B"])
        XCTAssertEqual(groups.map(\.day), [5, 4, 4])
    }

    func testSingleNoticeKeepsItsOwnTitleAndDetail() {
        let groups = FootballNotificationGrouping.groups(from: [notice("e1", .event, day: 2, title: "Proposta de patrocínio")])
        XCTAssertEqual(groups.count, 1)
        XCTAssertEqual(groups.first?.title, "Proposta de patrocínio")
        XCTAssertEqual(groups.first?.detail, "detalhe e1")
        XCTAssertEqual(groups.first?.count, 1)
    }

    func testNoTitleRepeatsInSequenceEvenWhenTitlesCollide() {
        let notices = [
            notice("m1", .message, day: 1, title: "Mensagem"), notice("m2", .message, day: 1, title: "Mensagem"),
            notice("m3", .message, day: 2, title: "Mensagem"), notice("m4", .message, day: 2, title: "Mensagem"),
            notice("s1", .social, day: 3, title: "Crise de imagem"), notice("f1", .finance, day: 3, title: "Crise de imagem"),
            notice("s2", .social, day: 4, title: "Crise de imagem"),
        ]
        let grouped = FootballNotificationGrouping.groups(from: notices)
        let titles = grouped.map(\.title)
        XCTAssertEqual(Set(titles).count, titles.count, "Títulos devem ser únicos: \(titles)")
        for (left, right) in zip(titles, titles.dropFirst()) {
            XCTAssertNotEqual(left, right)
        }
        XCTAssertEqual(grouped.reduce(0) { $0 + $1.count }, notices.count, "Nenhuma notificação se perde")
    }

    func testLargeBatchNeverRepeatsATitle() {
        var notices: [FootballNotice] = []
        var serial = 0
        for day in 1...6 {
            for type in FootballNoticeType.allCases {
                for slot in 0..<(day % 3 + 1) {
                    serial += 1
                    notices.append(notice("n\(serial)", type, day: day, title: "Aviso", context: slot % 2 == 0 ? nil : "na copa"))
                }
            }
        }
        let grouped = FootballNotificationGrouping.groups(from: notices)
        let titles = grouped.map(\.title)
        XCTAssertEqual(Set(titles).count, titles.count)
        for (left, right) in zip(titles, titles.dropFirst()) {
            XCTAssertNotEqual(left, right)
        }
        XCTAssertEqual(grouped.reduce(0) { $0 + $1.count }, notices.count)
    }

    // MARK: Progresso do ritual entre temporadas (item 19)

    func testEveryStepHasItsPositionAndFraction() {
        let steps = OffseasonStep.allCases
        XCTAssertEqual(steps.count, 8)
        XCTAssertEqual(FootballOffseasonProgress.total, 8)
        for (index, step) in steps.enumerated() {
            let progress = FootballOffseasonProgress(step: step)
            XCTAssertEqual(progress.number, index + 1)
            XCTAssertEqual(progress.label, "etapa \(index + 1) de 8")
            XCTAssertEqual(progress.fraction, Double(index + 1) / 8, accuracy: 0.0001)
            XCTAssertEqual(progress.title, step.title)
        }
        XCTAssertEqual(FootballOffseasonProgress(step: .review).label, "etapa 3 de 8")
        XCTAssertEqual(FootballOffseasonProgress(step: .endOfSeason).label, "etapa 1 de 8")
        XCTAssertEqual(FootballOffseasonProgress(step: .kickoff).fraction, 1, accuracy: 0.0001)
    }

    func testNextStepFollowsTheEnumOrderAndTheLastStepHasNone() {
        let steps = OffseasonStep.allCases
        for (index, step) in steps.dropLast().enumerated() {
            XCTAssertEqual(FootballOffseasonProgress(step: step).nextStep, steps[index + 1], "Depois de \(step.title)")
        }
        let last = FootballOffseasonProgress(step: .kickoff)
        XCTAssertNil(last.nextStep)
        XCTAssertNil(last.nextTitle)
        XCTAssertTrue(last.isLast)
        XCTAssertEqual(FootballOffseasonProgress(step: .holiday).nextTitle, "Patrocinador")
    }

    func testSkippedOptionalStepsAreJumped() {
        XCTAssertEqual(FootballOffseasonProgress(step: .review, skipped: [.iconPack]).nextStep, .holiday)
        XCTAssertEqual(FootballOffseasonProgress(step: .review, skipped: [.iconPack]).nextTitle, "Férias")
        XCTAssertEqual(FootballOffseasonProgress(step: .holiday, skipped: [.sponsor]).nextStep, .preseason)
        XCTAssertEqual(FootballOffseasonProgress(step: .iconPack, skipped: [.iconPack]).nextStep, .holiday)
        XCTAssertEqual(FootballOffseasonProgress(step: .endOfSeason, skipped: [.contracts]).nextStep, .review)
    }

    func testCareerProgressReadsTheRealFlow() {
        XCTAssertNil(FootballOffseasonProgress(career: career()), "Fora do ritual não há progresso")
        var noSponsor = FootballCareer.offseasonPreview(at: .holiday)
        noSponsor.sponsorOffers = []
        let progress = FootballOffseasonProgress(career: noSponsor)
        XCTAssertEqual(progress?.step, .holiday)
        XCTAssertEqual(progress?.label, "etapa 5 de 8")
        XCTAssertEqual(progress?.skipped.contains(.sponsor), true)
        XCTAssertEqual(progress?.nextStep, .preseason, "Sem proposta de patrocínio, a etapa é pulada")
    }
}
