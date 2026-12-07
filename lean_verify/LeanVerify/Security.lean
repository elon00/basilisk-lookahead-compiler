import LeanVerify.Invariants
namespace LeanVerify
theorem basilisk_lookahead_compiler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : basilisk_lookahead_compilerMint st amt val = none := by
  simp [basilisk_lookahead_compilerMint, hLock]

theorem basilisk_lookahead_compiler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * basilisk_lookahead_compilerUnitCostWei) : basilisk_lookahead_compilerMint st amt val = none := by
  unfold basilisk_lookahead_compilerMint
  simp [Nat.not_le_of_lt hUnder]

theorem basilisk_lookahead_compiler_zero_owner_rejected (st : ContractState) :
    basilisk_lookahead_compilerAcceptOwner st 0 = none := by
  simp [basilisk_lookahead_compilerAcceptOwner]
end LeanVerify
