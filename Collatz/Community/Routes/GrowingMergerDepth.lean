import Collatz.Community.Ledger.ProtectedWindowMergers
import Collatz.Community.Ledger.ProtectedWindowClocks

/-!
A finite route to matching logarithmic lower and upper growth of the least
joint merger clock on one unbounded family of remaining candidates.
The single open step is a quantitative specialization of proved CRT and clock lemmas.
-/

namespace CollatzConjecture.GrowingMergerDepth

/-- A positive smaller visitor meets the start with both shortcut clocks bounded by C. -/
def MergerBy (C n : ℕ) : Prop :=
  ∃ b f i, 0 < b ∧ b < n ∧ f ≤ C ∧ i ≤ C ∧
    shortcutStep^[f] n = shortcutStep^[i] b

/-- The same actual starts have a growing least merger depth and an explicit upper witness. -/
theorem exists_logarithmic_joint_depth (L : ℕ) (hL : 12 ≤ L) :
    ∃ n b D : ℕ, 4 ^ L ≤ n ∧ n < 8 * 12 ^ L ∧ MixedShortcutCandidate n ∧
      0 < b ∧ b < n ∧
      shortcutStep^[2 * L + 3] n = shortcutStep^[2 * L + 2] b ∧
      collatzStep^[4 * L + 4] n = collatzStep^[4 * L + 3] b ∧
      L < D ∧ D ≤ 2 * L + 3 ∧ MergerBy D n ∧ ∀ E < D, ¬ MergerBy E n := by
  sorry

end CollatzConjecture.GrowingMergerDepth
