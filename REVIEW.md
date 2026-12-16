# Adversarial review · 16 December 2026

Scope: the mathematical claim in [the derivation](DERIVATION.md). These were two internal passes by the implementing agent. There was no independent referee, LeanPool acceptance or experimental validation.

## First pass

- **High, closed.** A real determinant zero alone did not give nonzero matter and regulator amplitudes. The new `realized` proof uses `Branches.amplitudes` (Lean name `LeanMetric.amplitudes`) and both unit rotor laws. The determinant statement accepts arbitrary algebraic loads. The rotating interpretation now uses the native loads with explicit nonnegativity. `badLoad` rejects r = p = 1, while `goodLoad` exhibits admissible r = 19, p = 1.
- **High, closed.** The bounded unscaled C19 symbol cannot diverge on a fixed mesh. `meshLaw`, `meshLimit` and `speedLimit` specify a family of normalized spatial symbols for each fixed direction and link the modulation parameter to squared phase speed. No decrease in the physical wavelength relative to a fixed lattice pitch is asserted.

## Second pass

- Checked the exact 4 by 4 matrix against its quadratic form and both inverse products. The uniqueness proof uses symmetry, the clock and a directional cone. Timing a single round trip is insufficient.
- Rechecked degenerate limits separately. The strict root split requires nonzero amplitudes. The vacuum limit does not divide by the separation. At zero radius the proposed tensor need not be invertible.
- Rejected the claim that both distinct characteristics are null for this tensor. This result does not exclude a shared geometry with timelike matter trajectories.
- Rechecked the carrier restrictions, positivity of the step and the chosen mesh, the limit along a fixed unit direction, and all imports for nonstandard axioms. [Regression checks](Review.lean) include a negative load, two incompatible cones and a vacuum null vector.
- No critical or high findings remain for this scope. The proof establishes existence in each strict outer bracket under refinement and a conditional phase-speed conversion for converging squared parameters. It makes no claim of convergence for arbitrary sequences of roots, finite-box eigenfunctions, or nonlinear packets.
