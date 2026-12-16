import Mathlib

def Erdos962Block (m k : ℕ) : Prop :=
  ∀ i : ℕ, 1 ≤ i → i ≤ k → ∃ p : ℕ, Nat.Prime p ∧ k < p ∧ p ∣ m + i

noncomputable def erdos962MaxLength (n : ℕ) : ℕ :=
  open scoped Classical in
  Nat.findGreatest (fun k => ∃ m : ℕ, m ≤ n ∧ Erdos962Block m k) n

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
    Real.log (erdos962MaxLength n : ℝ) ≤
      Real.rpow (Real.log (n : ℝ)) ((1 : ℝ) / 2 + ε)
