import Collatz.Ledger.LastExit

/-! The last-exit route to excluding divergence. The first-hit trace and its proposed bound
are still open in this route. -/

namespace CollatzConjecture.Routes.LastExit

/-- Open analytical input: a monotone weight positive on unbounded orbits has arbitrarily
small values on finite last-exit candidates along unbounded cutoffs. -/
theorem exists_smallExitWeight :
    ∃ (w : ℕ → ℝ) (H : ℕ → ℕ),
      (∀ x, w x ≤ w (collatzStep x)) ∧
      (∀ n, 0 < n → (∀ B, ∃ m, B < collatzStep^[m] n) →
        ∃ i, 0 < w (collatzStep^[i] n)) ∧
      (∀ ε : ℝ, 0 < ε → ∀ R : ℕ,
        ∃ X, R ≤ X ∧ ∀ x, ExitCandidate X (H X) x → w x < ε) := by
  sorry

theorem noDivergentOrbit_via_lastExit : NoDivergentOrbit := by
  obtain ⟨w, H, hmono, hpositive, hsmall⟩ := exists_smallExitWeight
  exact noDivergentOrbit_of_smallExitWeights w H hmono hpositive hsmall

end CollatzConjecture.Routes.LastExit
