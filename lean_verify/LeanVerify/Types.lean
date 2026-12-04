-- Grounded in nvram (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nvramUnitCostWei : Nat := 1
def nvramMaxCap : Nat := 10000
def nvramDecimals : Nat := 9
inductive NvramErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
