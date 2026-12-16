# A χ-regulated local optical metric on the C19 lattice

**LeanMetricDerivation v1.0.0 · Emergent Physics Lab · Greg D. Partin**

How much local geometry can an observer recover from a clock and a wave? In a specified frame the outer transverse characteristic fixes a cone. The radius clock fixes its scale. Together they determine one symmetric four-dimensional tensor.

[Read the derivation](DERIVATION.md) · [Tensor theorem](LeanMetric/OpticalMetric.lean) · [Wave amplitudes](LeanMetric/OpticalBridge.lean) · [Adversarial checks](REVIEW.md)

## Result

Write r and p for the aligned background amplitudes of χ and Ψ, and put x = r²/361 and z = p²/361. The two principal squared speeds are the roots of (s−1)(s−x)−zs = 0. For nonzero r,p the larger root f exceeds one and the smaller root is x/f, strictly between zero and one.

    dτ = √x dt
    dℓ = √(x/f) |dX|
    g  = diag(−x, x/f, x/f, x/f)

The choice of the outer characteristic for ranging, the radius clock and the isotropic frame are explicit inputs. The spatial coefficient equals the smaller root, but that branch is not null for g. The vacuum limit is the flat interval in the chosen units. The construction concerns a homogeneous transverse symbol under refinement. It does not identify a detector, prove a universal metric, or derive gravity for massive bodies.

## Check it locally

Install Lean via elan and use the pinned toolchain and Lake manifest.

```sh
lake exe cache get
lake build
lake env lean Audit.lean
lake env lean Review.lean
```

The last two commands audit the environment and test boundary cases. The compiled library imports only the 37 modules in the proof closure of `LeanMetric.OpticalBridge`. The audit allows only the standard Lean foundations `propext`, `Classical.choice` and `Quot.sound`.

## Source and attribution

The [V3.7 substrate action](https://github.com/gpartin/LeanDiracDerivation/blob/b8e8807cbb5661446389094e208c5684befb2c74/LeanDirac/SubstrateAction.lean) comes through the pinned [LeanGaugeDerivation](https://github.com/gpartin/LeanGaugeDerivation/tree/e48eb1187de34bd8cd3a44634bce118365b20ee6) dependency. This package's v1.0.0 version describes the optical result. The code is MIT licensed. See [audit attribution](AUDIT-LICENSE). Greg D. Partin directed the research. OpenAI Codex wrote and checked the Lean proofs and assisted with exposition.
