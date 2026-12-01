import Mathlib.Data.Nat.Prime.Basic

def isRough13 (n : ℕ) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ n → 13 ≤ p

def inResidueSet (n : ℕ) : Prop :=
  n ^ 24 % 2310 = 1 ∨
    n ^ 24 % 2310 = 421 ∨
      n ^ 24 % 2310 = 631 ∨
        n ^ 24 % 2310 = 841

/-- The original four-residue conjecture for positive integers. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → (isRough13 n ↔ inResidueSet n)
