import Collatz.Ledger.MixedResiduesMore
import Collatz.Reduction

/-!
# Mixed-descent route

The ledger proves the connection to the official Collatz statement and
certifies smaller-start mergers outside `MixedShortcutCandidate`. The
remaining cases require a smaller start whose orbit meets the given orbit.
-/

namespace CollatzConjecture.MixedDescent

/-- The unresolved step of the mixed-descent route. -/
theorem remaining_mergers (n : ℕ) (hn : 1 < n) (hresidue : MixedShortcutCandidate n) :
    MeetsSmaller n := by
  sorry

theorem collatz (n : ℕ) (hn : 0 < n) : ∃ m, collatzStep^[m] n = 1 :=
  collatz_of_mixedShortcutCandidates remaining_mergers n hn

theorem openSteps : NoNontrivialCycle ∧ NoDivergentOrbit :=
  open_steps_of_collatz collatz

end CollatzConjecture.MixedDescent
