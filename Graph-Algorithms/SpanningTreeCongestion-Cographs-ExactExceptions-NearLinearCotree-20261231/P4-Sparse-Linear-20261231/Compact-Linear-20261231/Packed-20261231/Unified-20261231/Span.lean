import Dyadic
namespace Compact.Engine
open List Packed

def uniq : Bag → Bag
| [] => []
| a::s => if a ∈ s then uniq s else a::uniq s

@[simp] theorem unique_sites (x : Int) (s : Bag) : x ∈ uniq s ↔ x ∈ s := by
  induction s with
  | nil => simp [uniq]
  | cons a t ih =>
    rw [uniq];split
    · next h => rw [ih,mem_cons];exact ⟨Or.inr,fun u => u.elim (fun e => e ▸ h) id⟩
    · simp [ih]

theorem unique_once (s : Bag) : (uniq s).Nodup := by
  induction s with
  | nil => exact .nil
  | cons a s ih =>
    rw [uniq];split
    · exact ih
    · simp_all

def Spread (g n : Nat) (s : Bag) :=
  ∃ t : Bag, s ⊆ t ∧ g*t.length ≤ 6*n

theorem pigeon {s t : Bag} (h : s.Nodup) (a : s ⊆ t) : s.length ≤ t.length := by
  induction s generalizing t with
  | nil => simp
  | cons x s ih =>
    obtain ⟨nx,d⟩ := nodup_cons.mp h
    have m : x ∈ t := a (by simp)
    have u := ih (t:=t.erase x) d (by
      intro y hy
      rw [mem_erase_of_ne (by rintro rfl;contradiction : y ≠ x)]
      exact a (mem_cons_of_mem _ hy))
    rw [length_erase_of_mem m] at u
    have := length_pos_of_mem m
    rw [length_cons];omega

theorem degrees_ge (x : Input) (p : Int) (v : Int) (m : v ∈ degrees x p) : p ≤ v := by
  induction x generalizing p with
  | v => simp [degrees] at m;omega
  | split d a b ia ib =>
    rw [degrees,mem_append] at m
    rcases m with m|m
    · have := ia _ m;split at this <;> omega
    · have := ib _ m;split at this <;> omega
  | spider thick e b a ih =>
    cases b <;> cases thick <;>
      simp only [degrees,mem_append,mem_replicate,bodies,legs,if_true,
        Bool.false_eq_true,if_false,degree_count,length_nil,not_mem_nil] at m
    all_goals
      rcases m with ((⟨_,rfl⟩|⟨_,rfl⟩)|m)
      all_goals first | contradiction | omega | have := ih _ m;omega

theorem accurate_sub {g : Int} {f : Rate} (h : Accurate g f) (d : Bool) :
    Accurate g (sub f d) := fun t => h (d::t)

theorem bill_span {g : Int} {f : Rate} (h : Accurate g f)
    (x : Input) (p z : Int) (m : z ∈ bill f x p) :
    p-2*(g-1) ≤ g*z ∧ g*z ≤ p+vertices x+(g-1) := by
  induction x generalizing f p with
  | v =>
    simp [bill] at m
    subst z
    have := h [] p
    rw [vertices];omega
  | split d a b ia ib =>
    rw [bill,mem_append] at m
    rw [vertices]
    rcases m with m|m
    · have := ia (accurate_sub h _) _ m;split at this <;> omega
    · have := ib (accurate_sub h _) _ m;split at this <;> omega
  | spider =>
    rw [bill,mem_map] at m
    obtain ⟨v,r,rfl⟩ := m
    have := degrees_ge _ _ _ r
    have k := degrees_le _ _ _ r
    unfold cap at k
    have := h [] v;omega

theorem spread_quote {j : Nat} {f : Rate} (h : Accurate (scale j) f)
    (T : Int) (x : Input) (p : Int) (large : 2^j ≤ vertices x) :
    Spread (2^j) (vertices x) (labels (quoted f T x p)) := by
  let g := scale j
  have pg := positiveG j
  let l := (p-2*(g-1))/g
  let r := (p+vertices x+(g-1))/g
  let b := (r-l+1).toNat
  refine ⟨(range b).map (fun i : Nat => l+(i:Int)),?_,?_⟩
  · intro v u
    have z := bill_span h x p v ((quote_perm f T x p).mem_iff.mp u)
    have a : l ≤ v := (Int.ediv_le_iff_le_mul pg).mpr (by rw [Int.mul_comm v];omega)
    have c : v ≤ r := (Int.le_ediv_iff_mul_le pg).mpr (by rw [Int.mul_comm v];exact z.2)
    exact mem_map.mpr ⟨(v-l).toNat,mem_range.mpr (by unfold b;omega),by omega⟩
  · rw [length_map,length_range]
    change (2:Nat)^j*b ≤ _
    by_cases e : r-l+1 ≤ 0
    · rw [show b=0 by unfold b;omega];simp
    have d : (b:Int)=r-l+1 := by unfold b;omega
    have a : p-2*(g-1) < (l+1)*g := Int.lt_ediv_add_one_mul_self _ pg
    have c : r*g ≤ p+vertices x+(g-1) := Int.ediv_mul_le _ (by omega : g≠0)
    rw [Int.add_mul,Int.one_mul] at a
    have t : g ≤ (vertices x:Int) := Int.ofNat_le.mpr large
    apply Int.ofNat_le.mp
    rw [Int.natCast_mul,Int.natCast_mul,d]
    change g*(r-l+1) ≤ 6*(vertices x:Int)
    rw [Int.mul_comm,Int.add_mul,Int.sub_mul,Int.one_mul];omega

def Thin (j : Nat) : Tree → Prop
| .tip .. => True
| .fork _ a b =>
  (2^j ≤ size a → Spread (2^j) (size a) (labels a)) ∧ Thin j a ∧ Thin j b

theorem thin_quote {j : Nat} {f : Rate} (h : Accurate (scale j) f)
    (T : Int) (x : Input) (p : Int) : Thin j (quoted f T x p) := by
  induction x generalizing f p with
  | v | spider => trivial
  | split d a b ia ib =>
    have A := accurate_sub h false
    have B := accurate_sub h true
    cases d <;> simp only [quoted,branch,if_true,if_false,Bool.false_eq_true] <;> split <;>
      rw [Thin,quote_size] <;>
      first | exact ⟨spread_quote A _ _ _,ia A _,ib B _⟩ | exact ⟨spread_quote B _ _ _,ib B _,ia A _⟩
end Compact.Engine
#print axioms Compact.Engine.thin_quote
