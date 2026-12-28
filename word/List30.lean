module

public import FiniteReversal
public import Sharp.AllPrices

@[expose] public section

/-! This corollary has only a length and an endpoint condition. -/
namespace H30.Literal

theorem list_upper70 (q : List Nat) (size : q.length = 435)
    (finish : ∀ x < 30, pos 30 q 435 x + x = 29) :
    q.count 15 ≤ 70 := by
  obtain ⟨w,same⟩ := to_sweep30 q size finish
  rw [← same 15]
  exact H30.word_upper70 w (Finset.card_range 30)

end H30.Literal
