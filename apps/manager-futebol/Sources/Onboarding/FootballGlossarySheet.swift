import SwiftUI

/// Folha simples com os termos do jogo, em ordem alfabética. Quem a abre decide onde mostrar (Ajustes, por exemplo).
struct FootballGlossarySheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(FootballGlossary.entries) { entry in
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.term).font(.headline)
                    Text(entry.definition).font(.callout).foregroundStyle(.secondary)
                }
                .padding(.vertical, 2)
                .accessibilityElement(children: .combine)
            }
            .navigationTitle("Glossário")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Fechar") { dismiss() }
                }
            }
        }
        .accessibilityIdentifier("glossary-sheet")
    }
}
