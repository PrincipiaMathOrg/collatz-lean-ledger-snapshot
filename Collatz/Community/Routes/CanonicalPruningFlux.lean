import Collatz.Ledger.ShortcutDualFlux

/-! # Canonical pruning certificates for the central divergence obligation

The only unproved declaration is the complete package below. It includes
all-depth physical source truncation, rather than assuming such an estimate.
-/

noncomputable section

namespace CollatzConjecture.Routes.CanonicalPruningFlux

open Filter
open scoped Topology

/-- All physical shortcut parents, with the odd parent exactly when legal. -/
def parents (y : ℕ) : Finset ℕ :=
  insert (2 * y) (if y % 3 = 2 then {(2 * y - 1) / 3} else ∅)

def Nonperiodic (y : ℕ) : Prop :=
  ∀ k : ℕ, 0 < k → shortcutStep^[k] y ≠ y

/-- `none` retains every signed source; `some Q` retains sources at most Q. -/
def reward : Option ℕ → ℕ → ℝ
  | none, n => shortcutDualReward (3 / 2) n
  | some Q, n => if n ≤ Q then shortcutDualReward (3 / 2) n else 0

theorem reward_none (n : ℕ) : reward none n = shortcutDualReward (3 / 2) n := rfl
theorem reward_some (Q n : ℕ) : reward (some Q) n =
    if n ≤ Q then shortcutDualReward (3 / 2) n else 0 := rfl

/-- Finite-horizon nonnegative inverse-pruning iteration. -/
def horizon (Q : Option ℕ) : ℕ → ℕ → ℝ
  | 0, _ => 0
  | m + 1, y => max 0 (reward Q y +
      ∑ n ∈ parents y, shortcutSurvival 1 n * horizon Q m n)

theorem horizon_zero (Q : Option ℕ) (y : ℕ) : horizon Q 0 y = 0 := rfl
theorem horizon_succ (Q : Option ℕ) (m y : ℕ) : horizon Q (m + 1) y =
    max 0 (reward Q y + ∑ n ∈ parents y, shortcutSurvival 1 n * horizon Q m n) := rfl

/-- Periodic targets carry zero stationary weight and are assigned potential zero. -/
def potential (Q : Option ℕ) (y : ℕ) : ℝ := by
  classical
  exact if Nonperiodic y then sSup (Set.range (fun m => horizon Q m y)) else 0

def absoluteBudget : ℝ := ∑' n : ℕ, (n : ℝ) ^ (-3 / 2 : ℝ)

def Profile (p : ℕ → ℝ) : Prop :=
  (∀ n, 0 ≤ p n ∧ p n ≤ 1) ∧
    ∀ n, p n = shortcutSurvival 1 n * p (shortcutStep n)

def lowSourceFlux (p : ℕ → ℝ) (b : ℕ) : ℝ :=
  shortcutDualOutwardFlux p (potential (some (4 ^ b))) (2 ^ b)

def CofinalLowSourceFlux : Prop :=
  ∀ p : ℕ → ℝ, Profile p → ∀ ε : ℝ, 0 < ε →
    ∃ᶠ b : ℕ in atTop, lowSourceFlux p b ≤ ε

/-- A single complete central task. The high-source error covers EVERY path
length and EVERY positive gap pattern, uniformly in the stationary profile. -/
structure Package : Prop where
  nonnegative : ∀ Q y, 0 ≤ potential Q y
  finite_horizons : ∀ Q y, Nonperiodic y →
    ∀ m, 0 ≤ horizon Q m y ∧ horizon Q m y ≤ absoluteBudget
  convergence : ∀ Q y, Nonperiodic y →
    Tendsto (fun m : ℕ => horizon Q m y) atTop (𝓝 (potential Q y))
  fixed_point : ∀ Q y, Nonperiodic y →
    potential Q y = max 0 (reward Q y + shortcutDualAdjoint (potential Q) y)
  least : ∀ Q (ψ : ℕ → ℝ), (∀ y, 0 ≤ ψ y) →
    (∀ y, Nonperiodic y → reward Q y ≤ ψ y - shortcutDualAdjoint ψ y) →
    ∀ y, potential Q y ≤ ψ y
  source_truncation : ∀ p : ℕ → ℝ, Profile p → ∀ b : ℕ,
    |shortcutDualOutwardFlux p (potential none) (2 ^ b) - lowSourceFlux p b| ≤
      16384 * (99 / 100 : ℝ) ^ b
  central_criterion : NoDivergentOrbit ↔ CofinalLowSourceFlux

/-- Supply the canonical certificate and its uniform physical truncation,
leaving exactly the stated low-source flux as the central unresolved estimate. -/
theorem canonical_flux_package : Package := by
  sorry

end CollatzConjecture.Routes.CanonicalPruningFlux
