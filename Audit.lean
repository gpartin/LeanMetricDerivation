import LeanMetric
import Mathlib.Util.AssertNoSorry
/- Audit adapted from LeanGauge.EnvironmentAudit by G. D. Partin. See AUDIT-LICENSE. -/
/-! Compiler-environment audit used by the publication boundary. -/

open Lean Meta Elab Command

private meta def allowedFoundationAxiom (name : Name) : Bool :=
  name == ``propext || name == ``Classical.choice || name == ``Quot.sound

/--
Audit every compiled declaration owned by a `LeanMetric` production module.
This operates on Lean's environment, so source-level comments, literals,
escaped identifiers and declaration modifiers cannot disguise a custom axiom,
`sorry`, or a dependency on a nonstandard axiom imported from another module.
-/
elab "#audit_lean_metric_environment" : command => do
  let env ← getEnv
  for h : moduleIdx in *...env.header.moduleNames.size do
    let moduleName := env.header.moduleNames[moduleIdx]
    if moduleName == `LeanMetric || moduleName == `LeanMetricAudit ||
        moduleName.toString.startsWith "LeanMetric." then
      logInfo m!"LEAN_METRIC_AUDITED_MODULE {moduleName}"
      let moduleData := env.header.moduleData[moduleIdx]!
      for h : declarationIdx in *...moduleData.constNames.size do
        let name := moduleData.constNames[declarationIdx]
        let some _info := env.find? name |
          throwError "production declaration missing from environment: {name}"
        let axioms ← Lean.collectAxioms name
        if axioms.contains name then
          throwError "custom axiom declaration in production module: {name}"
        if axioms.contains ``sorryAx then
          throwError "production declaration contains sorry: {name}"
        for axiomName in axioms do
          unless allowedFoundationAxiom axiomName do
            throwError
              "production declaration {name} depends on nonstandard axiom: {axiomName}"
  logInfo "LEAN_METRIC_ENVIRONMENT_AUDIT_PASS"

#audit_lean_metric_environment
