import Collatz.Ledger.CycleRealization

/-!
# The cycle arithmetic route

The cycle word formulas and the reduction to integral roots are proved
in the ledger. The arithmetic exclusion for words of length at least
five in the remaining division-count range is open.
-/

namespace CollatzConjecture

/-- The unresolved arithmetic step for a word of at least five odd steps. -/
theorem cycleRoot_eq_one_of_integral_long_word (w : List ℕ) (hlen : 5 ≤ w.length)
    (hwpos : ∀ a ∈ w, 0 < a) (hslo : w.length < w.sum) (hshi : w.sum < 2 * w.length)
    (hd : 0 < cycleDenominator w) (hden : (cycleRoot w).den = 1) :
    cycleRoot w = 1 := by
  sorry

/-- Draft route to the project's existing cycle target. -/
theorem noNontrivialCycle_via_cycleArithmetic : NoNontrivialCycle :=
  noNontrivialCycle_of_integralCycleWordExclusion
    (integralCycleWordExclusion_of_long_words_in_range cycleRoot_eq_one_of_integral_long_word)

#print axioms cycleRoot_eq_one_of_integral_long_word
#print axioms noNontrivialCycle_via_cycleArithmetic

end CollatzConjecture
