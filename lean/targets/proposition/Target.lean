import Mathlib

open Set Filter Complex
open scoped Topology BigOperators

def wishpool_target_prop : Prop :=
  ∀ q : ℝ, 0 < q →
    let m : ℕ := ⌈q⌉₊ - 1
    let r : ℝ := q - (m : ℝ)
    let F : ℝ → ℝ := fun s =>
      (HurwitzZeta.hurwitzZeta (r : UnitAddCircle) (s : ℂ) -
        (∑ j ∈ Finset.range m, 1 / ((j : ℂ) + (r : ℂ)) ^ (s : ℂ)) -
        Complex.digamma (1 - (s : ℂ))).re
    StrictConvexOn ℝ (Set.Ioo 0 1) F ∧
    StrictMonoOn F (Set.Ioo 0 1) ∧
    ∃ L : ℝ, Tendsto F (𝓝[<] (1 : ℝ)) (𝓝 L) ∧
      (∀ s ∈ Set.Ioo (0 : ℝ) 1, s < F s ∧ F s < F 0 + (L - F 0) * s) ∧
      (∀ a b : ℝ, (∀ s ∈ Set.Ioo (0 : ℝ) 1, F s ≤ a + b * s) →
        ∀ s ∈ Set.Ioo (0 : ℝ) 1, F 0 + (L - F 0) * s ≤ a + b * s)
