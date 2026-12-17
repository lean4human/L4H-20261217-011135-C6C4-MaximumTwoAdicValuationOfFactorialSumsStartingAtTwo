import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let attainable : ℕ → Prop := fun k =>
    ∃ s : Finset ℕ, 2 ∈ s ∧ (∀ n ∈ s, 2 ≤ n) ∧
      (2 : ℕ) ^ k ∣ ∑ n ∈ s, n.factorial
  attainable 254 ∧ ∀ k : ℕ, attainable k → k ≤ 254
