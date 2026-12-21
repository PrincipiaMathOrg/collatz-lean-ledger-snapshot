import Collatz.Community.Ledger.ParityCylinder

namespace CollatzConjecture.Routes.MarkedWindowDeviation
open Finset Function

def mark (n : ℕ) : ℕ := if n%16=7 ∨ n%16=11 ∨ n%16=15 then 1 else 0

theorem mark_formula (n : ℕ) : mark n =
    if n%16=7 ∨ n%16=11 ∨ n%16=15 then 1 else 0 := rfl

def markedCount (N n : ℕ) : ℕ := ∑ j ∈ range N,mark (shortcutStep^[j] n)

theorem markedCount_formula (N n : ℕ) : markedCount N n =
    ∑ j ∈ range N,mark (shortcutStep^[j] n) := rfl

noncomputable def badSources (H L B : ℕ) : Finset ℕ := by
  classical
  exact (range B).filter (fun n => ∃ c N : ℕ,c+N ≤ H ∧
    2*L ≤ shortcutOddCount N (shortcutStep^[c] n) ∧
    39*shortcutOddCount N (shortcutStep^[c] n) ≤ 100*markedCount N (shortcutStep^[c] n))

theorem badSources_mem (H L B n : ℕ) : n ∈ badSources H L B ↔
    n < B ∧ ∃ c N : ℕ,c+N ≤ H ∧
    2*L ≤ shortcutOddCount N (shortcutStep^[c] n) ∧
    39*shortcutOddCount N (shortcutStep^[c] n) ≤ 100*markedCount N (shortcutStep^[c] n) := by
  simp only [badSources,mem_filter,mem_range]

theorem all_alignment_source_bound (H L B : ℕ) :
    ((badSources H L B).card : ℝ) ≤
      2*((H : ℝ)+1)^2*((B : ℝ)+(2 : ℝ)^(H+3))*(10000/10001 : ℝ)^L := by
  sorry

end CollatzConjecture.Routes.MarkedWindowDeviation
