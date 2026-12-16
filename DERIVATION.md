# A χ-regulated local optical metric

**v1.0.0** · LeanMetricDerivation · V3.7 substrate action

An observer measures time with the local χ radius clock and distance by timing the return of a specified wave. What symmetric metric is compatible with those two measurements? Under the conditions below there is exactly one. The [main theorem](LeanMetric/OpticalMetric.lean) is `LeanMetric.LocalTensor.opticalMetric`. The [refinement and amplitude proof](LeanMetric/OpticalBridge.lean) supplies the admissibility and mesh conditions below. The [coordinate proof](LeanMetric/LocalTensor.lean) starts with all ten independent entries free.

## Statement and assumptions

Use a locally homogeneous, aligned background with nonzero real amplitudes r and p for χ and Ψ. The physical magnitudes are |r| and |p|. For a real rotating history require both action loads A = 3(r²−361)⁵/19⁸ + p² and B = r²+p² to be nonnegative with a sufficiently small time step. Nonzero amplitudes alone only suffice for the polynomial and metric calculation. Consider the transverse sector and the resolved isotropic spatial limit in the background frame. Normalize the vacuum speed to one. Choose the radius clock and use the outer transverse characteristic for ranging. The cone is specified in every spatial direction in this frame. A two-way time alone would not establish that directional assumption.

Define x = r²/361 and z = p²/361. Let f be the larger root and l the smaller root of

    (s−1)(s−x) − z s = 0.

Then 0 < l < 1 < f, with lf = x. A reference coordinate separation d takes 2d/√f in coordinate time for a round trip. Half the elapsed local time gives the measured distance √(x/f) d. A lattice step alone sets no physical length.

    dτ = √x dt
    g = diag(−x, x/f, x/f, x/f)
    ds² = −x dt² + (x/f) |dX|²

Here X denotes the three spatial coordinates. The result is local. In general f depends on both field amplitudes. Eliminating p needs a preparation law, as described in [the distance analysis](DISTANCE.md).

## Read the proof in four steps

1. **Start with the action.** The bond and inertia identities in [Response](LeanMetric/Response.lean) give the transverse stiffness and kinetic form. [Refinement](LeanMetric/Refinement.lean) supplies the C19 isotropic symbol in the resolved limit. The factor 12 is absorbed in the reference speed.
2. **Identify the signal.** [Optical](LeanMetric/Optical.lean) links the homogeneous rotating determinant to the two-root polynomial. The main theorem obtains real determinant zeros inside every strict bracket about the outer root under joint refinement. The [bridge](LeanMetric/OpticalBridge.lean) verifies both nonzero amplitudes and the centered carrier equations at the native loads. For each fixed unit direction the spatial phase increment a, inverse symbol scale e and time parameter T tend to zero through positive values. The mesh Δ = a e √(zoom19/12) obeys Δ/(a e) → 1. The spatial operator is rescaled to raw19/(12 Δ²), and the time step is T e. This is a statement about the refined symbol. It gives no arbitrarily high frequencies on the fixed C19 stencil. No detector response or packet transport through an inhomogeneous region is assumed proven.
3. **Fix the tensor.** [Interval](LeanMetric/Interval.lean) gives the radar coefficient. The clock fixes the time entry. Opposite axial rays fix the three spatial diagonal entries and eliminate the three time-space entries. Three rays along pairs of axes eliminate the remaining mixed entries. [LocalTensor](LeanMetric/LocalTensor.lean) verifies uniqueness among symmetric matrices, the quadratic form, one negative and three positive diagonal entries, and a two-sided inverse.
4. **Check the boundary of the claim.** The main theorem proves that the inner characteristic cannot also be null for this tensor at nonzero population. This does not decide whether a massive body can follow timelike paths of the same metric. The separate theorem `vacuumLimit` gives the flat interval as x → 1 and z → 0 without dividing by the root separation. The exact endpoint is `vacuum`.

## How to check v1

Build the narrow entry point with `lake build LeanMetric.OpticalBridge`. In a Lean file with `import LeanMetric.OpticalBridge`, check the following.

```lean
#check LeanMetric.LocalTensor.opticalMetric
#check LeanMetric.LocalTensor.realized
#check LeanMetric.LocalTensor.speedLimit
#check LeanMetric.LocalTensor.vacuumLimit
#print axioms LeanMetric.LocalTensor.opticalMetric
#print axioms LeanMetric.LocalTensor.vacuumLimit
```

For the full library, run `lake build` followed by `lake env lean Audit.lean`. The proof uses no simulations, numerical fits or external root certificates.
