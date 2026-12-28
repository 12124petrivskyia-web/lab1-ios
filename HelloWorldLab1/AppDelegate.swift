import UIKit

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        print("Застосунок запущено")
        return true
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        print("Застосунок активний")
    }

    func applicationWillResignActive(_ application: UIApplication) {
        print("Застосунок втрачає активність")
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        print("Застосунок у фоні")
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        print("Повернення з фону")
    }

    func applicationWillTerminate(_ application: UIApplication) {
        print("Застосунок завершує роботу")
    }
}
