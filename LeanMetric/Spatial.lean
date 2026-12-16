module
public import LeanMetric.Variation
public import LeanGauge.FaceForce

@[expose] public section
namespace LeanMetric
open LeanGauge LeanDirac
noncomputable section
variable {S : Type} [Fintype S]

/-- Both directed orientations enter the native action. -/
def lap (G : C19Lattice S) (f : S → ℂ) (x : S) : ℂ :=
  2 * ∑ n, (c19Weight n : ℂ) * (f (G.neighbor x n) - f x)

/-- Discrete integration by parts for arbitrary complex fields. -/
theorem parts (G : C19Lattice S) (f g : S → ℂ) :
    (∑ e, (c19Bond G e).weight * dotC (jump f (c19Bond G e)) (jump g (c19Bond G e))) =
      ∑ x, -dotC (lap G f x) (g x) := by
  let rev : C19Edge S ≃ C19Edge S :=
    Function.Involutive.toPerm (reverseC19Edge G) (by
      rintro ⟨x,n⟩
      simp [reverseC19Edge, G.neighbor_reverse, c19_reverse_involutive])
  let term := fun e : C19Edge S =>
    c19Weight e.2 * dotC (f e.1 - f (G.neighbor e.1 e.2)) (g e.1)
  have split (e : C19Edge S) :
      (c19Bond G e).weight * dotC (jump f (c19Bond G e)) (jump g (c19Bond G e)) =
      term e + term (rev e) := by
    change _ = term e + term (reverseC19Edge G e)
    simp [term, reverseC19Edge, G.neighbor_reverse, c19_reverse_weight,
      c19Bond, jump, dotC, Complex.mul_re]
    ring
  simp only [split, Finset.sum_add_distrib, Equiv.sum_comp rev term]
  rw [Fintype.sum_prod_type, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  simp [lap, term, dotC, Complex.mul_re, Complex.re_sum,
    Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib,
    ← Finset.sum_neg_distrib]
  first | ring1 | (apply Finset.sum_congr rfl; intro n _; ring)

def alter (r p u v : S → ℂ) (d : State S) (i : S) :=
  d.chi i 0*p i - d.chi i 2*v i + (u i*d.psi i 2 - r i*d.psi i 0)

omit [Fintype S] in
theorem split_bonds (r p u v : S → ℂ) (d : State S) (e : Bond S) :
    exteriorAreaBondFirstVariation 19 (fields r p u v) d e +
    substrateChiSpringBondFirstVariation (fields r p u v) d e =
      e.weight * dotC (jump (area r p u v) e) (jump (alter r p u v d) e) / 361 +
      e.weight * dotC (jump u e) (jump (fun i => d.chi i 0) e) +
      e.weight * dotC (jump r e) (jump (fun i => d.chi i 2) e) := by
  simp [fields, exteriorAreaBondFirstVariation, substrateChiSpringBondFirstVariation,
    bondAreaDifference, bondAreaFirstVariation, chiBondDifference, chiBondFirstVariation,
    wedgeFirstVariation, c3RealPair, c3Add, difference, wedge, Fin.sum_univ_succ,
    jump, area, alter, dotC]
  ring

def loadR (r p u v : ℂ) :=
  radial (Complex.normSq r + Complex.normSq u) + (Complex.normSq p + Complex.normSq v)
def loadP (r p u v : ℂ) :=
  Complex.normSq r + Complex.normSq u + Complex.normSq p + Complex.normSq v

omit [Fintype S] in
theorem split_site (r p u v : S → ℂ) (d : State S) (i : S) :
    substrateSitePotentialFirstVariation 19 (fields r p u v) d i =
    loadR (r i) (p i) (u i) (v i) * (dotC (u i) (d.chi i 0) + dotC (r i) (d.chi i 2)) +
    loadP (r i) (p i) (u i) (v i) * (dotC (v i) (d.psi i 0) + dotC (p i) (d.psi i 2)) := by
  simp [substrateSitePotentialFirstVariation, substrateRadialWellFirstVariation, fields,
    density, c3RealPair, Fin.sum_univ_succ, dotC, radial, loadR, loadP]
  ring

end
end LeanMetric
