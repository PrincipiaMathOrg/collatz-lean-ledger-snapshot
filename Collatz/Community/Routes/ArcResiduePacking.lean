import Mathlib

/-! The finite residue-graph bound used by complementary arc certificates.
This draft isolates audit gap G21. It is not a full cycle-exclusion route.
-/

namespace CollatzConjecture.Routes.ArcResiduePacking

theorem card_le_sub_gcd (m τ k : ℕ) (hm : 0 < m) (hτ : 0 < τ) (hτm : τ < m)
    (B : Fin k → Fin m) (hinj : Function.Injective B)
    (hforward : ∀ i j : Fin k, i.val < j.val →
      (B j).val ≠ ((B i).val + τ) % m) :
    k ≤ m - Nat.gcd m τ := by
  sorry

end CollatzConjecture.Routes.ArcResiduePacking
