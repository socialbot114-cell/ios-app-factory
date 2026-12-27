import SwiftUI

/// Estado vazio de uma lista ou tela: símbolo, título, uma frase de apoio e, se houver, um botão que resolve.
/// Segue o visual atual do jogo (texto secundário sobre a superfície, sem cartão) e usa o botão secundário existente.
struct FootballEmptyState: View {
    let systemImage: String
    let title: String
    let message: String
    var actionTitle: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: FootballSpacing.md) {
            Image(systemName: systemImage)
                .font(.title.weight(.semibold))
                .foregroundStyle(FootballTheme.accent)
                .accessibilityHidden(true)
            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
                .accessibilityAddTraits(.isHeader)
            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            if let actionTitle, let action {
                Button(actionTitle, action: action)
                    .buttonStyle(FootballSecondaryButtonStyle())
                    .padding(.top, FootballSpacing.xs)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(FootballSpacing.lg)
        // `.contain` mantém o botão como elemento próprio. Com `.combine`, o texto e o botão virariam um rótulo só.
        .accessibilityElement(children: .contain)
    }
}
