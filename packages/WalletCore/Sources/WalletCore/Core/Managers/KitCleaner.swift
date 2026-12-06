import Foundation

public class KitCleaner {
    private let accountManager: AccountManager

    public init(accountManager: AccountManager) {
        self.accountManager = accountManager
    }
}

public extension KitCleaner {
    func clear() {
        let accountIds = accountManager.allAccounts.map(\.id)

        DispatchQueue.global(qos: .background).async {
            try? BitcoinAdapter.clear(except: accountIds)
            try? LitecoinAdapter.clear(except: accountIds)
            try? BitcoinCashAdapter.clear(except: accountIds)
#if !targetEnvironment(macCatalyst)
            try? DashAdapter.clear(except: accountIds)
#endif
            try? EvmAdapter.clear(except: accountIds)
            try? EvmNftAdapter.clear(except: accountIds)
#if !targetEnvironment(macCatalyst)
            try? ZcashAdapter.clear(except: accountIds)
#endif
            try? TronAdapter.clear(except: accountIds)
#if !targetEnvironment(macCatalyst)
            try? MoneroAdapter.clear(except: accountIds)
#endif
#if !targetEnvironment(macCatalyst)
            try? ZanoAdapter.clear(except: accountIds)
#endif
            try? XrpAdapter.clear(except: accountIds)
            try? NearAdapter.clear(except: accountIds)
        }
    }
}
