import LeanMetric

#print axioms LeanMetric.LocalTensor.opticalMetric
#print axioms LeanMetric.LocalTensor.vacuumLimit
#print axioms LeanMetric.LocalTensor.realized
#print axioms LeanMetric.LocalTensor.speedLimit
#print axioms LeanMetric.LocalTensor.rotatingBackground
open LeanMetric LeanMetric.LocalTensor
example : ¬ (∀ r p : ℝ, r ≠ 0 → p ≠ 0 → 0 ≤ massA r p) :=
  fun h => (not_le.mpr badLoad) (h 1 1 one_ne_zero one_ne_zero)
example : ¬ ∃ g, Fits 1 2 g ∧ Fits 1 1 g := by
  rintro ⟨g,h,k⟩
  rw [unique (by norm_num : (0:ℝ) < 2) h] at k
  have u := k.null 1 1 0 0 (by norm_num)
  rw [interval] at u
  norm_num at u
example : form (metric 1 (Interval.fast 1 0)) 1 0 0 1 = 0 := by
  rw [vacuum]; norm_num

#print axioms LeanMetric.LocalTensor.speedLimitEventually

#print axioms LeanMetric.LocalTensor.recover_radius
#print axioms LeanMetric.LocalTensor.clock_on_orbit
#print axioms LeanMetric.LocalTensor.visible_row
