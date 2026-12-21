import Mathlib

namespace CollatzConjecture.Routes.LargeDenominatorPrimes

/-- The finite prime-divisor arithmetic from audit G23.
No assertion about prime existence or realization by an exponent word. -/
theorem prime_divisor_gt_period (A B ell q : ℕ)
    (hB : 0 < B) (hAB : B < A) (hcop : Nat.Coprime A B)
    (hq : Nat.Prime q) (hgap : A - B < q)
    (hcong : ∀ d : ℕ, 1 ≤ d → d ≤ ell → d ∣ q - 1)
    (p : ℕ) (hp : Nat.Prime p)
    (hdiv : p ∣ (A ^ q - B ^ q) / (A - B)) :
    ell * q < p := by
  sorry

end CollatzConjecture.Routes.LargeDenominatorPrimes
