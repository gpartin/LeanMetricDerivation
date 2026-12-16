import Lake
open Lake DSL
package LeanMetricDerivation
require LeanGaugeDerivation from git
  "https://github.com/gpartin/LeanGaugeDerivation.git" @ "e48eb1187de34bd8cd3a44634bce118365b20ee6"
@[default_target]
lean_lib LeanMetric
