import Foundation

// MARK: - Funcionalidades ligadas por build

/// Chaves de funcionalidade de um build. Trocar um valor aqui muda o que o jogador vê em todos os pontos de entrada.
enum FootballFeatureFlags {
    /// A Loja (módulos Pro) fica escondida nesta versão: os preços aparecem sem compra real ligada à App Store.
    /// O código da Loja continua no projeto. Para mostrá-la de novo, troque para `true`.
    static let storeVisible = false
}
