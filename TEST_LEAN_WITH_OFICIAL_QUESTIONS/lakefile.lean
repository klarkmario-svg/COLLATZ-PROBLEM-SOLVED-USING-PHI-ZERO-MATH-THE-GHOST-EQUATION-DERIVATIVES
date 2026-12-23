import Lake
open Lake DSL

package «collatz» where
  -- PROJECT RULE: no `native_decide` — it introduces `Lean.ofReduceBool`
  -- and fails the axiom audit (see Audit.lean).

@[default_target]
lean_lib «Collatz» where
  -- root module: Collatz.lean
