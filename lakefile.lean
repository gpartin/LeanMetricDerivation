import Lake
open Lake DSL

package LeanMetricDerivation

@[default_target]
lean_lib LeanMetric

require LeanGaugeDerivation from git "https://github.com/gpartin/LeanGaugeDerivation.git" @ "2db5707927586f7e3f2ce694d6c7e71d55097d00"
