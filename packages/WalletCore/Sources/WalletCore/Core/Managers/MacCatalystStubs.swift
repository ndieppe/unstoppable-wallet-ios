#if targetEnvironment(macCatalyst)
// The Mac app drops Monero, Zano, Zcash and Dash: their libraries have no Mac Catalyst build.
// These stand-ins keep the shared app wiring compiling; they never create a wallet.
import Foundation

public class ZanoKitManager {
    public init(restoreSettingsManager _: RestoreSettingsManager, walletManager _: WalletManager, zanoNodeManager _: ZanoNodeManager) {}

    func recreateKit() {}
}
#endif

#if targetEnvironment(macCatalyst)
// Stand-ins for MoneroKit's node types so the Monero node list still compiles (nothing connects to it).
public struct Node {
    public let url: URL
    public let isTrusted: Bool
    public let login: String?
    public let password: String?

    public init(url: URL, isTrusted: Bool, login: String? = nil, password: String? = nil) {
        self.url = url
        self.isTrusted = isTrusted
        self.login = login
        self.password = password
    }
}

public struct NodePingResult {
    public static let pingGood: TimeInterval = 0.333
    public static let pingMedium: TimeInterval = 0.667

    public let node: Node
    public let responseTime: TimeInterval?
    public let height: UInt64
    public let majorVersion: Int
    public let isValid: Bool

    public var isReachable: Bool { responseTime != nil }
}
#endif

#if targetEnvironment(macCatalyst)
enum ZcashAddressTypeStub { case transparent }

final class ZanoKitStub {
    func refresh() {}
    func restart() {}
    var statusInfo: [(String, Any)] { [] }
}

extension ZanoKitManager {
    var kit: ZanoKitStub? { nil }
}
#endif

#if targetEnvironment(macCatalyst)
// Payload types the shared send/settings enums mention; never created in the Mac app.
public struct Recipient {}
public struct Zatoshi {}
public enum MoneroSendAmount {
    case value(Decimal)
    case all(Decimal)

    var value: Decimal {
        switch self {
        case let .all(value): return value
        case let .value(value): return value
        }
    }
}
public enum ZanoSendAmount {
    case value(Decimal)
    case all(Decimal)

    var value: Decimal {
        switch self {
        case let .all(value): return value
        case let .value(value): return value
        }
    }
}
#endif

#if targetEnvironment(macCatalyst)
// Monero watch-only wallets are not available in the Mac app: nothing parses as one.
class MoneroWatchWalletParser {
    func parseAndValidate(address _: Address, viewKey _: String, forceRequiredFields _: Bool) -> (WatchViewModel.State, CautionState) {
        (.incomplete, .none)
    }

    func parse(uri _: AddressUri) -> (Address, String, String)? { nil }
}
#endif

#if targetEnvironment(macCatalyst)
// Monero seed phrases can't be restored in the Mac app: no word counts as a Monero word.
enum MoneroMnemonic {
    static let wordCount = 25

    static func isValid(word _: String, partial _: Bool = false) -> Bool { false }
    static func suggestions(prefix _: String) -> [String] { [] }
    static func validateChecksum(words _: [String]) throws {
        throw MacCatalystUnavailableError()
    }
}

struct MacCatalystUnavailableError: Error {}
#endif
