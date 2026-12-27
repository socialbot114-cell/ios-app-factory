import Foundation

// MARK: - Fila única de decisões (item 14)

/// O que o treinador precisa resolver, numa única fila e na ordem de atenção.
///
/// Regra de ordem (pura, só lê o que `suggestions()` devolve):
/// 1. faixa de impacto (`FootballSuggestion.priority`: urgente, importante, bom fazer, rotina);
/// 2. dentro da faixa, quem vence antes (sem prazo vai para o fim da faixa);
/// 3. dentro do mesmo prazo, maior score;
/// 4. empate: ordem original de `suggestions()`.
struct FootballDecisionQueue: Equatable {
    /// Itens exibidos, no máximo `limit`, já na ordem de atenção.
    let items: [FootballSuggestion]
    /// O próximo item: o primeiro da fila inteira, mesmo que `limit` seja 0 (para o botão principal).
    let nextItem: FootballSuggestion?
    /// Quantas pendências existem no total, antes do corte.
    let totalCount: Int
    /// Limite efetivo (nunca negativo).
    let limit: Int

    /// Pendências que ficaram fora da lista exibida.
    var hiddenCount: Int { totalCount - items.count }

    /// `dueInDays`: dias até o prazo de cada sugestão, pelo `id`. Sugestão sem entrada não tem prazo.
    init(suggestions: [FootballSuggestion], dueInDays: [String: Int] = [:], limit: Int = 5) {
        var seen = Set<String>()
        let unique = suggestions.filter { seen.insert($0.id).inserted }
        let ordered = unique.enumerated().sorted { lhs, rhs in
            let left = lhs.element
            let right = rhs.element
            if left.priority != right.priority { return left.priority > right.priority }
            let leftDue = dueInDays[left.id] ?? Int.max
            let rightDue = dueInDays[right.id] ?? Int.max
            if leftDue != rightDue { return leftDue < rightDue }
            if left.score != right.score { return left.score > right.score }
            return lhs.offset < rhs.offset
        }.map(\.element)
        let cap = max(0, limit)
        self.items = Array(ordered.prefix(cap))
        self.nextItem = ordered.first
        self.totalCount = ordered.count
        self.limit = cap
    }

    /// Fila da carreira: usa `suggestions()` e os prazos da agenda.
    init(career: FootballCareer, limit: Int = 5) {
        let list = career.suggestions()
        self.init(suggestions: list, dueInDays: Self.dueInDays(career, suggestions: list), limit: limit)
    }

    /// Dias até o prazo de cada sugestão, com os ids que `suggestions()` usa.
    /// Contratos ganham o prefixo "contract-" sobre o id da agenda (que já começa com "contract-");
    /// as ofertas viram uma sugestão só ("offers"), com o prazo da primeira a vencer.
    static func dueInDays(_ career: FootballCareer, suggestions: [FootballSuggestion]) -> [String: Int] {
        var due: [String: Int] = [:]
        for item in career.agenda {
            switch item.kind {
            case .promise, .event:
                due[item.id] = item.daysRemaining
            case .contract:
                due["contract-" + item.id] = item.daysRemaining
            case .offer:
                due["offers"] = min(due["offers"] ?? Int.max, item.daysRemaining)
            case .commitment:
                break
            }
        }
        // Escalação e preparação só aparecem no dia do jogo: vencem hoje.
        for suggestion in suggestions where suggestion.id.hasPrefix("lineup-") || suggestion.id.hasPrefix("prep-") {
            due[suggestion.id] = 0
        }
        return due
    }
}
