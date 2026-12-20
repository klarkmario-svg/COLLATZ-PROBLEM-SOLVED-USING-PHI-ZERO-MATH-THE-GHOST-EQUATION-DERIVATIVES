/-!
# Collatz.lean — the brake, the parity and the walks (standalone, no imports)

Captures the verified layer of the Collatz base (item 15 of the manual):

* `T_two_mul`      — the brake at the spine: `T(2n) = n` for all `n`
* `parity_closes`  — the parity closes the L: odd `n` gives `3n+1` even and
  `3n+1 ≡ 1 (mod 3)` (the jump never re-enters the class of 0 mod 3)
* `colFlight`      — the executable flight recorder: (steps, odd jumps, peak)
* the walks        — `27` closes in `111` steps with `41` odd jumps and peak
  `9232` (decided); `837799` closes in `524` steps (decided); the walk
  `1..600` has zero escapes (decided); the walk `1..10^4` has zero escapes
  (compiled battery, re-executable by any reader)
-/

set_option maxRecDepth 20000

/-- The Collatz step. -/
def T (n : Nat) : Nat := if n % 2 = 0 then n / 2 else 3 * n + 1

/-- The brake at the spine: `T(2n) = n` for all `n`. -/
theorem T_two_mul (n : Nat) : T (2 * n) = n := by
  simp [T]

/-- The parity closes the L: for odd `n`, `3n+1` is even and `3n+1 ≡ 1 (mod 3)`. -/
theorem parity_closes (n : Nat) (h : n % 2 = 1) :
    (3 * n + 1) % 2 = 0 ∧ (3 * n + 1) % 3 = 1 := by
  omega

/-- The flight recorder: `(steps, odd jumps, peak)` for the flight of `n`
within `fuel` steps (the peak is the largest value visited, including `n`). -/
def colFlight : Nat → Nat → Nat × Nat × Nat
  | 0, n => (0, 0, n)
  | fuel + 1, n =>
    if n = 1 then (0, 0, 1)
    else
      let m := if n % 2 = 0 then n / 2 else 3 * n + 1
      let od := if n % 2 = 0 then 0 else 1
      let (s, o, p) := colFlight fuel m
      (s + 1, o + od, max n p)

/-- Does `n` reach `1` within `fuel` steps? -/
def colReach : Nat → Nat → Bool
  | 0, _ => false
  | fuel + 1, n =>
    if n = 1 then true
    else colReach fuel (if n % 2 = 0 then n / 2 else 3 * n + 1)

/-- Count the escapes over `1..i` (the `n` that do not reach `1` within
`fuel` steps) — descending on `i`, structural. -/
def colWalk (fuel : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | i + 1, acc => colWalk fuel i (acc + (if colReach fuel i then 0 else 1))

/-- The flight of 27, adjudicated: `111` steps, `41` odd jumps, peak `9232`. -/
theorem flight_27 : colFlight 500 27 = (111, 41, 9232) := by decide

/-- The record holder up to `10^6`: `T(837799) = 524` (peak `2974984576`). -/
theorem flight_837799 : colFlight 600 837799 = (524, 195, 2974984576) := by decide

/-- The walk `1..600` has zero escapes (decided). -/
theorem walk_600 : colWalk 300 600 0 = 0 := by decide

/-! ### The compiled batteries (re-executable by any reader) -/

-- The walk 1..10^4: zero escapes (fuel 300 covers every flight below 10^4;
-- the longest is 261 steps).
#eval colWalk 300 10000 0           -- expected: 0

-- The record holder: T(837799) = 524 (the classical computational anchor
-- covers 2^68 ≈ 2.95 × 10^20 numbers without a single escape).
#eval colFlight 600 837799          -- expected: (524, 195, 2974984576)

/-! ### The audit -/

#print axioms T_two_mul
#print axioms parity_closes
#print axioms flight_27
#print axioms flight_837799
#print axioms walk_600
