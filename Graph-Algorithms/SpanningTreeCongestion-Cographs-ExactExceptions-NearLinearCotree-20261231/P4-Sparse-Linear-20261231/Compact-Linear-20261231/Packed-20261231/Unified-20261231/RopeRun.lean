import RopeBudget
namespace Compact.Ropes
open Compact.Engine Compact.Inside List
abbrev Segment := Nat × List Path
abbrev Plan := List (Nat × List Segment)

def slice (b : Nat) (r : Row) : Plan :=
  r.map fun h => (h.1,h.2.map fun t => (t.1,(cut b t.2 []).1))

def expand (r : Plan) : List HeadR :=
  r.map fun h => (h.1,h.2.map fun t => (t.1,t.2.flatMap flat))

theorem recover (b : Nat) (r : Row) : expand (slice b r)=reveal r := by
  simp only [expand,slice,reveal,map_map,Function.comp_def,expose,unpack,(cut_ok b _ []).1,
    flatMap_nil,append_nil]
  rfl

def plans (x : Input) (b : Nat) := (produce x).1.map (slice b)

theorem sound (x : Input) (b : Nat) :
    (plans x b).map expand = tower x (firstLevel x) := by
  simp only [plans,map_map,Function.comp_def,recover,(producer x).1]

theorem plans_ok (x : Input) (b : Nat) (r : Plan) (m : r ∈ plans x b) :
    ∀ h ∈ r, ∀ s ∈ h.2, ∀ p ∈ s.2, mass p ≤ b ∨ ∃ t, p = .step t := by
  have v : (produce x).1=(levels (initial x) (firstLevel x)).1 := by
    simp only [produce,(seed_ok x).1,firstLevel,initial]
  have t (j : Nat) (e : 2^j ≤ vertices x) :
      ∀ a ∈ (levels (initial x) j).1, good a := by
    induction j with
    | zero => simp only [levels,forall_mem_cons,not_mem_nil,false_implies,implies_true,and_true]
              exact (start_ok x b).1
    | succ j i =>
      intro a l;rcases mem_cons.mp l with rfl|l
      · exact (row_bound x b (j+1) e).1
      · exact i (by rw [Nat.pow_succ] at e;omega) _ l
  rw [plans,v] at m
  obtain ⟨a,u,rfl⟩ := mem_map.mp m
  have ga := t _ (Nat.log2_self_le (Nat.ne_of_gt (order_pos x))) a u
  intro h mh s ms p mp
  obtain ⟨k,w,rfl⟩ := mem_map.mp mh
  obtain ⟨c,d,rfl⟩ := mem_map.mp ms
  exact (valid_cut b c.2 (ga k w c d).2 [] p mp).resolve_left (not_mem_nil)

def costR (x : Input) (b : Nat) := (produce x).2 + 5*sweep b (produce x).1

theorem price (x : Input) (l : 512≤bitsR x) :
    costR x (bitsR x/512) ≤ 164036*vertices x := by
  let b := bitsR x/512
  have y : bitsR x ≤ 1024*b := by unfold b;omega
  have e : 2^firstLevel x ≤ vertices x := Nat.log2_self_le (Nat.ne_of_gt (order_pos x))
  have a := tower_cost x _ e
  have r := Nat.le_of_mul_le_mul_left (Nat.le_trans (Nat.le_add_right _ _) a) (Nat.pow_pos (by decide))
  have k := across x b _ e
  have u := Nat.mul_le_mul_left (2*b) r
  have g := Nat.mul_le_mul_right (vertices x) (Nat.mul_le_mul_left 32 y)
  change 32*(firstLevel x+1)*vertices x ≤ _ at g
  rw [Nat.mul_left_comm,←Nat.mul_assoc] at u
  have z : sweep b (levels (initial x) (firstLevel x)).1 ≤ 32800*vertices x := by
    apply Nat.le_of_mul_le_mul_left _ (show 0<b by unfold b;omega)
    rw [Nat.mul_left_comm]
    simp only [Nat.mul_assoc] at k u g
    omega
  have v : (produce x).1=(levels (initial x) (firstLevel x)).1 := by
    simp only [produce,(seed_ok x).1,firstLevel,initial]
  have := (producer x).2
  rw [costR,v]
  change _+5*sweep b _ ≤ _
  omega

-- Expansion is explicit in this reference consumer. Its work is excluded from costR.
def replay {b : Nat} (x : Input) (bank : Store b) :=
  bookI x (firstLevel x) ((plans x b).map expand) 0 6 (blankState bank)

theorem replay_eq {b : Nat} (x : Input) (bank : Store b) :
    replay x bank = solveI x bank := by rw [replay,sound];rfl

theorem priced (x : Input) (p : ConnectedRoot x) (l : 512≤bitsR x) :
    let b := bitsR x/512
    let z := replay x (paged b)
    z.1 = Jump.legacy (rounded x) ∧ yes x (Jump.answerP z.1) ∧
    (∀ i, yes x i → Jump.answerP z.1 ≤ i) ∧
    costR x b + fee z.2 ≤ 205000*vertices x := by
  dsimp only;rw [replay_eq]
  obtain ⟨a,d,_,v⟩ := linear_directory x p l
  have w := price x l
  exact ⟨(exactI x p _).1,a,d,by omega⟩
end Compact.Ropes
#print axioms Compact.Ropes.plans_ok
#print axioms Compact.Ropes.priced
