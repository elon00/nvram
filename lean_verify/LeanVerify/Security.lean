import LeanVerify.Invariants
namespace LeanVerify
theorem nvram_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nvramMint st amt val = none := by
  simp [nvramMint, hLock]

theorem nvram_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nvramUnitCostWei) : nvramMint st amt val = none := by
  unfold nvramMint
  simp [Nat.not_le_of_lt hUnder]

theorem nvram_zero_owner_rejected (st : ContractState) :
    nvramAcceptOwner st 0 = none := by
  simp [nvramAcceptOwner]
end LeanVerify
