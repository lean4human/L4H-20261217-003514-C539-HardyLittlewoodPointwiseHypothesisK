import Mathlib

open scoped BigOperators

/-- The coefficient count in Hardy and Littlewood's equation (1.11). -/
noncomputable def hardyLittlewoodWeightedRepresentationCount (k n : ℕ) : ℕ :=
  ∑ a ∈ (Finset.univ : Finset (Fin k → Fin (n + 1))).filter
      (fun a => (∑ i, (a i : ℕ) ^ k) = n),
    ∏ i : Fin k, (if (a i : ℕ) = 0 then 1 else 2)

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ n : ℕ, 0 < n → (hardyLittlewoodWeightedRepresentationCount k n : ℝ) ≤
      C * (n : ℝ) ^ ε
