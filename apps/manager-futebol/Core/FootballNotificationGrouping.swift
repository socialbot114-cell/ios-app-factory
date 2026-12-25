import Foundation

// MARK: - Agrupamento de notificações (item 16 / CLR-02)

/// Tipo de notificação para agrupar. Ex.: três zebras no mesmo dia e na mesma competição viram "3 zebras na copa".
enum FootballNoticeType: String, CaseIterable, Equatable {
    case upset, offer, message, event, injury, finance, social, other

    var singular: String {
        switch self {
        case .upset: return "zebra"
        case .offer: return "proposta"
        case .message: return "mensagem"
        case .event: return "acontecimento"
        case .injury: return "lesão"
        case .finance: return "aviso financeiro"
        case .social: return "menção"
        case .other: return "aviso"
        }
    }

    var plural: String {
        switch self {
        case .upset: return "zebras"
        case .offer: return "propostas"
        case .message: return "mensagens"
        case .event: return "acontecimentos"
        case .injury: return "lesões"
        case .finance: return "avisos financeiros"
        case .social: return "menções"
        case .other: return "avisos"
        }
    }
}

/// Uma notificação antes do agrupamento. A ordem de entrada é cronológica: a última entrada é a mais recente.
struct FootballNotice: Equatable, Identifiable {
    let id: String
    let type: FootballNoticeType
    /// Dia absoluto do calendário em que chegou; o agrupamento usa o dia.
    let day: Int
    let title: String
    var detail = ""
    var symbol = "bell.fill"
    /// Competição ou contexto já com a preposição ("na copa"). Separa grupos de contextos diferentes.
    var context: String? = nil
}

/// Um grupo de notificações do mesmo tipo, dia e contexto.
/// Com uma notificação só, o grupo mantém o título e o detalhe dela.
struct FootballNotificationGroup: Equatable, Identifiable {
    let id: String
    let type: FootballNoticeType
    let day: Int
    let context: String?
    /// Da mais recente para a mais antiga.
    let notices: [FootballNotice]
    /// Título exibido. É único na lista inteira, então nunca se repete em sequência.
    let title: String
    let detail: String
    let symbol: String

    var count: Int { notices.count }
}

/// Agrupa notificações por tipo, dia e contexto e garante que nenhum título se repita.
enum FootballNotificationGrouping {
    /// Grupos do dia mais recente para o mais antigo; no mesmo dia, pela ordem dos tipos.
    ///
    /// Títulos: grupo de uma notificação usa o título dela. Títulos iguais em dias diferentes ganham " · dia N".
    /// Se mesmo assim ainda houver repetição, o segundo ganha " (2)", " (3)" e assim por diante.
    static func groups(from notices: [FootballNotice]) -> [FootballNotificationGroup] {
        var order: [GroupKey] = []
        var buckets: [GroupKey: [FootballNotice]] = [:]
        var seen = Set<String>()
        for notice in notices where seen.insert(notice.id).inserted {
            let key = GroupKey(type: notice.type, day: notice.day, context: notice.context.flatMap { $0.isEmpty ? nil : $0 })
            if buckets[key] == nil { order.append(key) }
            buckets[key, default: []].append(notice)
        }

        let drafts: [Draft] = order.enumerated().map { index, key in
            let newestFirst = Array((buckets[key] ?? []).reversed())
            let newest = newestFirst[0]
            let title: String
            let detail: String
            if newestFirst.count == 1 {
                title = newest.title
                detail = newest.detail
            } else {
                let suffix = key.context.map { " \($0)" } ?? ""
                title = "\(newestFirst.count) \(key.type.plural)\(suffix)"
                detail = "Mais recente: \(newest.title)"
            }
            return Draft(key: key, order: index, notices: newestFirst, title: title, detail: detail, symbol: newest.symbol)
        }.sorted { lhs, rhs in
            if lhs.key.day != rhs.key.day { return lhs.key.day > rhs.key.day }
            let leftType = FootballNoticeType.allCases.firstIndex(of: lhs.key.type) ?? 0
            let rightType = FootballNoticeType.allCases.firstIndex(of: rhs.key.type) ?? 0
            if leftType != rightType { return leftType < rightType }
            if (lhs.key.context ?? "") != (rhs.key.context ?? "") { return (lhs.key.context ?? "") < (rhs.key.context ?? "") }
            return lhs.order < rhs.order
        }

        // Passo 1: títulos iguais em dias diferentes ganham o dia.
        var counts: [String: Int] = [:]
        for draft in drafts { counts[draft.title, default: 0] += 1 }
        // Passo 2: se ainda sobrar repetição, numera a partir da segunda ocorrência.
        var used = Set<String>()
        return drafts.map { draft in
            let base = counts[draft.title, default: 0] > 1 ? "\(draft.title) · dia \(draft.key.day)" : draft.title
            var candidate = base
            var number = 2
            while used.contains(candidate) {
                candidate = "\(base) (\(number))"
                number += 1
            }
            used.insert(candidate)
            return FootballNotificationGroup(id: draft.key.identifier, type: draft.key.type, day: draft.key.day, context: draft.key.context,
                                             notices: draft.notices, title: candidate, detail: draft.detail, symbol: draft.symbol)
        }
    }

    private struct GroupKey: Hashable {
        let type: FootballNoticeType
        let day: Int
        let context: String?

        var identifier: String { "\(type.rawValue)|\(day)|\(context ?? "")" }
    }

    private struct Draft {
        let key: GroupKey
        let order: Int
        let notices: [FootballNotice]
        let title: String
        let detail: String
        let symbol: String
    }
}
