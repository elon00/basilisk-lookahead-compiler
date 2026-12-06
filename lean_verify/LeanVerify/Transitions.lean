import LeanVerify.State
namespace LeanVerify
def basilisk_lookahead_compilerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * basilisk_lookahead_compilerUnitCostWei then none
  else if st.totalSupply + amount > basilisk_lookahead_compilerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def basilisk_lookahead_compilerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
