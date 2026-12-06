-- Grounded in basilisk-lookahead-compiler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def basilisk_lookahead_compilerUnitCostWei : Nat := 100000
def basilisk_lookahead_compilerMaxCap : Nat := 10000
def basilisk_lookahead_compilerDecimals : Nat := 18
inductive BasiliskLookaheadCompilerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
