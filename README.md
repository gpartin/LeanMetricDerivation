# A χ-regulated local optical metric on the C19 lattice

## Research paper

Greg D. Partin (2026). *A χ-regulated local optical metric on the C19 lattice: Material clock reconstruction, conditional radar ranging and an exact local return*, version 1.1.0. [PDF](paper/C19-Optical-Metric-v1.1.0.pdf) · [LaTeX source](paper/C19-Optical-Metric-v1.1.0.tex). Zenodo. [DOI 10.5281/zenodo.25644363](https://doi.org/10.5281/zenodo.25644363).

This revision adds material two-sample radius reconstruction, additive timing ambiguity and a conditional isotropic radar limit, sample-conditioning bounds and counterexamples, and an exact local two-update return under the stated prepared-state and clock assumptions. It does not establish actual optical pulse ranging, a physical detector selecting the outer mode, or massive-body motion. The measurement extension was accepted in [LeanPool PR #1443](https://github.com/LeanPool/lean-pool/pull/1443), upstream commit `78c2e905633ab54fa332d88a42b35d6fb9e3e9d6`, merged at `bb5157f0f70bf326aa913a00310efc2ad77979ad`. The verified owner source snapshot is `91c8d490ce3be33077278cd18466210e148ee13b`.

All versions: [stable concept DOI 10.5281/zenodo.25305647](https://doi.org/10.5281/zenodo.25305647). Cite the specific version DOI when referring to a particular edition.

### Previous edition (historical)

Greg D. Partin (2026). *A χ-regulated local optical metric on the C19 lattice*, version 1.0.0. Zenodo. [DOI 10.5281/zenodo.25305648](https://doi.org/10.5281/zenodo.25305648). [Download paper (PDF)](paper/C19-Optical-Metric-v1.pdf).

The paper records v1.0.0 at upstream commit 8b01b216ff3f9ea58f01e04bce61d60f05f3f103, merged into the existing Dirac project by [LeanPool PR #1393](https://github.com/LeanPool/lean-pool/pull/1393). Later measurement extensions retain their separate assumptions.

The archived paper is reproduced unchanged under its [paper-specific license](paper/NOTICE.md). The repository code retains its own license.

**LeanMetricDerivation v1.0.0 · Emergent Physics Lab · Greg D. Partin**

How much local geometry can an observer recover from a clock and a wave? In a specified frame the outer transverse characteristic fixes a cone. The radius clock fixes its scale. Together they determine one symmetric four-dimensional tensor.

[Read the derivation](DERIVATION.md) · [Tensor theorem](LeanMetric/OpticalMetric.lean) · [Wave amplitudes](LeanMetric/OpticalBridge.lean) · [Adversarial checks](REVIEW.md)

## Result

Write r and p for the aligned background amplitudes of χ and Ψ, and put x = r²/361 and z = p²/361. The two principal squared speeds are the roots of (s−1)(s−x)−zs = 0. For nonzero r,p the larger root f exceeds one and the smaller root is x/f, strictly between zero and one.

    dτ = √x dt
    dℓ = √(x/f) |dX|
    g  = diag(−x, x/f, x/f, x/f)

The choice of the outer characteristic for ranging, the radius clock and the isotropic frame are explicit inputs. The spatial coefficient equals the smaller root, but that branch is not null for g. The vacuum limit is the flat interval in the chosen units. The construction concerns a homogeneous transverse symbol under refinement. It does not identify a detector, prove a universal metric, or derive gravity for massive bodies.

## Operational stress/clock bridge

`LeanMetric/OperationalBridge.lean` provides a typed consumer interface for a
positive clock scale and positive outer-cone scale obtained from internal
readouts. The existing uniqueness theorem then fixes the compatible symmetric
tensor and its signature. This consumes measured inputs without inserting a
continuum metric register or claiming universal GR closure.

## Check it locally

Install Lean via elan and use the active Lean 4.37.0 toolchain and Lake manifest. The archived research and edition-specific source links below retain their original pins.

```sh
lake exe cache get
lake build
lake env lean Audit.lean
lake env lean Review.lean
```

The last two commands audit the environment and test boundary cases. The environment audit visits the production modules imported by `LeanMetric`, including the measurement extensions below. The audit allows only the standard Lean foundations `propext`, `Classical.choice` and `Quot.sound`.

## Source and attribution

The [V3.7 substrate action](https://github.com/gpartin/LeanDiracDerivation/blob/88320fa6e5e5be5f8333c09e674867fc4c8947a1/LeanDirac/SubstrateAction.lean) comes through the pinned [LeanGaugeDerivation](https://github.com/gpartin/LeanGaugeDerivation/tree/4a767cd083b7b983f7473f0bc54ae13b73ea259c) dependency. This package's v1.0.0 version describes the optical result. The code is MIT licensed. See [audit attribution](AUDIT-LICENSE). Greg D. Partin directed the research. OpenAI Codex wrote and checked the Lean proofs and assisted with exposition.

## Material measurements after v1

[MaterialClock](LeanMetric/MaterialClock.lean) derives the radius scale on the exact uniform orbit with nonzero material amplitude and known nonzero sampling step h. From adjacent longitudinal Psi samples x and y take

    sqrt(2 (1 - Re(y/x)) / h^2 - |x|^2) / 19.

The result is |r|/19 at each site and interval. The step and the amplitude units are calibration inputs. On a single transverse mode in the linearized rows, the ratio of the transverse and longitudinal phase advances gives the relative phase factor. This cancels the shared phase convention. It does not resolve a phase alias, construct a return pulse or establish this calibration during a nonlinear signal. The ranging experiment remains open.

## What a network of clocks can determine

[Timing](LeanMetric/Synchronization.lean) treats leg times on a complete
station network with additive travel times. Two tables agree on all closed
trips precisely when they differ by station clock offsets. Two-leg returns
and triangles through one station suffice to construct the offsets.
A convention with equal outbound and inbound times exists exactly when all
those triangles take the same time in both directions. This algebra does
not select a synchronization or guarantee positive times for arbitrary
offsets. The two-station proof explicitly enforces positivity.

For the chosen outer mode, a common limiting squared speed and a measured
total return time following the stated travel law imply the same limiting
ruler along every fixed unit direction. This uses the C19 spatial refinement
theorem. Propagation of actual return pulses remains a separate obligation.

## When the samples are reliable

[PacketReadout](LeanMetric/PacketReadout.lean) bounds the transverse
phase-factor error by a weighted mode spread plus the two sample errors,
divided by the magnitude of the combined initial reading. Near cancellation,
two nearly equal complex factors can still give a finite error. The algebraic
example makes no assumption that these factors are unit-modulus modes.

For the longitudinal clock, subtract the expected next sample and divide
by the current sample and the squared step. Twice the real part of that
residual enters the squared-radius estimate with a minus sign. Convergence
of the measured amplitude and vanishing real residual suffice. Even a
sample error that vanishes quadratically in the step can leave a fixed
radius bias. This is an exact sensitivity example for the estimator.
Actual boundary returns and nonlinear distortions still need bounds from
the field evolution before these tests certify an experiment.

## A local return on the clock trajectory

[Echo](LeanMetric/Echo.lean) uses the exact coupled update twice. A transverse
disturbance at a single site initially points along the same field ratio as
the rotating background. Reversal fixes the previous launch layer so that
the transverse signal at the source vanishes at the next layer. `localOnly`
checks both initial layers outside the source against the unperturbed orbit.
There are no later adjustments.

At that next layer a distinct neighbor receives a nonzero transverse chi
signal. One layer later, add the known launch value to the source reading
to remove the centered update's local memory term. The remainder is nonzero.
`reflected` computes its magnitude and phase, including all two-bond return
paths and the area response. The longitudinal Psi samples still give the
same clock calibration on the outgoing interval at the neighbor and the
return interval at the source. Radius 19, material amplitude 1 and step
1/19 meet the clock conditions.

This is a local return through the medium. It does not resolve a particular
reflector, identify a Maxwell packet, or measure an optical range. The prepared
launch selects a timing pattern. The nonzero return follows from the forces.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)
