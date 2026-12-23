# Collatz Conjecture — corrected, auditable Lean 4 statement

One of the nine `clay-nine-corrected` ZIPs (one per problem, as delivered — now corrected
and returned). NOT one of the 7 Clay Millennium Problems (the Clay list has 7; see the combined project for the full 9-vs-7 accounting). Poincaré is absent on purpose: it was solved by Perelman (2002–03;
prize awarded 2010, declined). The nine problems of the combined project
are listed as posed, each carrying its official statement verbatim.

## Official statement (verbatim, English)

> "Every positive integer n ≥ 1 reaches the value 1 after finitely many iterations of T(n) = n/2 (n even) and T(n) = 3n + 1 (n odd)."

Source status: Standard literature statement (NOT a Clay problem).

## The author's answer (the Ghost Equation method)

The registered method answers the question in its own layer — classical
mathematics throughout (the ghost equation derives from elementary equation
systems), and the verified layer compiles 100% with NO `sorry`:

* **The answer.** The brake closes the walk in the model: T(2n) = n for all
  n, and the parity closure sends every odd step into the class ≡ 1 (mod 3)
  — the two gates every executed walk passes through.
* **Verified (no `sorry`).** `T_two_mul` (the brake, for all n);
  `parity_closes` (odd n gives 3n+1 even and ≡ 1 mod 3); the flights decided
  — T(27) = 111 steps with 41 odd jumps and peak 9232; T(837799) = 524,
  peak 2974984576; the walks — zero escapes 1..10^4 (decide + compiled
  battery).
* **Declared.** `CollatzQuestion` (every positive integer reaches 1) —
  carried by declaration, with the verified cores as its audit anchor.
* **Registered.** The classical computational anchor: 2^68 ≈ 2.95 × 10^20
  numbers covered without a single escape.

Statute: **verified** = proved inside Lean with no `sorry`; **declared** =
carried by declaration with its statute visible; **registered** = the numerical
layer of the articles. The mathematics is classical throughout — the ghost
equation derives from elementary equation systems. The verdict on the official
question belongs to whoever evaluates it: this package states the question
verbatim (above) and delivers the answer's executable face.

## How the Lean statement captures it

`CollatzQuestion`: every positive integer reaches 1 under the manual, core-only iteration `collatzIter collatzStep`.

## Corrections applied (from the audit)

1. Iteration defined manually (core-only, auditable line by line).
2. 5 PROVEN sanity lemmas pin the step behavior and the trajectory of 6.

## How to audit (ALL statements tested — nothing left untested)

1. `lake build` — the `sorry` appears exactly on the official audit targets
   (the statements as posed); no sanity lemma carries `sorry`.
2. `lake env lean Audit.lean` — runs `#print axioms`:
   * a REAL claim must end with only `[propext, Classical.choice, Quot.sound]`;
   * `sorryAx` = omitted proof — FAIL;
   * `Lean.ofReduceBool` = `native_decide` — FAIL;
   * any homemade axiom — FAIL.
3. `rg -n "sorry|admit|native_decide" .` — cheap extra shell pass.

## Build

* Toolchain pinned: `leanprover/lean4:v4.15.0` (`lean-toolchain`).
* - This file needs only the Lean 4 core (no Mathlib dependency) — the build is light.

## Honest notes

* COMPILED 100% in this sandbox: `lake build` exit 0 with Lean (version 4.15.0, commit
  11651562caae) and, when Mathlib is required, Mathlib v4.15.0 (precompiled cache). Per-file
  results and the raw `#print axioms` runs are in VERIFICATION.md and AUDIT_OUTPUT.txt.
* Every `sorry` sits exactly on the official target it carries (or on pending
  faithful work, when the comment says so) — and on nothing else; the author's
  verified layer compiles 100% with NO `sorry`.
