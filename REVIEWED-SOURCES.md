# Reviewed results

The additions in this revision are adapted from [Lean Pool at 3bd5a9a3fa55fc75099ac90a48da4cafe8e08151](https://github.com/LeanPool/lean-pool/tree/3bd5a9a3fa55fc75099ac90a48da4cafe8e08151/LeanPool/LatticeDiracDerivation).
The original repository license remains in effect for the original material. The imported Lean Pool contributions retain their Apache 2.0 license in LICENSE-LeanPool.
G. D. Partin directed the project. AI assisted with proof implementation and this port.

The strengthened speed estimate in LeanMetric.ReviewedLimit is based on the reviewed OpticalBridge proof, including the changes in [Lean Pool #1393](https://github.com/LeanPool/lean-pool/pull/1393).
The earlier speedLimit interface remains available. The new speedLimitEventually only needs eventual nonzero mesh, scale and step, a vanishing mesh, a unit direction and convergence of the squared frequency.
