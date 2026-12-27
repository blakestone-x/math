import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Analysis.Normed.Module.Basic

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
namespace SpindleArity
noncomputable section
open scoped BigOperators
open Finset

variable {I : Type*} [Fintype I] [DecidableEq I]

abbrev Point (I : Type*) := I→ℝ

def l1 (x : Point I) : ℝ := ∑ i,|x i|
def total (x : Point I) : ℝ := ∑ i,x i
def inBall (c x : Point I) : Prop := l1 (fun i=>c i-x i)≤1

def Hull (A : Finset (Point I)) (y : Point I) : Prop :=
  ∀ c : Point I, (∀ x∈A,inBall c x) → inBall c y

def Spindle (k : ℕ) (S : Set (Point I)) : Prop :=
  ∀ A : Finset (Point I), A.card≤k → (∀ x∈A,x∈S) → ∀ y,Hull A y → y∈S

def spike (i : I) (w : ℝ) : Point I := fun j=>if j=i then w else 0

theorem total_spike (i : I) (w : ℝ) : total (spike i w)=w := by
  simp [total,spike]

theorem total_sub (x y : Point I) :
    total (fun i=>x i-y i)=total x-total y := Finset.sum_sub_distrib _ _

theorem total_add (x y : Point I) :
    total (fun i=>x i+y i)=total x+total y := Finset.sum_add_distrib

theorem total_le_l1 (x : Point I) : total x≤l1 x :=
  Finset.sum_le_sum (fun i _=>le_abs_self (x i))

theorem neg_total_le_l1 (x : Point I) : -total x≤l1 x := by
  rw [total,←Finset.sum_neg_distrib]
  exact Finset.sum_le_sum (fun i _=>neg_le_abs (x i))

theorem l1_eq_total (x : Point I) (h : ∀ i,0≤x i) : l1 x=total x := by
  unfold l1 total
  exact Finset.sum_congr rfl (fun i _=>abs_of_nonneg (h i))

theorem l1_eq_neg_total (x : Point I) (h : ∀ i,x i≤0) : l1 x= -total x := by
  unfold l1 total
  rw [←Finset.sum_neg_distrib]
  exact Finset.sum_congr rfl (fun i _=>abs_of_nonpos (h i))

theorem equality_nonnegative (x : Point I) (h : l1 x≤total x) : ∀ i,0≤x i := by
  intro i
  have hs : ∑ j, (|x j|-x j) ≤ 0 := by rw [Finset.sum_sub_distrib]; exact sub_nonpos.mpr h
  have hi : |x i|-x i≤∑ j,(|x j|-x j) :=
    Finset.single_le_sum (fun j _=>sub_nonneg.mpr (le_abs_self (x j))) (Finset.mem_univ i)
  have he := neg_le_abs (x i)
  linarith

theorem equality_nonpositive (x : Point I) (h : l1 x≤ -total x) : ∀ i,x i≤0 := by
  intro i
  have hs : ∑ j,(|x j|+x j)≤0 := by
    unfold l1 total at h
    rw [Finset.sum_add_distrib]
    linarith
  have hi : |x i|+x i≤∑ j,(|x j|+x j) :=
    Finset.single_le_sum (f:=fun j=>|x j|+x j) (fun j _=>by have hh := neg_le_abs (x j); dsimp; linarith) (Finset.mem_univ i)
  have he := le_abs_self (x i)
  linarith

theorem ball_lower (c y : Point I) (h : inBall c y) :
    total c-1≤total y := by
  have he := total_le_l1 (fun i=>c i-y i)
  rw [total_sub] at he
  unfold inBall at h
  linarith

theorem ball_upper (c y : Point I) (h : inBall c y) :
    total y≤total c+1 := by
  have he := neg_total_le_l1 (fun i=>c i-y i)
  rw [total_sub] at he
  unfold inBall at h
  linarith

theorem lower_plane (c y : Point I) (h : inBall c y) (he : total c-total y=1) :
    ∀ i,y i≤c i := by
  intro i
  have hh : l1 (fun j=>c j-y j)≤total (fun j=>c j-y j) := by
    rw [total_sub,he]
    exact h
  exact sub_nonneg.mp (equality_nonnegative _ hh i)

theorem upper_plane (c y : Point I) (h : inBall c y) (he : total y-total c=1) :
    ∀ i,c i≤y i := by
  intro i
  have hh : l1 (fun j=>c j-y j)≤ -total (fun j=>c j-y j) := by
    rw [total_sub,show -(total c-total y)=1 by linarith]
    exact h
  exact sub_nonpos.mp (equality_nonpositive _ hh i)

theorem ball_of_above (c y : Point I) (hc : ∀ i,y i≤c i) (he : total c-total y=1) :
    inBall c y := by
  unfold inBall
  rw [l1_eq_total _ (fun i=>sub_nonneg.mpr (hc i)),total_sub,he]

theorem ball_of_below (c y : Point I) (hc : ∀ i,c i≤y i) (he : total y-total c=1) :
    inBall c y := by
  unfold inBall
  rw [l1_eq_neg_total _ (fun i=>sub_nonpos.mpr (hc i)),total_sub,show -(total c-total y)=1 by linarith]

def sgn (b : Bool) : ℝ := if b then 1 else -1

def signed (σ : I→Bool) (x : Point I) : ℝ := ∑ i,sgn (σ i)*x i

theorem signed_sub (σ : I→Bool) (x y : Point I) :
    signed σ (fun i=>x i-y i)=signed σ x-signed σ y := by
  unfold signed
  simp only [mul_sub,Finset.sum_sub_distrib]

theorem signed_le_l1 (σ : I→Bool) (x : Point I) : signed σ x≤l1 x := by
  apply Finset.sum_le_sum
  intro i hi
  cases h : σ i <;> simp [h,sgn,le_abs_self,neg_le_abs]

theorem signed_neg_le_l1 (σ : I→Bool) (x : Point I) : -signed σ x≤l1 x := by
  unfold signed l1
  rw [←Finset.sum_neg_distrib]
  apply Finset.sum_le_sum
  intro i hi
  cases h : σ i <;> simp [h,sgn,le_abs_self,neg_le_abs]

theorem signed_max (x : Point I) :
    signed (fun i=>decide (0≤x i)) x=l1 x := by
  unfold signed l1
  apply Finset.sum_congr rfl
  intro i hi
  by_cases h : 0≤x i
  · simp [sgn,h,abs_of_nonneg h]
  · simp [sgn,h,abs_of_nonpos (le_of_not_ge h)]

theorem ball_iff_signed (c x : Point I) :
    inBall c x ↔ ∀ σ : I→Bool,signed σ x≤1+signed σ c := by
  constructor
  · intro h σ
    have hs := signed_neg_le_l1 σ (fun i=>c i-x i)
    rw [signed_sub] at hs
    unfold inBall at h
    linarith
  · intro h
    let σ : I→Bool := fun i=>decide (0≤x i-c i)
    have he : signed σ (fun i=>x i-c i)=l1 (fun i=>x i-c i) := signed_max _
    rw [signed_sub] at he
    have ha : l1 (fun i=>x i-c i)=l1 (fun i=>c i-x i) := by
      unfold l1
      exact Finset.sum_congr rfl (fun i _=>abs_sub_comm _ _)
    unfold inBall
    have hh := h σ
    linarith

theorem signed_spike (σ : I→Bool) (i : I) (t : ℝ) :
    signed σ (spike i t)=sgn (σ i)*t := by
  unfold signed spike
  simp only [mul_ite,mul_zero]
  simp

variable (n m : ℕ)


abbrev D := Fin n ⊕ Fin m
abbrev E := Point (D n m)

def Simplex (t : ℝ) : Set (E n m) :=
  {x | (∀ i,0≤x i) ∧ (∀ j : Fin m,x (.inr j)=0) ∧ total x=t}

def aggregate (A : Finset (E n m)) : E n m := fun i=>∑ x∈A,x i

theorem aggregate_nonneg (t : ℝ) (A : Finset (E n m))
    (hA : ∀ x∈A,x∈Simplex n m t) :
    ∀ i,0≤aggregate n m A i := by
  intro i
  exact Finset.sum_nonneg (fun x hx=>(hA x hx).1 i)

theorem aggregate_dominates (t : ℝ) (A : Finset (E n m))
    (hA : ∀ x∈A,x∈Simplex n m t) (x : E n m) (hx : x∈A) :
    ∀ i,x i≤aggregate n m A i :=
  fun i=>Finset.single_le_sum (fun z hz=>(hA z hz).1 i) hx

theorem aggregate_total (t : ℝ) (A : Finset (E n m)) (hA : ∀ x∈A,x∈Simplex n m t) :
    total (aggregate n m A)=(A.card:ℝ)*t := by
  unfold total aggregate
  rw [Finset.sum_comm]
  calc
    _ = ∑ x∈A,t := Finset.sum_congr rfl (fun x hx=>(hA x hx).2.2)
    _ = _ := by simp

theorem aggregate_extra (t : ℝ) (A : Finset (E n m)) (hA : ∀ x∈A,x∈Simplex n m t)
    (j : Fin m) : aggregate n m A (.inr j)=0 := by
  unfold aggregate
  exact Finset.sum_eq_zero (fun x hx=>(hA x hx).2.1 j)

def center (t : ℝ) (A : Finset (E n m)) (a : Fin n) : E n m :=
  fun i=>aggregate n m A i+spike (.inl a) (t+1-(A.card:ℝ)*t) i

theorem center_total (t : ℝ) (A : Finset (E n m)) (hA : ∀ x∈A,x∈Simplex n m t) (a : Fin n) :
    total (center n m t A a)=t+1 := by
  unfold center
  rw [total_add,aggregate_total n m t A hA,total_spike]
  ring

theorem center_extra (t : ℝ) (A : Finset (E n m)) (hA : ∀ x∈A,x∈Simplex n m t)
    (a : Fin n) (j : Fin m) : center n m t A a (.inr j)=0 := by
  simp [center,aggregate_extra n m t A hA,spike]

theorem center_covers (t : ℝ) (A : Finset (E n m)) (hA : ∀ x∈A,x∈Simplex n m t)
    (hc : (A.card:ℝ)*t≤t+1) (a : Fin n) :
    ∀ x∈A,inBall (center n m t A a) x := by
  intro x hx
  apply ball_of_above
  · intro i
    have hd := aggregate_dominates n m t A hA x hx i
    have hs : 0≤spike (Sum.inl a : D n m) (t+1-(A.card:ℝ)*t) i := by
      unfold spike
      split <;> linarith
    unfold center
    linarith
  · rw [center_total n m t A hA a,(hA x hx).2.2]
    ring

theorem negative_center_covers (t : ℝ) (ht : t≤1) (i : D n m)
    (x : E n m) (hx : x∈Simplex n m t) :
    inBall (spike i (t-1)) x := by
  apply ball_of_below
  · intro j
    have hn := hx.1 j
    unfold spike
    split <;> linarith
  · rw [total_spike,hx.2.2]
    ring

theorem simplex_spindle (t : ℝ) (k : ℕ) (hn : 2≤n)
    (ht0 : 0≤t) (ht : t≤1) (hk : (k:ℝ)*t≤t+1) :
    Spindle k (Simplex n m t) := by
  intro A hAk hA y hy
  let a : Fin n := ⟨0,by omega⟩
  have hc : (A.card:ℝ)*t≤t+1 := (mul_le_mul_of_nonneg_right (by exact_mod_cast hAk) ht0).trans hk
  have hmain := hy (center n m t A a) (center_covers n m t A hA hc a)
  have hlow := ball_lower _ _ hmain
  rw [center_total n m t A hA a] at hlow
  have hneg : ∀ i : D n m,inBall (spike i (t-1)) y :=
    fun i=>hy _ (fun x hx=>negative_center_covers n m t ht i x (hA x hx))
  have hhigh := ball_upper _ _ (hneg (.inl a))
  rw [total_spike] at hhigh
  have hsum : total y=t := by linarith
  have hnonneg : ∀ j : D n m,0≤y j := by
    intro j
    let b : Fin n := ⟨1,by omega⟩
    have hab : (Sum.inl a : D n m)≠Sum.inl b := by simp [a,b]
    obtain ⟨i,hi⟩ : ∃ i : D n m,i≠j := by
      by_cases h : (Sum.inl a : D n m)=j
      · exact ⟨.inl b,by rw [←h]; exact Ne.symm hab⟩
      · exact ⟨.inl a,h⟩
    have hh := upper_plane _ _ (hneg i) (by rw [hsum,total_spike]; ring) j
    simpa [spike,Ne.symm hi] using hh
  refine ⟨hnonneg,?_,hsum⟩
  intro j
  have hh := lower_plane _ _ hmain (by rw [center_total n m t A hA a,hsum]; ring) (.inr j)
  rw [center_extra n m t A hA a j] at hh
  exact le_antisymm hh (hnonneg _)

def vertices (t : ℝ) : Finset (E n m) :=
  Finset.univ.image (fun j : Fin n=>spike (.inl j) t)

theorem vertices_mem (t : ℝ) (j : Fin n) :
    spike (.inl j : D n m) t∈vertices n m t := by
  exact Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩

theorem vertices_card (t : ℝ) : (vertices n m t).card≤n :=
  (Finset.card_image_le).trans (by simp)

theorem vertex_in_simplex (t : ℝ) (ht : 0≤t) (j : Fin n) :
    spike (.inl j : D n m) t∈Simplex n m t := by
  refine ⟨?_,?_,total_spike _ _⟩
  · intro i
    unfold spike
    split <;> linarith
  · intro i
    simp [spike]

theorem vertices_in_simplex (t : ℝ) (ht : 0≤t) :
    ∀ x∈vertices n m t,x∈Simplex n m t := by
  intro x hx
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hx
  exact vertex_in_simplex n m t ht j

def activeTotal (c : E n m) : ℝ := ∑ j : Fin n,c (.inl j)

def extraAbs (c : E n m) : ℝ := ∑ j : Fin m,|c (.inr j)|

def combined (c : E n m) : ℝ := activeTotal n m c+extraAbs n m c

theorem active_le_combined (c : E n m) : activeTotal n m c≤combined n m c := by
  have h : 0≤extraAbs n m c := Finset.sum_nonneg (fun i _=>abs_nonneg _)
  unfold combined
  linarith

def testSign (c : E n m) (j : Fin n) : D n m→Bool
  | .inl i => decide (i≠j)
  | .inr i => decide (0≤c (.inr i))

theorem testSign_active (c : E n m) (j : Fin n) :
    (∑ i : Fin n,sgn (testSign n m c j (.inl i))*c (.inl i)) =
      activeTotal n m c-2*c (.inl j) := by
  have he : ∀ i : Fin n,sgn (testSign n m c j (.inl i))*c (.inl i) =
      c (.inl i) - (if i=j then 2*c (.inl i) else 0) := by
    intro i
    by_cases hi : i=j <;> simp [testSign,sgn,hi] <;> ring
  simp [he,activeTotal,Finset.sum_sub_distrib]

theorem testSign_extra (c : E n m) (j : Fin n) :
    (∑ i : Fin m,sgn (testSign n m c j (.inr i))*c (.inr i))=extraAbs n m c := by
  unfold extraAbs
  apply Finset.sum_congr rfl
  intro i hi
  by_cases h : 0≤c (.inr i)
  · simp [testSign,sgn,h,abs_of_nonneg h]
  · simp [testSign,sgn,h,abs_of_nonpos (le_of_not_ge h)]

theorem testSign_total (c : E n m) (j : Fin n) :
    signed (testSign n m c j) c=combined n m c-2*c (.inl j) := by
  unfold signed
  rw [Fintype.sum_sum_type,testSign_active,testSign_extra]
  unfold combined
  ring

theorem center_vertex_bound (t : ℝ) (c : E n m)
    (hc : ∀ x∈vertices n m t,inBall c x) (j : Fin n) :
    combined n m c + t - 2*c (.inl j)≤1 := by
  have hs := signed_le_l1 (testSign n m c j) (fun i=>c i-spike (.inl j) t i)
  rw [signed_sub,testSign_total,signed_spike] at hs
  have hsp : sgn (testSign n m c j (.inl j))*t= -t := by simp [testSign,sgn]
  rw [hsp] at hs
  have h := hc _ (vertices_mem n m t j)
  unfold inBall at h
  linarith

theorem all_centers_bound (t : ℝ) (c : E n m)
    (hc : ∀ x∈vertices n m t,inBall c x) :
    ((n:ℝ)-2)*combined n m c≤(n:ℝ)*(1-t) := by
  have hs : (∑ j : Fin n,(combined n m c + t - 2*c (.inl j)))≤∑ _j : Fin n,(1:ℝ) :=
    Finset.sum_le_sum (fun j _=>center_vertex_bound n m t c hc j)
  rw [Finset.sum_sub_distrib,←Finset.mul_sum] at hs
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at hs
  change (n:ℝ)*(combined n m c+t) - 2*activeTotal n m c≤(n:ℝ)*1 at hs
  have he := active_le_combined n m c
  linarith

theorem center_bound_sharp (t : ℝ) (hn : 3≤n) (ht : 0<t)
    (hrel : ((n:ℝ)-2)*t=1) (c : E n m) (hc : ∀ x∈vertices n m t,inBall c x) :
    combined n m c≤1+t-2*t*t := by
  have hpos : 0<(n:ℝ)-2 := by
    have h' : (3:ℝ)≤n := by exact_mod_cast hn
    linarith
  have h := all_centers_bound n m t c hc
  have he : ((n:ℝ)-2)*(1+t-2*t*t)=(n:ℝ)*(1-t) := by
    nlinarith [congrArg (fun x : ℝ=>x*t) hrel]
  rw [←he] at h
  by_contra hn'
  have hlt := mul_lt_mul_of_pos_left (lt_of_not_ge hn') hpos
  linarith

def witness (t : ℝ) : E n m
  | .inl _ => (t-t*t)/(n:ℝ)
  | .inr _ => 0

theorem witness_total (t : ℝ) (hn : 0<n) : total (witness n m t)=t-t*t := by
  have hn' : (n:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hn)
  unfold total
  rw [Fintype.sum_sum_type]
  simp [witness]
  field_simp

theorem witness_nonnegative (t : ℝ) (ht0 : 0<t) (ht1 : t≤1) :
    ∀ i,0≤witness n m t i := by
  intro i
  cases i with
  | inl i => exact div_nonneg (by nlinarith [mul_nonneg ht0.le (sub_nonneg.mpr ht1)]) (Nat.cast_nonneg _)
  | inr i => simp [witness]

theorem signed_lower_allminus (c : E n m) (σ : D n m→Bool)
    (hσ : ∀ j : Fin n,σ (.inl j)=false) :
    -combined n m c≤signed σ c := by
  have ha : (∑ j : Fin n,sgn (σ (.inl j))*c (.inl j))= -activeTotal n m c := by
    simp [hσ,sgn,activeTotal]
  have he : -extraAbs n m c≤∑ j : Fin m,sgn (σ (.inr j))*c (.inr j) := by
    unfold extraAbs
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_le_sum
    intro j hj
    cases h : σ (.inr j) <;> simp [h,sgn,neg_le_abs,le_abs_self] <;>
      linarith [neg_le_abs (c (.inr j)),le_abs_self (c (.inr j))]
  unfold signed combined
  rw [Fintype.sum_sum_type,ha]
  linarith

theorem signed_witness_allminus (t : ℝ) (hn : 0<n) (σ : D n m→Bool)
    (hσ : ∀ j : Fin n,σ (.inl j)=false) :
    signed σ (witness n m t)= -(t-t*t) := by
  have he : signed σ (witness n m t)= -total (witness n m t) := by
    unfold signed total
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    cases i with
    | inl i => simp [hσ,sgn]
    | inr i => simp [witness]
  rw [he,witness_total n m t hn]

theorem witness_in_hull (t : ℝ) (hn : 3≤n) (ht0 : 0<t) (ht1 : t≤1)
    (hrel : ((n:ℝ)-2)*t=1) : Hull (vertices n m t) (witness n m t) := by
  intro c hc
  apply (ball_iff_signed _ _).2
  intro σ
  by_cases h : ∃ j : Fin n,σ (.inl j)=true
  · obtain ⟨j,hj⟩ := h
    have hvertex := (ball_iff_signed c _).1 (hc _ (vertices_mem n m t j)) σ
    rw [signed_spike,hj] at hvertex
    simp [sgn] at hvertex
    have hh := signed_le_l1 σ (witness n m t)
    rw [l1_eq_total _ (witness_nonnegative n m t ht0 ht1),witness_total n m t (by omega)] at hh
    nlinarith
  · have hσ : ∀ j : Fin n,σ (.inl j)=false := by
      intro j
      by_contra hj
      exact h ⟨j,by simpa using hj⟩
    rw [signed_witness_allminus n m t (by omega) σ hσ]
    have hl := signed_lower_allminus n m c σ hσ
    have hc' := center_bound_sharp n m t hn ht0 hrel c hc
    nlinarith

theorem witness_outside (t : ℝ) (hn : 0<n) (ht : 0<t) :
    witness n m t∉Simplex n m t := by
  intro h
  have he := h.2.2
  rw [witness_total n m t hn] at he
  nlinarith

theorem hierarchy (n m : ℕ) (hn : 3≤n) :
    let t : ℝ := 1/((n:ℝ)-2)
    Spindle (n-1) (Simplex n m t) ∧ ¬Spindle n (Simplex n m t) := by
  dsimp only
  let t : ℝ := 1/((n:ℝ)-2)
  have hpos : 0<(n:ℝ)-2 := by
    have h' : (3:ℝ)≤n := by exact_mod_cast hn
    linarith
  have ht0 : 0<t := one_div_pos.mpr hpos
  have ht1 : t≤1 := (div_le_iff₀ hpos).2 (by linarith [(show (3:ℝ)≤n by exact_mod_cast hn)])
  have hrel : ((n:ℝ)-2)*t=1 := by dsimp [t]; field_simp
  have hsmall : ((n-1:ℕ):ℝ)*t≤t+1 := by
    rw [Nat.cast_sub (by omega : 1≤n)]
    push_cast
    linarith [show ((n:ℝ)-1)*t=((n:ℝ)-2)*t+t by ring]
  refine ⟨simplex_spindle n m t (n-1) (by omega) ht0.le ht1 hsmall,?_⟩
  intro h
  exact witness_outside n m t (by omega) ht0
    (h _ (vertices_card n m t) (vertices_in_simplex n m t ht0.le) _
      (witness_in_hull n m t hn ht0 ht1 hrel))

theorem simplex_convex (n m : ℕ) (t : ℝ) : Convex ℝ (Simplex n m t) := by
  intro x hx y hy a b ha hb hab
  refine ⟨?_,?_,?_⟩
  · intro i
    exact add_nonneg (mul_nonneg ha (hx.1 i)) (mul_nonneg hb (hy.1 i))
  · intro j
    change a*x (.inr j)+b*y (.inr j)=0
    simp [hx.2.1 j,hy.2.1 j]
  · change total (fun i=>a*x i+b*y i)=t
    rw [total_add]
    unfold total
    rw [←Finset.mul_sum,←Finset.mul_sum]
    change a*total x+b*total y=t
    rw [hx.2.2,hy.2.2,←add_mul,hab,one_mul]

theorem simplex_closed (n m : ℕ) (t : ℝ) : IsClosed (Simplex n m t) := by
  have he : Simplex n m t =
      (⋂ i : D n m,{x : E n m | 0≤x i}) ∩
      (⋂ j : Fin m,{x : E n m | x (.inr j)=0}) ∩
      {x : E n m | total x=t} := by ext x; simp [Simplex,and_assoc]
  rw [he]
  apply IsClosed.inter
  · apply IsClosed.inter
    · exact isClosed_iInter (fun i=>isClosed_le continuous_const (continuous_apply i))
    · exact isClosed_iInter (fun i=>isClosed_eq (continuous_apply (Sum.inr i : D n m)) continuous_const)
  · apply isClosed_eq _ continuous_const
    unfold total
    exact continuous_finset_sum _ (fun i _=>continuous_apply i)

theorem simplex_in_box (n m : ℕ) (t : ℝ) :
    Simplex n m t ⊆ Set.pi Set.univ (fun _ : D n m=>Set.Icc (0:ℝ) t) := by
  intro x hx i hi
  refine ⟨hx.1 i,?_⟩
  have h : x i≤total x := Finset.single_le_sum (fun j _=>hx.1 j) (Finset.mem_univ i)
  simpa [hx.2.2] using h

theorem simplex_compact (n m : ℕ) (t : ℝ) : IsCompact (Simplex n m t) :=
  (isCompact_univ_pi (fun _ : D n m=>isCompact_Icc)).of_isClosed_subset
    (simplex_closed n m t) (simplex_in_box n m t)

theorem all_arity_compact (k m : ℕ) (hk : 2≤k) :
    ∃ S : Set (E (k+1) m), IsCompact S ∧ Convex ℝ S ∧ Spindle k S ∧ ¬Spindle (k+1) S := by
  let t : ℝ := 1/(((k+1:ℕ):ℝ)-2)
  have h := hierarchy (k+1) m (by omega)
  simp only [Nat.add_sub_cancel] at h
  exact ⟨Simplex (k+1) m t,simplex_compact _ _ _,simplex_convex _ _ _,h⟩

section Polyhedral

variable {X J : Type*} [AddCommGroup X] [Module ℝ X] [Fintype J] [DecidableEq J]

-- The family f encodes the actual finite facet inequalities of the translated ball.
def PolyBall (f : J→X→ₗ[ℝ]ℝ) (c x : X) : Prop :=
  ∀ j,f j (c-x)≤1

def PolyHull (f : J→X→ₗ[ℝ]ℝ) (A : Finset X) (y : X) : Prop :=
  ∀ c, (∀ x∈A,PolyBall f c x) → PolyBall f c y

def PolySpindle (f : J→X→ₗ[ℝ]ℝ) (k : ℕ) (S : Set X) : Prop :=
  ∀ A : Finset X,A.card≤k → (∀ x∈A,x∈S) → ∀ y,PolyHull f A y → y∈S

def PolyFiniteSpindle (f : J→X→ₗ[ℝ]ℝ) (S : Set X) : Prop :=
  ∀ A : Finset X,(∀ x∈A,x∈S) → ∀ y,PolyHull f A y → y∈S

theorem polyhedral_center_reduction (f : J→X→ₗ[ℝ]ℝ) (A : Finset X) :
    ∃ B : Finset X,B⊆A ∧ B.card≤Fintype.card J ∧
      ∀ c,(∀ x∈B,PolyBall f c x) ↔ (∀ x∈A,PolyBall f c x) := by
  classical
  by_cases hA : A.Nonempty
  · have h : ∀ j : J,∃ x∈A,∀ y∈A,f j x≤f j y :=
      fun j=>Finset.exists_min_image A (f j) hA
    choose a ha hmin using h
    let B := Finset.univ.image a
    have hsub : B⊆A := by
      intro x hx
      obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hx
      exact ha j
    refine ⟨B,hsub,Finset.card_image_le.trans (by simp),?_⟩
    intro c
    refine ⟨?_,fun h x hx=>h x (hsub hx)⟩
    intro h x hx j
    have hj := h (a j) (Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩) j
    rw [map_sub] at hj ⊢
    have hh := hmin j x hx
    linarith
  · have he : A=∅ := Finset.not_nonempty_iff_eq_empty.mp hA
    subst A
    exact ⟨∅,Finset.empty_subset _,by simp,fun c=>Iff.rfl⟩

theorem polyhedral_hull_reduction (f : J→X→ₗ[ℝ]ℝ) (A : Finset X) :
    ∃ B : Finset X,B⊆A ∧ B.card≤Fintype.card J ∧
      ∀ y,PolyHull f B y ↔ PolyHull f A y := by
  obtain ⟨B,hsub,hcard,he⟩ := polyhedral_center_reduction f A
  exact ⟨B,hsub,hcard,fun y=>⟨fun h c hc=>h c ((he c).2 hc),
    fun h c hc=>h c ((he c).1 hc)⟩⟩

theorem polyhedral_finite_character (f : J→X→ₗ[ℝ]ℝ) (S : Set X) :
    PolySpindle f (Fintype.card J) S ↔ PolyFiniteSpindle f S := by
  constructor
  · intro h A hA y hy
    obtain ⟨B,hsub,hcard,he⟩ := polyhedral_hull_reduction f A
    exact h B hcard (fun x hx=>hA x (hsub hx)) y ((he y).2 hy)
  · intro h A _ hA y hy
    exact h A hA y hy

def PolyHullSet (f : J→X→ₗ[ℝ]ℝ) (S : Set X) (y : X) : Prop :=
  ∀ c, (∀ x∈S,PolyBall f c x) → PolyBall f c y

theorem compact_center_reduction [TopologicalSpace X] (f : J→X→ₗ[ℝ]ℝ)
    (hf : ∀ j,Continuous (f j)) (S : Set X) (hS : IsCompact S) (hne : S.Nonempty) :
    ∃ B : Finset X, (∀ x∈B,x∈S) ∧ B.card≤Fintype.card J ∧
      ∀ c,(∀ x∈B,PolyBall f c x) ↔ (∀ x∈S,PolyBall f c x) := by
  classical
  have h : ∀ j : J,∃ x∈S,∀ y∈S,f j x≤f j y :=
    fun j=>hS.exists_isMinOn hne (hf j).continuousOn
  choose a ha hmin using h
  let B := Finset.univ.image a
  have hsub : ∀ x∈B,x∈S := by
    intro x hx
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hx
    exact ha j
  refine ⟨B,hsub,Finset.card_image_le.trans (by simp),?_⟩
  intro c
  refine ⟨?_,fun h x hx=>h x (hsub x hx)⟩
  intro h x hx j
  have hj := h (a j) (Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩) j
  rw [map_sub] at hj ⊢
  have hh := hmin j x hx
  linarith

theorem compact_polyhedral_ball_convex [TopologicalSpace X] (f : J→X→ₗ[ℝ]ℝ)
    (hf : ∀ j,Continuous (f j)) (S : Set X) (hS : IsCompact S) (hne : S.Nonempty)
    (hk : PolySpindle f (Fintype.card J) S) :
    ∀ y,PolyHullSet f S y ↔ y∈S := by
  obtain ⟨B,hsub,hcard,he⟩ := compact_center_reduction f hf S hS hne
  intro y
  refine ⟨?_,fun hy c hc=>hc y hy⟩
  intro hy
  exact hk B hcard hsub y (fun c hc=>hy c ((he c).1 hc))

end Polyhedral
section NormBall
variable {X J : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [ProperSpace X]
    [Fintype J] [DecidableEq J]

theorem proper_polyhedral_ball_convex (f : J→X→ₗ[ℝ]ℝ)
    (hf : ∀ j,Continuous (f j))
    (hball : ∀ c x,PolyBall f c x ↔ ‖c-x‖≤1)
    (S : Set X) (hS : IsClosed S) (hne : S.Nonempty)
    (hk : PolySpindle f (Fintype.card J) S) :
    ∀ y,PolyHullSet f S y ↔ y∈S := by
  classical
  by_cases hfull : S=Set.univ
  · simp [hfull,PolyHullSet]
    exact fun y c hc=>hc y
  obtain ⟨z,hz⟩ := hne
  have hfin := (polyhedral_finite_character f S).1 hk
  have hbounded : S⊆Metric.closedBall z 2 := by
    intro x hx
    have he : ∃ c : X, PolyBall f c x ∧ PolyBall f c z := by
      by_contra hno
      apply hfull
      apply Set.eq_univ_of_forall
      intro y
      exact hfin {x,z} (by intro a ha; simp at ha; rcases ha with rfl|rfl <;> assumption) y
        (by intro c hc
            exact (hno ⟨c,hc x (by simp),hc z (by simp)⟩).elim)
    obtain ⟨c,hxc,hzc⟩ := he
    have hxc' := (hball c x).1 hxc
    have hzc' := (hball c z).1 hzc
    rw [Metric.mem_closedBall,dist_eq_norm]
    have htri := norm_add_le (x-c) (c-z)
    rw [show x-c+(c-z)=x-z by abel,norm_sub_rev x c] at htri
    linarith
  have hcompact : IsCompact S := (isCompact_closedBall z 2).of_isClosed_subset hS hbounded
  exact compact_polyhedral_ball_convex f hf S hcompact ⟨z,hz⟩ hk

end NormBall

end
end SpindleArity



#print axioms SpindleArity.Point
#print axioms SpindleArity.l1
#print axioms SpindleArity.total
#print axioms SpindleArity.inBall
#print axioms SpindleArity.Hull
#print axioms SpindleArity.Spindle
#print axioms SpindleArity.spike
#print axioms SpindleArity.total_spike
#print axioms SpindleArity.total_sub
#print axioms SpindleArity.total_add
#print axioms SpindleArity.total_le_l1
#print axioms SpindleArity.neg_total_le_l1
#print axioms SpindleArity.l1_eq_total
#print axioms SpindleArity.l1_eq_neg_total
#print axioms SpindleArity.equality_nonnegative
#print axioms SpindleArity.equality_nonpositive
#print axioms SpindleArity.ball_lower
#print axioms SpindleArity.ball_upper
#print axioms SpindleArity.lower_plane
#print axioms SpindleArity.upper_plane
#print axioms SpindleArity.ball_of_above
#print axioms SpindleArity.ball_of_below
#print axioms SpindleArity.sgn
#print axioms SpindleArity.signed
#print axioms SpindleArity.signed_sub
#print axioms SpindleArity.signed_le_l1
#print axioms SpindleArity.signed_neg_le_l1
#print axioms SpindleArity.signed_max
#print axioms SpindleArity.ball_iff_signed
#print axioms SpindleArity.signed_spike
#print axioms SpindleArity.D
#print axioms SpindleArity.E
#print axioms SpindleArity.Simplex
#print axioms SpindleArity.aggregate
#print axioms SpindleArity.aggregate_nonneg
#print axioms SpindleArity.aggregate_dominates
#print axioms SpindleArity.aggregate_total
#print axioms SpindleArity.aggregate_extra
#print axioms SpindleArity.center
#print axioms SpindleArity.center_total
#print axioms SpindleArity.center_extra
#print axioms SpindleArity.center_covers
#print axioms SpindleArity.negative_center_covers
#print axioms SpindleArity.simplex_spindle
#print axioms SpindleArity.vertices
#print axioms SpindleArity.vertices_mem
#print axioms SpindleArity.vertices_card
#print axioms SpindleArity.vertex_in_simplex
#print axioms SpindleArity.vertices_in_simplex
#print axioms SpindleArity.activeTotal
#print axioms SpindleArity.extraAbs
#print axioms SpindleArity.combined
#print axioms SpindleArity.active_le_combined
#print axioms SpindleArity.testSign
#print axioms SpindleArity.testSign_active
#print axioms SpindleArity.testSign_extra
#print axioms SpindleArity.testSign_total
#print axioms SpindleArity.center_vertex_bound
#print axioms SpindleArity.all_centers_bound
#print axioms SpindleArity.center_bound_sharp
#print axioms SpindleArity.witness
#print axioms SpindleArity.witness_total
#print axioms SpindleArity.witness_nonnegative
#print axioms SpindleArity.signed_lower_allminus
#print axioms SpindleArity.signed_witness_allminus
#print axioms SpindleArity.witness_in_hull
#print axioms SpindleArity.witness_outside
#print axioms SpindleArity.hierarchy
#print axioms SpindleArity.simplex_convex
#print axioms SpindleArity.simplex_closed
#print axioms SpindleArity.simplex_in_box
#print axioms SpindleArity.simplex_compact
#print axioms SpindleArity.all_arity_compact
#print axioms SpindleArity.PolyBall
#print axioms SpindleArity.PolyHull
#print axioms SpindleArity.PolySpindle
#print axioms SpindleArity.PolyFiniteSpindle
#print axioms SpindleArity.polyhedral_center_reduction
#print axioms SpindleArity.polyhedral_hull_reduction
#print axioms SpindleArity.polyhedral_finite_character
#print axioms SpindleArity.PolyHullSet
#print axioms SpindleArity.compact_center_reduction
#print axioms SpindleArity.compact_polyhedral_ball_convex
#print axioms SpindleArity.proper_polyhedral_ball_convex
