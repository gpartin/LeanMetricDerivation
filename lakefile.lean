import Lake
open Lake DSL

package LeanMetricDerivation

@[default_target]
lean_lib LeanMetric

require LeanGaugeDerivation from git "https://github.com/gpartin/LeanGaugeDerivation.git" @ "f6de20bd2b62e6c4960f279b0f2e3745242ec32e"
