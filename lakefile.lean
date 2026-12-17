import Lake
open Lake DSL

package LeanMetricDerivation

@[default_target]
lean_lib LeanMetric

require LeanGaugeDerivation from git "https://github.com/gpartin/LeanGaugeDerivation.git" @ "4a767cd083b7b983f7473f0bc54ae13b73ea259c"
