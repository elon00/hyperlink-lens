-- Grounded in hyperlink-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperlink_lensUnitCostWei : Nat := 100000
def hyperlink_lensMaxCap : Nat := 10000
def hyperlink_lensDecimals : Nat := 18
inductive HyperlinkLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
