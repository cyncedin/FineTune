@MainActor
protocol AudioProcessMonitoring: AnyObject {
    var activeApps: [AudioApp] { get }
    var onAppsChanged: (([AudioApp]) -> Void)? { get set }
    /// Apps for which this returns true stay in `activeApps` while they run, even when
    /// silent. Used for muted apps so their tap — and therefore the mute — stays in place
    /// for every new window, tab or helper process.
    var keepAppWhenSilent: ((String) -> Bool)? { get set }

    func requestRefresh()

    func start()
    func stop()
}

extension AudioProcessMonitoring {
    func requestRefresh() {}
}
