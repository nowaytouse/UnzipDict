import Foundation

enum L10n {
    static let english = load("en")
    static let chinese = load("zh-CN")

    static func catalog(for language: String?) -> [String: String] {
        language?.lowercased().split(separator: "-").first == "zh" ? chinese : english
    }

    static func text(_ key: String, _ arguments: CVarArg...) -> String {
        let catalog = catalog(for: Locale.preferredLanguages.first)
        let value = catalog[key] ?? english[key] ?? key
        return arguments.isEmpty ? value : String(format: value, arguments: arguments)
    }

    private static func load(_ language: String) -> [String: String] {
        guard let url = Bundle.module.url(forResource: language, withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let catalog = try? JSONDecoder().decode([String: String].self, from: data) else {
            return [:]
        }
        return catalog
    }
}
