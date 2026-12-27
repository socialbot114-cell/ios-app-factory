import Foundation

/// Sequência de dias em que o app foi aberto: vira um selo pequeno na sala de espera.
/// O registro no UserDefaults fica em Sources (ver `FootballVisitStreak.register`), para esta parte rodar no Linux.
///
/// Regras do perdão (folga):
/// - Cada folga deixa passar UM dia sem abrir o app sem quebrar a sequência. O dia pulado não soma.
/// - Usar a folga a gasta. Ela volta sozinha a cada 7 dias de sequência (múltiplos de 7).
/// - Dois dias seguidos sem abrir, ou um dia pulado sem folga disponível, recomeçam em 1, já com a folga cheia.
enum FootballVisitStreak {
    static let streakKey = "football.visit.streak.v1"
    static let dayKey = "football.visit.lastDay.v1"
    /// A cada quantos dias de sequência a folga volta.
    static let graceCycle = 7

    static func key(for date: Date, calendar: Calendar = .current) -> String {
        let parts = calendar.dateComponents([.year, .month, .day], from: date)
        return String(format: "%04d-%02d-%02d", parts.year ?? 0, parts.month ?? 0, parts.day ?? 0)
    }

    /// Regra pura: mesmo dia mantém, dia seguinte soma, qualquer outro recomeça em 1.
    static func next(streak: Int, lastDay: String?, today: String, yesterday: String) -> Int {
        guard let lastDay else { return 1 }
        if lastDay == today { return max(1, streak) }
        if lastDay == yesterday { return max(1, streak) + 1 }
        return 1
    }

    /// Estado completo com a folga. Todo campo novo tem padrão, então save antigo (só número e dia) decodifica igual.
    struct State: Codable, Equatable {
        var streak: Int = 0
        var lastDay: String? = nil
        /// Verdadeiro quando a próxima falha ainda pode ser perdoada.
        var graceAvailable: Bool = true

        init(streak: Int = 0, lastDay: String? = nil, graceAvailable: Bool = true) {
            self.streak = streak
            self.lastDay = lastDay
            self.graceAvailable = graceAvailable
        }

        private enum CodingKeys: String, CodingKey { case streak, lastDay, graceAvailable }

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            streak = try container.decodeIfPresent(Int.self, forKey: .streak) ?? 0
            lastDay = try container.decodeIfPresent(String.self, forKey: .lastDay)
            graceAvailable = try container.decodeIfPresent(Bool.self, forKey: .graceAvailable) ?? true
        }

        /// Registra a abertura de hoje. `yesterday` e `twoDaysAgo` são as chaves dos dois dias anteriores.
        func registering(today: String, yesterday: String, twoDaysAgo: String) -> State {
            guard let lastDay else { return State(streak: 1, lastDay: today, graceAvailable: true) }
            if lastDay == today { return self }
            let consecutive = lastDay == yesterday
            let forgiven = !consecutive && lastDay == twoDaysAgo && graceAvailable
            guard consecutive || forgiven else { return State(streak: 1, lastDay: today, graceAvailable: true) }
            let streak = max(1, self.streak) + 1
            let grace = (consecutive && graceAvailable) || streak % FootballVisitStreak.graceCycle == 0
            return State(streak: streak, lastDay: today, graceAvailable: grace)
        }
    }
}
