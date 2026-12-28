module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Finset.Card

public section

/-!
# The maximum number of halving lines on 30 points

Choose 30 different points of the real plane, with no three on a line.
A halving line has exactly 14 points on each open side. The remaining
two points lie on the line. Equal zero sets count only once, even when
their equations differ. The greatest possible count is 70. This includes
attainment and the upper bound for every such set.
-/
open scoped Classical

/-- The sharp maximum for distinct affine lines in general position. -/
theorem PalomarH30.maximum :
    IsGreatest {p : ℕ | ∃ s : Finset (ℝ × ℝ), s.card = 30 ∧
      (∀ a ∈ s, ∀ b ∈ s, ∀ c ∈ s, a ≠ b → a ≠ c → b ≠ c →
        (b.1-a.1)*(c.2-a.2) - (b.2-a.2)*(c.1-a.1) ≠ 0) ∧
      ∃ lines : Finset (Set (ℝ × ℝ)), lines.card = p ∧
        ∀ ℓ : Set (ℝ × ℝ), ℓ ∈ lines ↔
          ∃ A B C : ℝ, (A ≠ 0 ∨ B ≠ 0) ∧
          ℓ = {x | A*x.1 + B*x.2 + C = 0} ∧
          (s.filter fun x => 0 < A*x.1 + B*x.2 + C).card = 14 ∧
          (s.filter fun x => A*x.1 + B*x.2 + C < 0).card = 14} 70 := by
  sorry
