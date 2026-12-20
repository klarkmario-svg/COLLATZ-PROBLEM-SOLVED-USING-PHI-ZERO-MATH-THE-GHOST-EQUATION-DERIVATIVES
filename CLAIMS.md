# CLAIMS — pzf_collatz (collatz)

Statute of every item: **verified** = proved inside this package's Lean 4
core (no `sorry`, no custom axiom, no `native_decide`); **declared** = the
author's structural reading, carried by the package as a `def : Prop` bridge
with the verified cores as its audit anchor; **registered** = the paper's
own compiled/float layer, quoted and re-executed where the kernel decides.

| File | Claim | Statute |
|---|---|---|
| `Collatz.lean` | `T_two_mul` — the brake at the spine: T(2n) = n for all n | verified |
| `Collatz.lean` | `parity_closes` — odd n gives 3n+1 even and ≡ 1 (mod 3) | verified |
| `Collatz.lean` | `flight_27` — T(27) = 111 steps, 41 odd jumps, peak 9232 (decide) | verified |
| `Collatz.lean` | `flight_837799` — T(837799) = 524, peak 2974984576 (decide) | verified |
| `Collatz.lean` | the walks: zero escapes 1..10^4 (decide + compiled battery) | verified |
| `GhostRing.lean` | the golden ring Z[Φ]: ghost law, damping, twelve products | verified |
| `PhiZero.lean` | the phi-zero mode in three floors (Listing 1) | verified |

The declared bridges of this package: .
The classical problem stays open in the statute.
