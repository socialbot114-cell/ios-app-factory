import Foundation

/// Conquista ainda não desbloqueada com progresso numérico (vem de `FootballCareer.achievementProgress`).
/// O modelo não tem camadas (bronze/prata/ouro): cada conquista é uma só, então só há fração.
struct AchievementProgressEntry: Equatable, Identifiable {
    let achievement: Achievement
    let current: Int
    let target: Int

    var id: String { achievement.rawValue }
    var fraction: Double { Double(current) / Double(target) }
    var remaining: Int { target - current }
}

extension FootballCareer {
    /// As conquistas mais perto de completar: não desbloqueadas, com progresso numérico, já começadas e ainda não completas.
    /// Ordem: maior fração primeiro; empate pelo que falta menos; por último pela ordem da enum `Achievement`.
    func closestAchievements(limit: Int = 3) -> [AchievementProgressEntry] {
        let candidates: [(order: Int, entry: AchievementProgressEntry)] = Achievement.allCases.enumerated().compactMap { order, achievement in
            guard !isUnlocked(achievement), let progress = achievementProgress(achievement),
                  progress.target > 0, progress.current > 0, progress.current < progress.target else { return nil }
            return (order, AchievementProgressEntry(achievement: achievement, current: progress.current, target: progress.target))
        }
        let sorted = candidates.sorted { lhs, rhs in
            if lhs.entry.fraction != rhs.entry.fraction { return lhs.entry.fraction > rhs.entry.fraction }
            if lhs.entry.remaining != rhs.entry.remaining { return lhs.entry.remaining < rhs.entry.remaining }
            return lhs.order < rhs.order
        }
        return sorted.prefix(max(0, limit)).map(\.entry)
    }
}
