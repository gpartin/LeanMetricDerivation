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

The [V3.7 substrate action](https://github.com/gpartin/LeanDiracDerivation/blob/88320fa6e5e5be5f8333c09e674867fc4c8947a1/LeanDirac/SubstrateAction.lean) comes through the pinned [LeanGaugeDerivation](https://github.com/gpartin/LeanGaugeDerivation/tree/4a767cd083b7b983f7473f0bc54ae13b73ea259c) dependency. This package's v1.0.0 version describes the optical result. The code is MIT licensed. See [audit attribution](AUDIT-LICENSE). Greg D. Partin directed the research. OpenAI Codex wrote and checked the Lean proofs and assisted with exposition.

## Material measurements after v1

[MaterialClock](LeanMetric/MaterialClock.lean) derives the radius scale on the exact uniform orbit with nonzero material amplitude and known nonzero sampling step h. From adjacent longitudinal Psi samples x and y take

    sqrt(2 (1 - Re(y/x)) / h^2 - |x|^2) / 19.

The result is |r|/19 at each site and interval. The step and the amplitude units are calibration inputs. On a single transverse mode in the linearized rows, the ratio of the transverse and longitudinal phase advances gives the relative phase factor. This cancels the shared phase convention. It does not resolve a phase alias, construct a return pulse or establish this calibration during a nonlinear signal. The ranging experiment remains open.
