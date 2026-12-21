import Collatz.Community.Ledger.DyadicShellVariance

/-!
# Dyadic shell variance route

The bridge to the official Collatz statement is proved in the imported ledger.
The single remaining step is the actual cross-scale estimate.
-/

namespace CollatzConjecture.Routes.DyadicShellTransport

/-- Open: obtain the estimate for the actual basin labels from exact dynamics. -/
theorem cofinal_small_actual_shell_variance :
    DyadicShellVariance.CofinalSmallVariance := by
  sorry

theorem collatz (n : ℕ) (hn : 0 < n) :
    ∃ i, collatzStep^[i] n = 1 :=
  DyadicShellVariance.collatz_of_cofinal_small_variance_fromMazur
    cofinal_small_actual_shell_variance n hn

end CollatzConjecture.Routes.DyadicShellTransport
