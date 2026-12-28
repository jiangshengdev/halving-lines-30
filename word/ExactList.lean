module

public import FromSweep
public import List30
public import Sharp.Exact

@[expose] public section

/-! A finite-list formulation of the exact 30-label gate maximum. -/
namespace H30.Literal

theorem list_exact :
    IsGreatest {p : Nat | ∃ q : List Nat, q.length = 435 ∧
      (∀ x < 30, pos 30 q 435 x + x = 29) ∧ q.count 15 = p} 70 := by
  rw [same_counts]
  exact H30.exact_words

end H30.Literal
