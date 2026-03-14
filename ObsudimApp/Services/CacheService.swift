import SwiftUI

func save<T: Codable>(_ value: T, key: String) {
    if let data = try? JSONEncoder().encode(value) {
        UserDefaults.standard.set(data, forKey: key)
    }
}

func load<T: Codable>(_ type: T.Type, key: String) -> T? {
    guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
    return try? JSONDecoder().decode(type, from: data)
}

// сохранить
//      save(profile, key: "profile")

// загрузить
//      let profile: ProfileInfo? = load(ProfileInfo.self, key: "profile")
