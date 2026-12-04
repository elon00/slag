-- Grounded in slag (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def slagUnitCostWei : Nat := 1
def slagMaxCap : Nat := 10000
def slagDecimals : Nat := 9
inductive SlagErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
