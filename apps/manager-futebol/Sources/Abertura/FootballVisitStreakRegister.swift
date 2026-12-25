import Foundation

extension FootballVisitStreak {
    static let stateKey = "football.visit.state.v1"

    /// Estado salvo; sem ele, parte das chaves antigas (só número e dia), para ninguém perder a sequência.
    static func loadState(defaults: UserDefaults = .standard) -> State {
        if let data = defaults.data(forKey: stateKey), let state = try? JSONDecoder().decode(State.self, from: data) {
            return state
        }
        return State(streak: defaults.integer(forKey: streakKey), lastDay: defaults.string(forKey: dayKey))
    }

    /// Registra a abertura de hoje e devolve a sequência atual, com a folga de 1 dia. Capturas e UI tests não registram nada.
    @discardableResult
    static func register(now: Date = Date(), defaults: UserDefaults = .standard, calendar: Calendar = .current) -> Int {
        if FactoryCapture.isUITesting || FactoryCapture.screen != nil { return 1 }
        let today = key(for: now, calendar: calendar)
        let before = calendar.date(byAdding: .day, value: -1, to: now) ?? now
        let beforeThat = calendar.date(byAdding: .day, value: -2, to: now) ?? now
        let state = loadState(defaults: defaults).registering(today: today, yesterday: key(for: before, calendar: calendar),
                                                              twoDaysAgo: key(for: beforeThat, calendar: calendar))
        if let data = try? JSONEncoder().encode(state) { defaults.set(data, forKey: stateKey) }
        // Chaves antigas continuam atualizadas: voltar a uma versão anterior não zera a sequência.
        defaults.set(state.streak, forKey: streakKey)
        defaults.set(today, forKey: dayKey)
        return state.streak
    }
}
