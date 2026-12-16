module
public import LeanMetric.Clock

@[expose] public section
namespace LeanMetric
noncomputable section

/-- Squared ratio of two radar distances on the same baseline.
This finite path observable need not be a local tensor component. -/
def rangeRatio (body control : ℝ) := (body / control)^2

theorem range_enclosure {a b c d x y : ℝ}
    (ha : 0 ≤ a) (hc : 0 < c) (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) :
    rangeRatio a d ≤ rangeRatio x y ∧ rangeRatio x y ≤ rangeRatio b c := by
  have h := hc.trans_le hy.1
  exact ⟨pow_le_pow_left₀ (div_nonneg ha (h.le.trans hy.2))
    (div_le_div₀ (ha.trans hx.1) hx.1 h hy.2) 2,
    pow_le_pow_left₀ (div_nonneg (ha.trans hx.1) h.le)
    (div_le_div₀ ((ha.trans hx.1).trans hx.2) hx.2 hc hy.1) 2⟩

/-- Sharp test for whether closed interval data permit unit ratio.
Touching intervals leave equality possible. -/
theorem unit_in_range {a b c d : ℝ} (ha : 0 ≤ a) (hab : a ≤ b)
    (hc : 0 < c) (hcd : c ≤ d) :
    (rangeRatio a d ≤ 1 ∧ 1 ≤ rangeRatio b c) ↔ a ≤ d ∧ c ≤ b := by
  have hd := hc.trans_le hcd
  have h := div_nonneg ha hd.le
  have k := div_nonneg (ha.trans hab) hc.le
  rw [← div_le_one hd, ← one_le_div hc]
  unfold rangeRatio
  constructor
  · rintro ⟨x,y⟩
    constructor <;> nlinarith
  · rintro ⟨x,y⟩
    constructor <;> nlinarith

end
end LeanMetric
