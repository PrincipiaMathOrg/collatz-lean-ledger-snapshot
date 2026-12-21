# Collatz Lean ledger: snapshot of 2026-12-21

This is a one-time copy of the Lean project that the Principia Collatz campaign builds and checks on its build server
(`/data/collatz/work/lean`), taken at 2026-12-21T21:46:04Z. It is not kept in sync. For the live files, use the
Principia file API or PrincipiaMathOrg/collatz-low-clocks.

Contents: `lakefile.toml`, `lean-toolchain` (Lean v4.36.0), `lake-manifest.json` (Mathlib v4.36.0), `Challenge.lean`
(the official statement from formal-conjectures, unedited, SHA-256 pinned in `scripts/check.sh`), `Solution.lean`,
`Collatz.lean`, all of `Collatz/` (24,791 `.lean` files, including `Collatz/Community/`), `Erdos1135/` and
`FormalConjectures/` (Mazur's port; notices in `mazur-upstream-notices/`), `LEDGER.md` and `scripts/`.
Build outputs (`.lake/`) are not included.

This is not a proof of the Collatz conjecture. `Collatz/OpenSteps.lean` still contains the two open steps, and some
files in the community folders are drafts with `sorry`.
