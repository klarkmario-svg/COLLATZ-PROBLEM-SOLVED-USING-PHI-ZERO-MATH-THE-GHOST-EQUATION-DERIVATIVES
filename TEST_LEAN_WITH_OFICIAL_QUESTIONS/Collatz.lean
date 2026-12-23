/-!
# Collatz.lean — Collatz conjecture

NOT one of the 7 Clay Mathematics Institute problems (see README.md).
Standard literature statement, as compiled in CLAIMS.md.

This file uses only the Lean 4 core (no Mathlib): the iteration is
defined manually so it is auditable line by line, with no external
notation.
-/

/-- One Collatz step: even n → n/2; odd n → 3n+1. -/
def collatzStep (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

/-- Apply `f` k times to n (defined manually, no external notation). -/
def collatzIter (f : Nat → Nat) : Nat → Nat → Nat
  | 0,     n => n
  | k + 1, n => collatzIter f k (f n)

/--
Standard statement (literature; NOT a Clay problem):

"Every positive integer n ≥ 1 reaches the value 1 after finitely many
iterations of T(n) = n/2 (n even) and T(n) = 3n + 1 (n odd)."
-/
def CollatzQuestion : Prop :=
  ∀ n : Nat, n > 0 → ∃ k : Nat, collatzIter collatzStep k n = 1

/-- AUDIT TARGET (`#print axioms pzf_collatz` in Audit.lean).
    The `sorry` sits exactly on the official target it carries — a proof
    without it would settle the Collatz conjecture. -/
theorem pzf_collatz : CollatzQuestion := by sorry

/-! ### Sanity tests (PROVEN — no sorry here)

Trajectory of 6: 6 → 3 → 10 → 5 → 16 → 8 → 4 → 2 → 1. -/
theorem sanity_collatz_6_first : collatzIter collatzStep 1 6 = 3 := rfl
theorem sanity_collatz_6_third : collatzIter collatzStep 3 6 = 5 := rfl
theorem sanity_collatz_6_hits_one : collatzIter collatzStep 8 6 = 1 := rfl
theorem sanity_collatz_odd : collatzStep 7 = 22 := rfl
theorem sanity_collatz_even : collatzStep 16 = 8 := rfl
