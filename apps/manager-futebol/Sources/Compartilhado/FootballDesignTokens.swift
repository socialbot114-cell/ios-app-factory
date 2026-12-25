import SwiftUI

// MARK: - Espaçamento, raios e sombras

// Nomes para os valores que o app já usa. Trocar um número solto por um token só quando o valor for o mesmo:
// a aparência não muda. Espaçamentos fora da escala (10, 14, 18, 20 e outros) continuam como estão.

/// Escala de espaçamento: 4, 8, 12, 16, 24 e 32 pontos.
enum FootballSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 24
    static let xxl: CGFloat = 32
}

/// Raios de canto. O app usa `.continuous` em quase todos.
enum FootballRadius {
    /// Selos pequenos, como V, E e D da sequência de resultados.
    static let tiny: CGFloat = 4
    /// Linha destacada da tabela e pequenos blocos.
    static let small: CGFloat = 8
    static let medium: CGFloat = 12
    /// Botões retangulares e faixas.
    static let large: CGFloat = 16
    /// Cartões de métrica.
    static let card: CGFloat = 18
    /// Painéis grandes.
    static let panel: CGFloat = 22
}

/// Sombra com nome. Aplique com `.footballShadow(_:)`.
struct FootballShadowStyle {
    let color: Color
    let radius: CGFloat
    let y: CGFloat
}

enum FootballShadow {
    /// Cartão pequeno sobre a superfície.
    static let soft = FootballShadowStyle(color: .black.opacity(0.14), radius: 8, y: 3)
    /// Banner ou faixa flutuante.
    static let raised = FootballShadowStyle(color: .black.opacity(0.25), radius: 12, y: 4)
    /// Brilho dourado de conquista ou destaque.
    static let gold = FootballShadowStyle(color: FootballTheme.gold.opacity(0.5), radius: 18, y: 0)
}

extension View {
    func footballShadow(_ style: FootballShadowStyle) -> some View {
        shadow(color: style.color, radius: style.radius, x: 0, y: style.y)
    }
}

// MARK: - Números e contadores

extension View {
    /// Números do jogo (placar, caixa, tabela): algarismos de largura fixa, para as colunas não tremerem,
    /// e fonte arredondada, a mesma família dos títulos do app. Aplique no `Text` do número.
    func footballNumber(_ style: Font.TextStyle = .body, weight: Font.Weight = .bold) -> some View {
        font(.system(style, design: .rounded, weight: weight).monospacedDigit())
    }

    /// Anima a troca de um número (saldo, placar, contagem). Use no `Text` que mostra o número.
    /// Com "Reduzir movimento" ligado, o número troca direto.
    func footballCounter<Value: Equatable>(_ value: Value) -> some View {
        modifier(FootballCounterModifier(value: value))
    }
}

private struct FootballCounterModifier<Value: Equatable>: ViewModifier {
    let value: Value
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func body(content: Content) -> some View {
        content
            .contentTransition(reduceMotion ? ContentTransition.identity : ContentTransition.numericText())
            .animation(reduceMotion ? nil : Animation.snappy, value: value)
    }
}
