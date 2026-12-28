module

public import Sharp.Residual

@[expose] public section

/- The endpoint comparison only. No part of Sharp.Exact imports this file. -/
namespace H30.Review
open Join
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option synthInstance.maxSize 512

def rest (r : Residual) : Nat :=
  15 + Budget.charge r.x (15-r.b) + Budget.charge r.y (15-r.a) +
  target r.a 0 2 r.x + target r.b 0 2 r.y

def verifiedCap (r : Residual) : Nat := finish 12 r.b r.a 0 0 r.x

def sensitive : List (List Nat) := [[1,9],[1,10],[2,8],[2,10],[2,11],[3,9]]
def chosen : List Residual :=
  rows.filter fun r => r.a == 6 && r.b == 7 && sensitive.contains r.x

theorem six : (chosen.map fun r => (r.x, r.y, rest r, 133-rest r, verifiedCap r)) =
    [([1,9],[3,11],87,46,45), ([1,10],[2,11],86,47,46),
     ([2,8],[4,10],89,44,43), ([2,10],[2,10],87,46,45),
     ([2,11],[1,10],86,47,46), ([3,9],[3,9],89,44,43)] := by decide +kernel

theorem all49 : rows.length = 49 ∧ rows.all (fun r => decide
    (rest r + verifiedCap r < 133 ∧ verifiedCap r ≤ r.upper ∧ r.y = Budget.bar 12 r.x)) =
    true := by decide +kernel

/-- The original 49 instances occur in the actual endpoint search with the
two-spare budget and zero low counters. This is an inclusion, not exhaustion. -/
def inSearch (r : Residual) : Bool :=
  Budget.active.any fun q =>
    q.m == 2 && q.a == r.a && q.b == r.b && q.c == 12 &&
    q.ae == 0 && q.af == 0 && q.be == 0 && q.bf == 0 && q.ce == 0 && q.cf == 0 &&
    (Budget.vectors q.c q.m).contains r.x && r.y == Budget.bar q.c r.x &&
    endpoint q r.x

theorem included : rows.all inSearch = true := by decide +kernel

theorem comparison :
    (rows.filter fun r => r.upper + 1 == r.needed).length = 32 ∧
    (rows.filter fun r => r.upper + rest r + 1 == 133).length = 33 ∧
    ((rows.filter fun r => r.needed != 133-rest r).map fun r =>
      (r.a,r.b,r.x,r.y,r.needed,133-rest r,r.upper)) =
       [(6,7,[8,8],[4,4],46,45,44)] := by decide +kernel

theorem impossible {r : Residual} (m : r ∈ rows) {q : Nat}
    (mixed : 133 ≤ q + rest r) (last : q ≤ verifiedCap r) : False := by
  have h := of_decide_eq_true (List.all_eq_true.mp all49.2 r m)
  omega

end H30.Review

#print axioms H30.Review.six
#print axioms H30.Review.all49
#print axioms H30.Review.included
#print axioms H30.Review.comparison
#print axioms H30.Review.impossible
