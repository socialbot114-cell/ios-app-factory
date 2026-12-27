import SwiftUI

// MARK: - Vibração com ajuste

/// A vibração do jogo respeita a escolha do jogador em Ajustes. O padrão é ligada.
private struct FootballHapticsEnabledKey: EnvironmentKey {
    static let defaultValue = true
}

extension EnvironmentValues {
    var footballHapticsEnabled: Bool {
        get { self[FootballHapticsEnabledKey.self] }
        set { self[FootballHapticsEnabledKey.self] = newValue }
    }
}

private struct FootballHapticModifier<Trigger: Equatable>: ViewModifier {
    @Environment(\.footballHapticsEnabled) private var enabled
    let feedback: SensoryFeedback
    let trigger: Trigger

    func body(content: Content) -> some View {
        content.sensoryFeedback(trigger: trigger) { _, _ in enabled ? feedback : nil }
    }
}

extension View {
    /// Igual a `sensoryFeedback`, mas desliga com a opção "Vibração" de Ajustes.
    func footballHaptic<Trigger: Equatable>(_ feedback: SensoryFeedback, trigger: Trigger) -> some View {
        modifier(FootballHapticModifier(feedback: feedback, trigger: trigger))
    }

    /// Vibração pelo evento do jogo (ver `FootballHapticMap`). Também respeita a opção "Vibração" de Ajustes.
    func footballHaptic<Trigger: Equatable>(_ event: FootballHapticEvent, trigger: Trigger) -> some View {
        footballHaptic(FootballHapticMap.kind(for: event).sensoryFeedback, trigger: trigger)
    }
}

extension FootballHapticKind {
    /// Vibração do sistema para cada tipo. Os casos de `impact` são os que o app já usa.
    var sensoryFeedback: SensoryFeedback {
        switch self {
        case .selection: return .selection
        case .success: return .success
        case .warning: return .warning
        case .error: return .error
        case .impactLight: return .impact(weight: .light)
        case .impactMedium: return .impact(weight: .medium)
        case .impactHeavy: return .impact(weight: .heavy)
        }
    }
}
