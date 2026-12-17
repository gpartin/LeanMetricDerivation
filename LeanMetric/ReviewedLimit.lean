/-
Copyright (c) 2026 G. D. Partin and Lean Pool contributors.
Adapted from Lean Pool under Apache 2.0. See LICENSE-LeanPool and REVIEWED-SOURCES.md.
-/
module
public import LeanMetric.OpticalBridge

@[expose] public section
namespace LeanMetric
open LeanGauge LeanDirac
noncomputable section

/-- One step of a rotating field at phase increment `x`, with load `m`,
diagonal coefficient `d`, and coupling coefficient `c`. -/
def RotatingRow (a U V : ℂ) (x h L m d c : ℝ) : Prop :=
  a * (circle x * U) = 2 * U - star a * (star (circle x) * U) +
    (h : ℂ) ^ 2 * (-(m : ℂ) * U - L * ((d : ℂ) * U - c * V))

/-- The regulator and matter rows at a common spatial eigenvalue and phase increment. -/
def CoupledRows (a b U V : ℂ) (r p x h L : ℝ) : Prop :=
  RotatingRow a U V x h L (massA r p) (m11 p) (mix r p) ∧
    RotatingRow b V U x h L (massB r p) (m22 r) (mix r p)

end
end LeanMetric

namespace LeanMetric.LocalTensor
open LeanDirac LeanGauge Filter Topology LeanMetric.Interval
noncomputable section

theorem normalizedZoomLimit {a : ℕ → ℝ} {i j k : ℝ}
    (dir : i ^ 2 + j ^ 2 + k ^ 2 = 1) (ha : Tendsto a atTop (𝓝 0)) :
    Tendsto (fun n => zoom19 (a n) i j k) atTop (𝓝 12) := by
  simpa only [dir, mul_one] using (spatial_refinement ha i j k).2

theorem speedLimitEventually {a e T y : ℕ → ℝ} {i j k f : ℝ} (dir : i ^ 2 + j ^ 2 + k ^ 2 = 1)
    (ha : Tendsto a atTop (𝓝 0)) (nonzero : ∀ᶠ n in atTop, a n ≠ 0 ∧ e n ≠ 0 ∧ T n ≠ 0)
    (hy : Tendsto (fun n => y n ^ 2) atTop (𝓝 f)) :
    Tendsto (fun n => ((T n * y n) / (T n * e n) /
      (a n / pitch (a n) (e n) i j k)) ^ 2) atTop (𝓝 f) := by
  have zoom := ((normalizedZoomLimit dir ha).div_const 12).sqrt
  rw [show Real.sqrt ((12 : ℝ) / 12) = 1 by norm_num] at zoom
  have speed := hy.mul (zoom.pow 2)
  rw [one_pow, mul_one] at speed
  apply speed.congr'
  filter_upwards [nonzero] with n ⟨mesh, scale, step⟩
  rw [← mul_pow, div_div_eq_mul_div]
  unfold pitch
  congr 1
  field_simp

end
end LeanMetric.LocalTensor
