/// Momentos do jogo que pedem vibração, em linguagem de jogo. Não sabe nada de SwiftUI:
/// a tradução para `SensoryFeedback` fica em Sources/Compartilhado/FootballHaptics.swift.
enum FootballHapticEvent: CaseIterable {
    /// Escolha de jogador, aba ou opção: toque leve e seco.
    case selecao
    /// Algo deu certo: proposta aceita, título, vitória ao fim do jogo.
    case sucesso
    /// Atenção sem perda: cartão vermelho, lesão, alerta da diretoria.
    case aviso
    /// Algo falhou: ação recusada, operação que não pôde ser concluída.
    case erro
    /// Gol: o impacto mais forte do app, para o momento do placar.
    case gol
}

/// Tipo de vibração, sem dependência do SwiftUI. Cada caso tem um equivalente em `SensoryFeedback`.
enum FootballHapticKind: Equatable {
    case selection
    case success
    case warning
    case error
    case impactLight
    case impactMedium
    case impactHeavy
}

/// Mapa fixo de evento para vibração. Mudar um caso aqui muda o app inteiro que usa o evento.
enum FootballHapticMap {
    static func kind(for event: FootballHapticEvent) -> FootballHapticKind {
        switch event {
        case .selecao: return .selection
        case .sucesso: return .success
        case .aviso: return .warning
        case .erro: return .error
        case .gol: return .impactHeavy
        }
    }
}
