import Collatz.Community.Ledger.BinaryRoundedCycles

namespace CollatzConjecture.RoundedSearch

open BinaryRounded

def run : List ℕ → ℕ → ℕ
  | [], A => A
  | b :: bs, A => run bs (roundedStep b A)

def correction : List ℕ → ℕ
  | [] => 0
  | b :: bs => 3 ^ bs.length * 2 ^ b + 2 ^ b * correction bs

def bound (bs : List ℕ) : ℕ :=
  correction bs / (2 ^ bs.sum - 3 ^ bs.length) + 1

def clockLegal (bs : List ℕ) : Prop := ∀ b ∈ bs, b = 1 ∨ b = 2

def state (bs : List ℕ) (A i : ℕ) : ℕ := run (bs.take i) A

def offset (bs : List ℕ) (A i : ℕ) : ℕ :=
  edgeOffset (bs.getD i 0) (state bs A i) (state bs A (i + 1))

def height (bs : List ℕ) (A i : ℕ) : ℕ := offset bs A i - 1

def binaryCheck (bs : List ℕ) (A : ℕ) : Bool :=
  decide (0 < A) && decide (run bs A = A) &&
    (List.range bs.length).all (fun i =>
      decide (offset bs A i = 1 ∨ offset bs A i = 2) &&
      decide (height bs A i < bs.getD i 0 + height bs A ((i + 1) % bs.length)))

def candidates (bs : List ℕ) : Finset ℕ :=
  (Finset.range (bound bs)).filter (fun A => binaryCheck bs A)

def scalingSafe (bs : List ℕ) (A : ℕ) : Bool :=
  (List.range bs.length).all (fun i =>
    decide (bs.getD i 0 ≠ 1 ∨ offset bs A i = 1))

def scan (bs : List ℕ) (stop : ℕ) : ℕ → ℕ → List ℕ
  | 0, _ => []
  | fuel + 1, A =>
    if A < stop then
      let tail := scan bs stop fuel (max (A + 1) (run bs A))
      if binaryCheck bs A then A :: tail else tail
    else []

def prunedCandidates (bs : List ℕ) : Finset ℕ :=
  (scan bs (bound bs) (bound bs) 0).toFinset

def greatestFixed (bs : List ℕ) : ℕ := (run bs)^[bound bs] (bound bs)

def leastFixed (bs : List ℕ) : ℕ := (run bs)^[bound bs] 0

/-- A complete finite search and genuine positive odd periodic-point consumer.
The package gives no assertion that every schedule has an empty search. -/
def SearchCertificate : Prop :=
  ∀ bs : List ℕ, clockLegal bs → 3 ^ bs.length < 2 ^ bs.sum →
    (∀ A, (A ∈ prunedCandidates bs ↔ binaryCheck bs A = true)) ∧
    (∀ A, (A ∈ candidates bs ↔ A ∈ prunedCandidates bs)) ∧
    (run bs (greatestFixed bs) = greatestFixed bs ∧
      run bs (leastFixed bs) = leastFixed bs ∧
      ∀ A, run bs A = A → leastFixed bs ≤ A ∧ A ≤ greatestFixed bs) ∧
    (∀ A ∈ prunedCandidates bs, scalingSafe bs A = true → 2 * A ≤ greatestFixed bs) ∧
    (∀ A ∈ prunedCandidates bs, ∃ x : ℕ, ∃ w : List ℕ,
      0 < x ∧ x % 2 = 1 ∧ (A = x ∨ A = 2 * x) ∧
      w.length = bs.length ∧ (∀ a ∈ w, 0 < a) ∧
      AffineWord w x x ∧ 0 < w.length + w.sum ∧
      collatzStep^[w.length + w.sum] x = x)

end CollatzConjecture.RoundedSearch

namespace CollatzConjecture.RoundedSearch

/-- Open task: certify the complete arbitrary-schedule search and its actual cycle consumer. -/
theorem search_certificate : SearchCertificate := by
  sorry

end CollatzConjecture.RoundedSearch
