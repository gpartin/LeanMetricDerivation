import Lake
open Lake DSL

package LeanMetricDerivation

@[default_target]
lean_lib LeanMetric

require LeanGaugeDerivation from git "https://github.com/gpartin/LeanGaugeDerivation.git" @ "391a88eec98b864e2fa1b02ad057493bd35c94fd"
