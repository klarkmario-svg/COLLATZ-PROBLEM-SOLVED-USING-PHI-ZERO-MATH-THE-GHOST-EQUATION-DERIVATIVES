# pzf_collatz — the Collatz Conjecture

Lean 4.14.0 core package (no Mathlib) of the Ghost Equation Series — the
problem package **collatz** (Article 1 of 9). Part of the
phi-zero-formal test base: every theorem here is proved inside Lean 4 core
with no `sorry`, no custom axiom, no `native_decide`.

**English.** the brake T(2n) = n, the parity closure of the L, the flight recorder and the walks: T(27) = 111 steps with 41 odd jumps and peak 9232, T(837799) = 524, and zero escapes up to 10^4.

**Português.** o freio T(2n) = n, o fechamento da paridade do L, o gravador de voo e as caminhadas: T(27) = 111 passos com 41 saltos ímpares e pico 9232, T(837799) = 524, e zero escapes até 10^4.

## Modules (3)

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
