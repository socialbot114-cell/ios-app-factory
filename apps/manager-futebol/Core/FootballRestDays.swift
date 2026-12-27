import Foundation

/// Helpers puros de descanso, contagem regressiva e horário pós-jogo. Sem SwiftUI: a UI só chama.
/// Usam o calendário fixo de `FootballCalendarClock`, então o resultado é o mesmo em qualquer aparelho.
enum FootballRestDays {
    /// Dias de descanso entre dois dias de jogo da mesma temporada.
    /// Domingo → quarta dá 2 dias; quarta → domingo dá 3. Nunca negativo (mesmo dia ou ordem invertida dão 0).
    static func restDays(season: Int, fromMatchDay: Int, toMatchDay: Int) -> Int {
        let from = FootballCalendarClock.day(season: season, matchDay: fromMatchDay)
        let to = FootballCalendarClock.day(season: season, matchDay: toMatchDay)
        return max(0, FootballCalendarClock.daysBetween(from, to) - 1)
    }

    /// "3 dias de descanso", "1 dia de descanso", "sem descanso".
    static func restDaysText(_ days: Int) -> String {
        days <= 0 ? "sem descanso" : FootballFormat.plural(days, "dia de descanso", "dias de descanso")
    }

    /// Dia e mês curtos, sem dia da semana: "12 jul".
    static func shortDate(_ date: Date) -> String {
        "\(FootballCalendarClock.calendar.component(.day, from: date)) \(FootballCalendarClock.monthShort(date))"
    }

    /// Contagem até um dia, a partir de "agora": "hoje", "amanhã", "em 7 dias".
    /// Datas já passadas ganham "ontem" e "há 3 dias", para nunca sair "em -3 dias".
    static func countdownText(to target: Date, from now: Date) -> String {
        let days = FootballCalendarClock.daysBetween(now, target)
        if days == 0 { return "hoje" }
        if days == 1 { return "amanhã" }
        if days > 1 { return "em \(days) dias" }
        if days == -1 { return "ontem" }
        return "há \(-days) dias"
    }

    /// Horário do celular depois da partida: 19:00 no domingo; no meio de semana (bola às 21:30), 23:30.
    /// Assim o relógio não volta a 07:30 depois do jogo, e nunca mostra um horário anterior à bola rolando.
    static func postMatchMoment(season: Int, matchDay index: Int) -> Date {
        let midweek = FootballSeason.calendar.indices.contains(index) && FootballSeason.calendar[index].isMidweek
        return FootballCalendarClock.moment(season: season, matchDay: index,
                                            hour: midweek ? 23 : 19, minute: midweek ? 30 : 0)
    }
}
