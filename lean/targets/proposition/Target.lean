import Mathlib

private def hasUniqueUlamSum (a : ℕ → ℕ) (last s : ℕ) : Prop :=
  ∃! ij : ℕ × ℕ, ij.1 < ij.2 ∧ ij.2 ≤ last ∧ a ij.1 + a ij.2 = s

private def isUlamSequence (a : ℕ → ℕ) : Prop :=
  a 0 = 1 ∧ a 1 = 2 ∧
    ∀ last : ℕ, 1 ≤ last →
      a last < a (last + 1) ∧
      hasUniqueUlamSum a last (a (last + 1)) ∧
      ∀ s : ℕ, a last < s → s < a (last + 1) → ¬ hasUniqueUlamSum a last s

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℕ, isUlamSequence a →
    Filter.Tendsto
      (fun N : ℕ => ((Set.range a ∩ Set.Iio N).ncard : ℝ) / (N : ℝ))
      Filter.atTop (nhds (0 : ℝ))
