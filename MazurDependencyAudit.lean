import Lean
import Collatz.Ledger.MazurPredecessorDensity

open Lean Elab Command

example {a : ℕ} (ha : 0 < a) (hthree : ¬ 3 ∣ a) :
    ∃ c : ℝ, 0 < c ∧ ∃ X₀ : ℕ, ∀ X : ℕ, X₀ ≤ X →
      c * (X : ℝ) ≤
        (Erdos1135.Terras.natCount
          {n : ℕ | 0 < n ∧ Erdos1135.Reaches n a} X : ℝ) :=
  Erdos1135.ND.PositiveDensity.generalTarget_predecessors_positive_lower_density ha hthree

example : CollatzConjecture.PositiveUnitPredecessorMass :=
  CollatzConjecture.positiveUnitPredecessorMass_fromMazur

#print axioms Erdos1135.ND.PositiveDensity.generalTarget_predecessors_positive_lower_density
#print axioms CollatzConjecture.positiveUnitPredecessorMass_fromMazur

set_option maxHeartbeats 0 in
run_cmd do
  let env := (← getEnv).setExporting false
  let roots := #[
    `Erdos1135.ND.PositiveDensity.generalTarget_predecessors_positive_lower_density,
    `CollatzConjecture.positiveUnitPredecessorMass_fromMazur]
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  for root in roots do
    let ax ← Lean.collectAxioms root
    unless ax.size == allowed.size && allowed.all (fun a => ax.contains a) do
      throwError "Unexpected transitive kernel axioms for {root}: {ax}"
    logInfo m!"TRANSITIVE_AXIOMS {root} {ax}"
  for forbidden in #[`CollatzConjecture.noDivergentOrbit,
      `CollatzConjecture.noNontrivialCycle, `CollatzConjecture.collatz_conjecture] do
    if env.contains forbidden then
      throwError "Open conjecture or reduction premise imported: {forbidden}"
  let mut todo := roots
  let mut seen : NameHashSet := {}
  let mut localDecls : Array (Name × Name) := #[]
  let mut localModules : NameHashSet := {}
  while !todo.isEmpty do
    let n := todo.back!
    todo := todo.pop
    if seen.contains n then continue
    seen := seen.insert n
    let some idx := env.getModuleIdxFor? n | continue
    let moduleName := env.header.moduleNames[idx.toNat]!
    if !([`Erdos1135, `FormalConjectures, `Collatz].any (fun pfx => pfx.isPrefixOf moduleName)) then
      continue
    let some info := env.checked.get.find? n | throwError "Missing project declaration {n}"
    if let .axiomInfo _ := info then
      throwError "Project axiom in used declarations: {n}"
    localDecls := localDecls.push (n, moduleName)
    localModules := localModules.insert moduleName
    todo := todo ++ info.getUsedConstantsAsSet.toArray
  logInfo m!"USED_PROJECT_DECLARATIONS {localDecls.size}"
  logInfo m!"USED_PROJECT_MODULES {localModules.toArray.size}"
  for (n, moduleName) in localDecls.qsort (fun a b => Name.lt a.1 b.1) do
    logInfo m!"USED_PROJECT_DECLARATION {n} {moduleName}"
