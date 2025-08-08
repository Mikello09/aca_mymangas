//
//  MyMangasWidget.swift
//  MyMangasWidget
//
//  Created by Mikel Lopez Salazar on 4/8/25.
//

import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    
    func placeholder(in context: Context) -> UserEntry {
        UserEntry(date: Date(), user: nil)
    }

    func getSnapshot(in context: Context, completion: @escaping (UserEntry) -> Void) {
        let entry = UserEntry(date: Date(), user: loadUser())
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<UserEntry>) -> Void) {
        var entries: [UserEntry] = []
        let currentDate = Date()
        for hourOffset in 0..<5 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = UserEntry(date: entryDate, user: loadUser())
            entries.append(entry)
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }

    private func loadUser() -> User? {
        let defaults = UserDefaults(suiteName: "group.com.mymangas.www")
        if let data = defaults?.data(forKey: "user") {
            return try? JSONDecoder().decode(User.self, from: data)
        }
        return nil
    }
    
}

struct UserEntry: TimelineEntry {
    let date: Date
    let user: User?
}

struct MyMangasWidgetEntryView : View {
    @Environment(\.widgetFamily) var widgetFamily
    
    var entry: Provider.Entry

    let ITEM_HEIGHT: CGFloat = 40
    
    var body: some View {
        ZStack {
            if let user = entry.user {
                if user.collection.isEmpty {
                    Text("No mangas added 🤷🏻‍♂️")
                } else {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("My Mangas")
                            .font(.callout)
                        ForEach(user.collection.prefix(prefixForSize), id: \.self) { manga in
                            Link(destination: URL(string: "mymangas://manga/\(manga.manga.id)")!) {
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text("\(manga.manga.title ?? manga.manga.titleEnglish ?? manga.manga.titleJapanese ?? "")")
                                            .lineLimit(1)
                                        Text("\(manga.volumesOwned.count) volumnes")
                                    }
                                    Spacer()
                                    if let readingVolume = manga.readingVolume {
                                        Text("📚 \(readingVolume)")
                                    }
                                }
                                .frame(height: ITEM_HEIGHT)
                                .padding(4)
                                .background(RoundedRectangle(cornerRadius: 8).fill(Color.element))
                                .padding(4)
                            }
                        }
                        Spacer()
                    }
                }
            } else {
                Text("No logged user 🙋🏻‍♂️")
            }
        }
    }
    
    private var prefixForSize: Int {
        switch widgetFamily {
        case .systemSmall, .systemMedium: 2
        case .systemLarge: 5
        case .systemExtraLarge: 6
        default: 2
        }
    }
}

struct MyMangasWidget: Widget {
    let kind: String = "MyMangasWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            MyMangasWidgetEntryView(entry: entry)
                .containerBackground(.fill.tertiary, for: .widget)
        }
    }
}
