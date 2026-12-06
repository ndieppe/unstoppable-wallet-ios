import BigInt
import EvmKit
#if !targetEnvironment(macCatalyst)
import MoneroKit
import ZODLSwiftWalletSDK

#endif
public enum TransactionSettings {
    case evm(gasPriceData: GasPriceData, nonce: Int?)
    case bitcoin(satoshiPerByte: Int)
    case bitcoinResend(minFee: Int, recommendedFee: Int? = nil)
#if !targetEnvironment(macCatalyst)
    case monero(priority: MoneroKit.SendPriority)
#endif
    case aa(maxFeePerGas: BigUInt, maxPriorityFeePerGas: BigUInt, nonce: BigUInt)
#if !targetEnvironment(macCatalyst)
    case zcash(zip317MarginalFee: Zatoshi)
#endif

    var gasPriceData: GasPriceData? {
        switch self {
        case let .evm(gasPriceData, _): return gasPriceData
        default: return nil
        }
    }

    var nonce: Int? {
        switch self {
        case let .evm(_, nonce): return nonce
        default: return nil
        }
    }

    var satoshiPerByte: Int? {
        switch self {
        case let .bitcoin(satoshiPerByte): return satoshiPerByte
        default: return nil
        }
    }

#if !targetEnvironment(macCatalyst)
    var moneroPriority: MoneroKit.SendPriority? {
        switch self {
        case let .monero(priority): return priority
        default: return nil
        }
    }

    var zcashZip317MarginalFee: Zatoshi? {
        switch self {
        case let .zcash(zip317MarginalFee): return zip317MarginalFee
        default: return nil
        }
    }
#endif
}
