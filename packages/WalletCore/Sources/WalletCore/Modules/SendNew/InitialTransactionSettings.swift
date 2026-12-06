import BigInt
import EvmKit
#if !targetEnvironment(macCatalyst)
import ZODLSwiftWalletSDK

#endif
public enum InitialTransactionSettings {
    case evm(gasPrice: GasPrice?, nonce: Int?)
    case aa(maxFeePerGas: BigUInt?, maxPriorityFeePerGas: BigUInt?, nonce: BigUInt?)
    case zcash(zip317MarginalFee: Zatoshi?)
}
