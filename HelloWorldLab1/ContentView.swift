import Foundation
import SwiftUI

struct ContentView: View {
    @State private var showDetails = false
    @State private var visits = 0

    private let profile = Profile(lab: 1, task: 7, greeting: .custom(makeGreeting()))
    private let topics = topicsText()
    private let optionalInfo = optionalText()
    private let memoryInfo = memoryText()

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Image(systemName: "swift")
                    .font(.system(size: 56))
                    .foregroundStyle(.orange)

                Text(profile.title)
                    .font(.system(size: 36, weight: .bold))
                    .multilineTextAlignment(.center)

                Text("Лабораторна №\(profile.lab), завдання \(profile.task)")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                Button(showDetails ? "Сховати деталі" : "Показати деталі") {
                    showDetails.toggle()
                }
                .buttonStyle(.borderedProminent)

                if showDetails {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Що є в застосунку")
                            .font(.headline)

                        Text("Привітання формує makeGreeting() з параметрами за замовчуванням, дані описані структурою Profile та enum Greeting.")
                        Text("Функції вищого порядку: \(topics)")
                        Text("Опціонали: \(optionalInfo)")
                        Text("ARC: \(memoryInfo)")
                        Text("Екран відкрито \(visits) раз(ів).")
                    }
                    .font(.footnote)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(
                        Color(uiColor: .secondarySystemGroupedBackground),
                        in: RoundedRectangle(cornerRadius: 12)
                    )
                }
            }
            .padding(24)
        }
        .onAppear {
            visits += 1
            print("екран відкрито: \(visits)")

            let next = makeCounter()
            print("лічильник: \(next()), \(next())")

            runObserverDemo()
        }
    }
}

enum Greeting {
    case helloWord
    case custom(String)

    var text: String {
        switch self {
        case .helloWord:
            return "Hello word"
        case .custom(let text):
            return text
        }
    }
}

struct Profile {
    let lab: Int
    let task: Int
    let greeting: Greeting

    var title: String {
        greeting.text
    }
}

func makeGreeting(_ hello: String = "Привіт", _ audience: String = "iOS") -> String {
    return "\(hello), \(audience)!"
}

func topicsText() -> String {
    let topics = [
        "змінні", "константи", "типи даних", "enum", "struct",
        "class", "функції", "замикання", "опціонали", "ARC"
    ]
    let upper = topics.map { $0.uppercased() }.sorted()
    let total = upper.reduce(0) { $0 + $1.count }
    let first = upper.prefix(3).joined(separator: ", ")

    return "\(upper.count) тем: \(first)… (символів: \(total))"
}

func makeCounter() -> () -> Int {
    var count = 0
    return {
        count += 1
        return count
    }
}

struct Address {
    var city: String?
}

struct Person {
    var address: Address?
}

func optionalText() -> String {
    let nick: String? = nil
    let name = nick ?? "iOS-розробник"

    var city: String? = "Київ"
    let cityText: String
    if let city = city {
        cityText = city
    } else {
        cityText = "невідоме місто"
    }

    city = nil
    let emptyCity = city ?? "не вказано"

    let person: Person? = Person(address: Address(city: "Львів"))
    let chainCity = person?.address?.city ?? "невідоме місто"

    return "ім'я: \(name), місто: \(cityText), після скидання: \(emptyCity), chaining: \(chainCity)"
}

class Mentor {
    let name: String
    var student: Student?

    init(name: String) {
        self.name = name
    }

    deinit {
        print("Mentor \(name) видалено")
    }
}

class Student {
    let name: String
    weak var mentor: Mentor?
    var badge: Badge?

    init(name: String) {
        self.name = name
    }

    deinit {
        print("Student \(name) видалено")
    }
}

class Badge {
    let title: String
    unowned let owner: Student

    init(title: String, owner: Student) {
        self.title = title
        self.owner = owner
    }

    deinit {
        print("Badge \(title) видалено")
    }
}

func memoryText() -> String {
    var mentor: Mentor? = Mentor(name: "Наставник")
    var student: Student? = Student(name: "Студент")

    mentor?.student = student
    student?.mentor = mentor

    if let student = student {
        student.badge = Badge(title: "iOS Lab 1", owner: student)
    }

    let before = "наставник: \(student?.mentor?.name ?? "немає"), бейдж: \(student?.badge?.title ?? "немає")"

    mentor = nil
    let after = student?.mentor?.name ?? "nil"

    student = nil

    return "до: \(before); після mentor = nil: \(after)"
}

class StepCounter {
    var steps = 0 {
        willSet {
            print("буде \(newValue) кроків")
        }
        didSet {
            print("було \(oldValue), стало \(steps)")
        }
    }
}

func runObserverDemo() {
    let counter = StepCounter()
    counter.steps = 1
    counter.steps = 2
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
