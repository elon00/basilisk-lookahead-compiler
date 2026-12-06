import LeanVerify.Correctness
namespace LeanVerify
def basilisk_lookahead_compilerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (basilisk_lookahead_compilerMint basilisk_lookahead_compilerInit 2 (2 * basilisk_lookahead_compilerUnitCostWei)).isSome = true := by decide
example : basilisk_lookahead_compilerMint { basilisk_lookahead_compilerInit with locked := 2 } 1 basilisk_lookahead_compilerUnitCostWei = none := by decide
example : basilisk_lookahead_compilerAcceptOwner basilisk_lookahead_compilerInit 0 = none := by decide
end LeanVerify
