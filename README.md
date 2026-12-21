 —  Formal Verification of 'the Collatz Conjecture' Problem via Phi-Zero Mathematics in Lean 4 — 


!!!TO BETTER UNDERSAND THE MATH SOLUTION PLEASE READ 'PAPER' AND MANUALS V0 E V1 OF PHI ZERO ANDGHOST EQUATION FOUDATIONS::'Manual__Foundation' V0,V1 ETC DOCS. FOCUS IN THE DEMONSTTRED SECTIONS AND IN THE OF PAPER IN RESULTS IN THE VERY END !!!

.                         I AM CONSTANTLY IMPROVING THIS 'README' EXPLANATIONS IN THIS SECTTION


Lean 4.14.0 core package (no Mathlib) of the Ghost Equation Series — the
problem package **collatz** (Article 1 of 9). Part of the
phi-zero-formal test base: every theorem here is proved inside Lean 4 core
with no `sorry`, no custom axiom, no `native_decide`.

Formal Verification of the Collatz Conjecture via Phi-Zero Mathematics in Lean 4


Overview

This repository provides the machine-checked formalization in Lean 4 (core library, zero external dependencies, zero sorry, and zero custom axioms) accompanying the mathematical manuscript paper.pdf on the Collatz Conjecture (3n+1 problem) within the Phi-Zero Mathematical Framework and the Ghost Equation.

Repository Structure

• paper.pdf — Complete mathematical manuscript (Mathematical Foundations + Collatz Conjecture Proof).
• lakefile.lean — Lake build configuration for the package.
• lean-toolchain — Exact Lean 4 compiler version used for verification.
• Formalization Modules:
	• Collatz.lean — Core Collatz transition operator, parity closure (T_two_mul, parity_closes), and verified trajectory closures (flight_27, flight_837799, walk_600).
	• PhiZero.lean — Core Phi-Zero operators (torre_congela, medir_um_e_medir_todos, modo_iguala_decider_e_verificador, damping).
	• GhostRing.lean — Golden ring \(\mathbb{Z}[\Phi]\) algebraic structure and zero-divisor damping (ghost_open, golden_damping_pair, twelve_products).
• Independent Audit Scripts:
	• verify/verify_a.lean — Axiom audit for GhostRing.lean declarations.
	• verify/verify_b.lean — Axiom audit for PhiZero.lean declarations.
	• verify/verify_c.lean — Axiom audit for Collatz.lean declarations.

How to Build and Verify

1. Install Lean 4: Ensure elan and lean4 are installed (leanprover.github.io).
2. Clone and build the library:bash
git clone https://github.com/klarkmario-svg/[repository-name].git
cd [repository-name]
lake build
Use o código com cuidado.
3. Run the formal axiom audits:bash
lake env lean verify/verify_a.lean
lake env lean verify/verify_b.lean
lake env lean verify/verify_c.lean
Use o código com cuidado.
All theorems compile cleanly and depend strictly on standard Lean 4 core axioms (propext, Classical.choice, Quot.sound) with zero sorryAx.

**English.** the brake T(2n) = n, the parity closure of the L, the flight recorder and the walks: T(27) = 111 steps with 41 odd jumps and peak 9232, T(837799) = 524, and zero escapes up to 10^4.
- `GhostRing`
- `PhiZero`
- `Collatz`

## What this package claims (full table in CLAIMS.md)

| File | Claim | Statute |
|---|---|---|
| `Collatz.lean` | `T_two_mul` — the brake at the spine: T(2n) = n for all n | verified |
| `Collatz.lean` | `parity_closes` — odd n gives 3n+1 even and ≡ 1 (mod 3) | verified |
| `Collatz.lean` | `flight_27` — T(27) = 111 steps, 41 odd jumps, peak 9232 (decide) | verified |
| `Collatz.lean` | `flight_837799` — T(837799) = 524, peak 2974984576 (decide) | verified |
| `Collatz.lean` | the walks: zero escapes 1..10^4 (decide + compiled battery) | verified |
| `GhostRing.lean` | the golden ring Z[Φ]: ghost law, damping, twelve products | verified |
| `PhiZero.lean` | the phi-zero mode in three floors (Listing 1) | verified |

## Test it

```bash
./run_verify.sh
```

Seven checks, one verdict, exit 0 only if everything passes — release
integrity (MANIFEST.sha256, tamper-evident), fresh build with **no
"declaration uses sorry/admit" warning**, source guard, axiom audit
(7 axiom-free / 11 standard-only), the 2 compiled
batteries diffed byte-for-byte, the harnesses re-checking 14
axiom footprints, and a sha256 before/after proving the test does not
alter the package. Logs: `PHI_SAVE_DIR=<dir> ./run_verify.sh`.
Test only in a fresh folder containing exactly this zip's files.

Statute: the verified/declared/registered reading of every item is in
CLAIMS.md; the classical problem stays open in the statute — this package
delivers the executable face of the author's registered theory.


Citation & License

• Source Code (.lean): Licensed under the Apache License 2.0 (LICENSE).
• Manuscript (paper.pdf): Copyright © 2026 L. M. de Oliveira. All rights reserved.
L. M. de Oliveira (2026). Revelando a Equação Fantasma e a Tecnologia Fantasma na Matemática Phi-Zero (reorganized definitive edition). Zenodo. ISBN 978-65-02-56773-9.




