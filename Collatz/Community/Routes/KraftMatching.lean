import Collatz.Community.Ledger.GeneralMatchingCost

/-!
Finite route to the alphabet-free 4^L matching threshold.
The two holes are finite coding/convexity claims, not Collatz open steps.
No claim of full cycle exclusion is made.
-/

namespace CollatzConjecture.Routes.KraftMatching

open scoped BigOperators
open CollatzConjecture.MatchingBlocks

theorem finite_kraft {ι : Type} [Fintype ι]
    (a : ι → ℕ) (L : ℕ) (offset : Fin L → Equiv.Perm ι)
    (ha : ∀ i, 0 < a i)
    (hinj : Function.Injective (fun i => fun t : Fin L => a (offset t i))) :
    ∑ i, (1 / 2 : ℝ) ^ blockCost a L offset i ≤ 1 := by
  sorry

theorem card_le_two_pow_of_kraft {ι : Type} [Fintype ι]
    (cost : ι → ℕ) (S : ℕ)
    (hbudget : ∑ i, cost i ≤ S * Fintype.card ι)
    (hkraft : ∑ i, (1 / 2 : ℝ) ^ cost i ≤ 1) :
    Fintype.card ι ≤ 2 ^ S := by
  sorry

theorem card_le_four_pow {ι : Type} [Fintype ι]
    (a : ι → ℕ) (L : ℕ) (offset : Fin L → Equiv.Perm ι)
    (ha : ∀ i, 0 < a i)
    (hbudget : ∑ i, a i ≤ 2 * Fintype.card ι)
    (hinj : Function.Injective (fun i => fun t : Fin L => a (offset t i))) :
    Fintype.card ι ≤ 4 ^ L := by
  have hb : ∑ i, blockCost a L offset i ≤ (2 * L) * Fintype.card ι := by
    rw [sum_blockCost]
    calc
      L * ∑ i, a i ≤ L * (2 * Fintype.card ι) := Nat.mul_le_mul_left L hbudget
      _ = (2 * L) * Fintype.card ι := by ring
  have hk := card_le_two_pow_of_kraft (blockCost a L offset) (2 * L) hb
    (finite_kraft a L offset ha hinj)
  simpa only [pow_mul, show (2 : ℕ) ^ 2 = 4 by decide] using hk

end CollatzConjecture.Routes.KraftMatching
