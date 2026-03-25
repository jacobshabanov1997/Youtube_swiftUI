import SwiftUI

final class FeedService {
    
    static let shared = FeedService()
    private init() {}
    
    // MARK: - Private Mock data
    
    private let categories = [
        "Mixes", "Music", "Graphics", "Swift",
        "iOS Dev", "Gaming", "News", "Live"
    ]
    
    private let videoTitles: [String] = [
        "Swift с нуля до мидла - полный курс для начинающих iOS разработчиков",
        "UIKit AutoLayout без StoryBoard - верстаем всё в коде",
        "SwiftUI в 2025: что нового и зачем учить прямо сейчас",
        "MVVM + Combine: архитектура реального iOS приложения",
        "Core Data vs SwiftData - что выбрать в 2025 году",
        "Async/Await в Swift - полное руководство с примерами",
        "iOS 18: новые фичи которые должен знать каждый разработчик",
        "SnapKit туториал — верстаем сложные лейауты без боли",
        "Анимации в SwiftUI — от простого к продвинутому",
        "Работа с сетью: URLSession + async/await на практике",
        "Unit тестирование iOS приложений — с нуля до уверенного тестировщика",
        "Git для iOS разработчика — рабочий воркфлоу команды",
        "Clean Architecture в iOS — VIPER vs MVVM детальное сравнение",
        "Публикация в App Store — пошаговое руководство 2025",
        "SwiftUI NavigationStack — как правильно организовать переходы",
        "Оптимизация производительности iOS приложений с Instruments",
        "Dependency Injection в Swift — без сторонних библиотек",
        "Protocol-Oriented Programming в Swift на реальных примерах",
        "Работа с Core Location и MapKit — создаём навигацию",
        "Push уведомления в iOS от А до Я — FCM и APNs",
        "Combine Framework — реактивное программирование в iOS",
        "SwiftData туториал — новая база данных от Apple",
        "Как пройти собеседование в iOS разработку в 2025",
        "MVP vs MVVM — что лучше для вашего iOS проекта",
        "Создаём свой Design System компонентов в SwiftUI",
        "Тёмная тема в iOS приложении — правильная реализация",
        "Локализация iOS приложения — поддержка нескольких языков",
        "Crash Free Rate — как избежать крашей и что делать если они есть",
        "Instruments — профилирование и оптимизация iOS приложений",
        "Модульная архитектура в большом iOS проекте",
        "SwiftUI List и LazyVStack — что и когда использовать",
        "AsyncImage и кэширование изображений в iOS",
        "Разбор leetcode задач на Swift — готовимся к интервью",
        "iOS безопасность — Keychain, Face ID и защита данных",
        "Мультипоточность в Swift — GCD vs async/await сравнение",
        "Создаём библиотеку SwiftUI компонентов с нуля",
        "Как читать документацию Apple и не сходить с ума",
        "CarPlay разработка — создаём приложение для автомобиля",
        "WidgetKit туториал — создаём виджеты для iOS",
        "App Clips — когда и зачем их использовать в проекте",
        "Top 10 ошибок начинающих iOS разработчиков",
        "Как я получил первую работу iOS разработчиком без опыта",
        "Полный обзор WWDC 2025 — что важно для iOS разработчика",
        "SwiftUI Charts — визуализация данных в iOS приложениях",
        "Accessibility в iOS — делаем приложение доступным для всех",
        "Создаём клон Instagram на SwiftUI — весь процесс",
        "Монетизация iOS приложений — In-App Purchases 2025",
        "Самые полезные расширения Xcode которые надо установить",
        "Vision Framework — распознавание объектов в iOS",
        "CoreML — машинное обучение в iOS приложении на практике"
    ]
    
    private let channelNames = [
        "iOS Academy", "Swift Hero", "Code with Chris",
        "Kavsoft", "Sean Allen", "Stewart Lynch",
        "Paul Hudson", "Azamsharp", "LetsBuildThatApp",
        "Лев Обухов", "Роман iOS", "Denis Dev",
        "Артём Swift", "iOS Ninja", "SwiftMaster"
    ]
    
    private let channelColors: [Color] = [
        .red, .blue, .green, .orange, .purple,
        .teal, .pink, .indigo, .cyan, .brown
    ]
    
    private let thumbnailColorPairs: [[Color]] = [
        [.blue, .purple],
        [.orange, .yellow],
        [Color(red: 0.1, green: 0.7, blue: 0.5), .teal],
        [.red, .orange],
        [.purple, .pink],
        [.teal, .blue],
        [.indigo, .purple],
        [.pink, .red],
        [Color(red: 0.0, green: 0.7, blue: 0.9), .blue],
        [.yellow, Color(red: 0.2, green: 0.8, blue: 0.3)],
        [Color(red: 0.8, green: 0.1, blue: 0.3), .purple],
        [.brown, .orange]
    ]
    
    private let durations = [
        "8:24", "12:47", "5:33", "23:18", "1:04:52",
        "15:22", "9:11", "31:05", "7:44", "18:30",
        "45:12", "11:08", "6:59", "27:33", "3:45"
    ]
    
    private let dates = [
        "2 янв. 2025 г.", "15 февр. 2025 г.", "3 марта 2025 г.",
        "20 апр. 2025 г.", "7 мая 2025 г.", "12 июня 2025 г.",
        "8 июля 2025 г.", "25 авг. 2025 г.", "6 сент. 2025 г.",
        "14 окт. 2025 г.", "2 нояб. 2025 г.", "18 дек. 2025 г."
    ]
    
    private let shortTitles = [
        "Убери такие фразы из резюме программиста или фильтришься",
        "Всегда заполняй последнее место работы в резюме — ПОЧЕМУ?",
        "3 вещи которые убивают твоё резюме джуна",
        "Как объяснить Gap год в резюме разработчика",
        "Почему рекрутеры игнорируют твоё резюме",
        "Идеальное сопроводительное письмо для iOS вакансии",
        "Как отвечать на вопрос про зарплату на собеседовании",
        "5 красных флагов на собеседовании в IT компанию",
        "Что спросить у работодателя в конце собеседования",
        "Один трюк который делает твоё резюме заметным",
    ]
    
    private let shortChannelNames = [
        "Роман", "Лев Карьера", "iOS Jobs", "Dev Career",
        "Артём HR", "Катя Рекрутер", "Jobs IT",
        "Найти Работу", "Swift Career", "IT Resume"
    ]
    
    private let shortColorPairs: [[Color]] = [
        [Color(red: 0.08, green: 0.08, blue: 0.18), Color(red: 0.25, green: 0.08, blue: 0.35)],
        [Color(red: 0.05, green: 0.05, blue: 0.12), Color(red: 0.18, green: 0.08, blue: 0.28)],
        [Color(red: 0.12, green: 0.04, blue: 0.04), Color(red: 0.35, green: 0.08, blue: 0.08)],
        [Color(red: 0.04, green: 0.12, blue: 0.04), Color(red: 0.08, green: 0.28, blue: 0.12)],
        [Color(red: 0.08, green: 0.08, blue: 0.08), Color(red: 0.25, green: 0.25, blue: 0.08)],
        [Color(red: 0.0, green: 0.08, blue: 0.18), Color(red: 0.0, green: 0.18, blue: 0.38)],
        [Color(red: 0.18, green: 0.0, blue: 0.08), Color(red: 0.35, green: 0.0, blue: 0.25)],
        [Color(red: 0.08, green: 0.0, blue: 0.25), Color(red: 0.18, green: 0.0, blue: 0.45)],
        [Color(red: 0.0, green: 0.18, blue: 0.18), Color(red: 0.0, green: 0.28, blue: 0.28)],
        [Color(red: 0.12, green: 0.12, blue: 0.0), Color(red: 0.28, green: 0.18, blue: 0.0)]
    ]
    
// MARK: - Public API
    
    func fetchFilterChips() -> [FilterChip] {
            ["All", "Mixes", "Music", "Swift", "iOS Dev", "Gaming", "News", "Live"]
                .map { FilterChip(title: $0) }
        }

        func fetchVideos() -> [Video] {
            (0..<50).map { index in
                let channelIndex = index % channelNames.count
                let name = channelNames[channelIndex]
                return Video(
                    title: videoTitles[index % videoTitles.count],
                    channelName: name,
                    channelInitial: String(name.prefix(1)),
                    channelColor: channelColors[channelIndex % channelColors.count],
                    viewCount: [4_800, 12_000, 99_965, 245_000, 1_200_000, 3_400_000][index % 6],
                    publishedDate: dates[index % dates.count],
                    thumbnailColors: thumbnailColorPairs[index % thumbnailColorPairs.count],
                    category: categories[index % categories.count],
                    duration: durations[index % durations.count]
                )
            }
        }

        func fetchShorts() -> [Short] {
            (0..<10).map { index in
                Short(
                    title: shortTitles[index % shortTitles.count],
                    channelName: shortChannelNames[index % shortChannelNames.count],
                    viewCount: [2_400_000, 8_100_000, 24_000_000, 1_500_000, 6_700_000][index % 5],
                    likeCount: [45_000, 120_000, 245_000, 18_000, 89_000][index % 5],
                    commentCount: [952, 3_400, 7_800, 420, 1_250][index % 5],
                    backgroundColors: shortColorPairs[index % shortColorPairs.count]
                )
            }
        }
    }
