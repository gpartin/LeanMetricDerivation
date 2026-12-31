import Lake
open Lake DSL

package LeanMetricDerivation

@[default_target]
lean_lib LeanMetric

require LeanGaugeDerivation from git "https://github.com/gpartin/LeanGaugeDerivation.git" @ "0b48f689787f00e81dfdaffc685d26e2f01d7b82"
