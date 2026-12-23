# CLAIMS — Collatz Conjecture

| Target (`#print axioms`) | Meaning | Verbatim source | Proof |
|---|---|---|---|
| `pzf_collatz` | official statement target | Standard literature statement (NOT a Clay problem). | `sorry` |
| `sanity_collatz_6_first` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_collatz_6_third` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_collatz_6_hits_one` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_collatz_odd` | proven sanity lemma | this session | PROVEN (no sorry) |
| `sanity_collatz_even` | proven sanity lemma | this session | PROVEN (no sorry) |

## What the axiom audit does NOT catch

Empty theorems, degenerate definitions, degenerate models. Countered here by: manual core-only definitions plus proven sanity lemmas pinning the behavior.

## Current state

Every audit target carries exactly the official statement it is named after
(the `sorry` sits on the target, never on a hidden assumption); the author's
verified layer compiles 100% with NO `sorry` (see README, "The author's
answer"). For the Clay problems, a sorry-free proof of one target is what the
US$ 1,000,000 prize evaluates. The official alternative statements of this problem are ALL formalized and ALL
audited. COMPILED 100% in this sandbox: `lake build` exit 0 (Lean 4.15.0; see
VERIFICATION.md and AUDIT_OUTPUT.txt).
