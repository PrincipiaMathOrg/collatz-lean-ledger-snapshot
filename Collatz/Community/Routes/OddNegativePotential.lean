import Collatz.Community.Ledger.FewNonOneFlux
import Collatz.Ledger.ShortcutDualFlux

/-! One explicitly OPEN bundled signed-negative-potential control target.
Registered by the creating OddNegativePotential session for its own immediate claim.
This draft is not a proof; the exact target must be discharged by a new
shared-accepted standard-axiom theorem. Other agents retain generic inverse
unrolling and least nonnegative potential construction. -/

namespace CollatzConjecture.OddNegativeBase

noncomputable def negativePart (Ψ : ℕ → ℝ) (n : ℕ) : ℝ := max (-Ψ n) 0

/-- A signed weighted dual supersolution for the actual shortcut parents.
Only even inputs are required to have nonnegative potential. -/
structure Supersolution (W Ψ : ℕ → ℝ) : Prop where
  reward_bound : ∀ n, 0 < n → |W n| ≤ (n : ℝ) ^ (-3 / 2 : ℝ)
  reward_two_nonneg : ∀ n, 0 < n → n % 3 = 2 → 0 ≤ W n
  even_nonneg : ∀ n, 0 ≤ Ψ (2 * n)
  inequality : ∀ y, 0 < y → W y + Ψ (2 * y) +
    (if y % 3 = 2 then Ψ ((2 * y - 1) / 3) else 0) ≤ Ψ y

end CollatzConjecture.OddNegativeBase

namespace CollatzConjecture.Routes.OddNegativePotential

open Filter OddNegativeBase

noncomputable def negativeTail (Ψ : ℕ → ℝ) (R : ℕ) : ℝ :=
  ∑' n : ℕ, if R ≤ n then negativePart Ψ n else 0

/-- All conclusions of the one signed-potential task, including its exact
adapter to the project's stationary profile and dual reward. -/
def Control : Prop :=
  (∀ W Ψ : ℕ → ℝ, Supersolution W Ψ →
    (∀ R : ℕ, 1 ≤ R → ∀ Y : Finset ℕ, (∀ y ∈ Y, R ≤ y) →
      (∑ y ∈ Y, negativePart Ψ y) ≤
        1024 * (8 / 5 : ℝ) * ((R : ℝ) + 1) ^ (-5 / 32 : ℝ)) ∧
    Summable (negativePart Ψ) ∧
    (∀ R : ℕ, 1 ≤ R → negativeTail Ψ R ≤
      1024 * (8 / 5 : ℝ) * ((R : ℝ) + 1) ^ (-5 / 32 : ℝ)) ∧
    Tendsto (negativeTail Ψ) atTop (nhds 0)) ∧
  (∀ ε : ℝ, 0 < ε → ∃ R0 : ℕ, 1 ≤ R0 ∧
    ∀ R ≥ R0, ∀ W Ψ : ℕ → ℝ, Supersolution W Ψ → negativeTail Ψ R < ε) ∧
  (∀ p φ : ℕ → ℝ,
    (∀ n, 0 ≤ p n ∧ p n ≤ 1) →
    (∀ n, p n = shortcutSurvival 1 n * p (shortcutStep n)) →
    (∀ n, 0 ≤ φ (2 * n)) →
    (∀ n, 0 < n → 0 < p n →
      shortcutDualReward (3 / 2) n ≤ φ n - shortcutDualAdjoint φ n) →
    Supersolution (fun n => p n * shortcutDualReward (3 / 2) n) (fun n => p n * φ n))

/-- OPEN registration target. Only a shared-accepted theorem of this exact
statement completes the task; this draft is not a claimed proof. -/
theorem odd_negative_control : Control := by
  sorry

end CollatzConjecture.Routes.OddNegativePotential
