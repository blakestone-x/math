import EndToEnd
namespace Compact.Engine
open List Packed Sizes
def capped (g : Nat) (p : Parcel) := min (g+1) p.1
def volumeR (g : Nat) (s : List StepR) := (s.map (fun t => min (g+1) t.n)).sum

theorem project_insert (g : Nat) (s : List Parcel) (x : Parcel) :
    (insertR g s x).map (capped g) = push g (s.map (capped g)) (capped g x) := by
  cases s with
  | nil => rfl
  | cons a s =>
    simp only [insertR,push,map_cons,capped]
    split <;> split <;> simp [capped] <;> omega

theorem project_fold (g : Nat) (s t : List Parcel) :
    (t.foldl (insertR g) s).map (capped g) =
      (t.map (capped g)).foldl (push g) (s.map (capped g)) := by
  induction t generalizing s with
  | nil => rfl
  | cons a t ih => rw [foldl_cons,ih,project_insert,map_cons,foldl_cons]

theorem preserve_insert (s : List Parcel) (x : Parcel) (g h : Nat) (le : g ≤ h) :
    ((insertR g s x).map (capped h)).sum = (s.map (capped h)).sum+capped h x ∧
    (insertR g s x).reverse.flatMap Prod.snd = s.reverse.flatMap Prod.snd ++ x.2 := by
  cases s with
  | nil => simp [insertR]
  | cons a s =>
    rw [insertR]
    split <;> simp [capped] <;> omega

theorem preserve_fold (s t : List Parcel) (g h : Nat) (le : g ≤ h) :
    ((t.foldl (insertR g) s).map (capped h)).sum =
      (s.map (capped h)).sum + (t.map (capped h)).sum ∧
    (t.foldl (insertR g) s).reverse.flatMap Prod.snd =
      s.reverse.flatMap Prod.snd ++ t.flatMap Prod.snd := by
  induction t generalizing s with
  | nil => simp
  | cons a t ih =>
    obtain ⟨u,v⟩ := ih (insertR g s a)
    obtain ⟨b,k⟩ := preserve_insert s a g h le
    rw [foldl_cons,u,v,b,k]
    simp [Nat.add_assoc]

theorem revSum (s : List Nat) : s.reverse.sum=s.sum := by
  induction s with
  | nil => rfl
  | cons a s ih => rw [reverse_cons,Sizes.sum_append,ih];simp [Nat.add_comm]

theorem preserved (s : List StepR) (j h : Nat) (le : 2^j ≤ h) :
    ((parcels s j).map (capped h)).sum = volumeR h s ∧ (parcels s j).flatMap Prod.snd = s := by
  induction j with
  | zero =>
    induction s with
    | nil => exact ⟨rfl,rfl⟩
    | cons a s ih =>
      simp only [parcels,volumeR,map_cons,sum_cons,flatMap_cons,singleton_append,capped] at *
      exact ⟨by rw [ih.1],by rw [ih.2]⟩
  | succ j ih =>
    obtain ⟨e,f⟩ := ih (by rw [Nat.pow_succ] at le;omega)
    obtain ⟨a,b⟩ := preserve_fold [] (parcels s j) _ _ le
    rw [parcels,map_reverse,revSum,a,b,e,f]
    simp

theorem parcel_price (s : List StepR) (j : Nat) (pos : ∀ a ∈ s, 0 < a.n) :
    (parcels s j).length * 2^j ≤ 2*volumeR (2^j) s + 2^j := by
  cases j with
  | zero =>
    induction s with
    | nil => simp [parcels]
    | cons x s ih =>
      have := ih (fun a h => pos a (mem_cons_of_mem _ h))
      have := pos x (by simp)
      simp only [parcels,length_map,length_cons,Nat.pow_zero,volumeR,map_cons,sum_cons] at *
      omega
  | succ j =>
    let g := 2^(j+1)
    have u := greedy g [] ((parcels s j).map (capped g)) (by trivial)
    have c := pairs g _ u.1
    rw [u.2,sum_nil,Nat.zero_add,←show [].map (capped g)=[] from rfl,
        ←project_fold,length_map] at c
    rw [parcels,length_reverse]
    rw [(preserved s j g (by unfold g;rw [Nat.pow_succ];omega)).1] at c
    exact c
end Compact.Engine
#print axioms Compact.Engine.preserved
namespace Compact.Engine
open List Packed
theorem order_pos (x : Input) : 0 < vertices x := by
  rw [←compile_size 0 x 0];apply positive

theorem spine_pos (x : Input) (p : Int) : ∀ a ∈ spine x p, 0 < a.n := by
  induction x generalizing p with
  | v | spider => simp [spine]
  | split d a b ia ib =>
    intro y m
    rw [spine] at m
    rcases mem_cons.mp m with rfl|m
    · have := order_pos a
      have := order_pos b
      dsimp only;omega
    · split at m
      · exact ib _ y m
      · exact ia _ y m

def headSlots (x : Input) (p : Int) (j : Nat) :=
  (parcels (spine x p) j).length+1

/-- All retained head lists strictly below the current heavy path. -/
def innerSlots (j : Nat) : Input → Int → Nat
| .split d a b,p =>
  let l := vertices a
  let r := vertices b
  let A := if d then p+r else p
  let B := if d then p+l else p
  if l < r then
    (if 2^j ≤ l then headSlots a A j+innerSlots j a A else 0)+innerSlots j b B
  else
    (if 2^j ≤ r then headSlots b B j+innerSlots j b B else 0)+innerSlots j a A
| _,_ => 0

def reserved (j : Nat) (x : Input) (p : Int) :=
  2*volumeR (2^j) (spine x p) + innerSlots j x p * 2^j

theorem merge_slot {l r g L R H a b : Nat}
    (pos : 0<g) (le : l ≤ r)
    (il : 2*L+a*g+6*min g l ≤ 8*l)
    (ir : 2*R+b*g+6*min g r ≤ 8*r)
    (hh : H*g ≤ 2*L+2*g) :
    2*(min (g+1) l + R) + ((if g ≤ l then H+a else 0)+b)*g + 6*min g (l+r) ≤ 8*(l+r) := by
  split <;> simp only [Nat.add_mul,Nat.zero_mul] <;> omega

theorem head_price (x : Input) (p : Int) (j : Nat) :
    headSlots x p j*2^j ≤ 2*volumeR (2^j) (spine x p)+2*2^j := by
  have := parcel_price _ j (spine_pos x p)
  rw [headSlots,Nat.succ_mul];omega

theorem active_price (j : Nat) (x : Input) (p : Int) :
    reserved j x p + 6*min (2^j) (vertices x) ≤ 8*vertices x := by
  induction x generalizing p with
  | v | spider => simp only [reserved,volumeR,spine,map_nil,sum_nil,innerSlots,Nat.zero_mul];omega
  | split d a b ia ib =>
    let A := if d then p+vertices b else p
    let B := if d then p+vertices a else p
    have u := ia A
    have v := ib B
    unfold reserved at u v ⊢
    rw [spine,innerSlots,vertices]
    by_cases h : vertices a < vertices b
    · simp only [h,if_true,Nat.min_eq_left (Nat.le_of_lt h),volumeR,map_cons,sum_cons]
      exact merge_slot (Nat.pow_pos (by decide)) (Nat.le_of_lt h) u v (head_price a A j)
    · have e : vertices b ≤ vertices a := by omega
      simp only [h,if_false,Nat.min_eq_right e,volumeR,map_cons,sum_cons]
      rw [Nat.add_comm (vertices a) (vertices b)]
      exact merge_slot (Nat.pow_pos (by decide)) e v u (head_price b B j)

def prep (x : Input) (j : Nat) := headSlots x 0 j + innerSlots j x 0

theorem prep_cost (x : Input) (j : Nat) (sz : 2^j ≤ vertices x) :
    prep x j * 2^j ≤ 8*vertices x := by
  have := head_price x 0 j
  have z := active_price j x 0
  rw [reserved,Nat.min_eq_left sz] at z
  rw [prep,Nat.add_mul]
  omega
end Compact.Engine
#print axioms Compact.Engine.prep_cost
