import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic

open Finset
open scoped BigOperators
namespace Butterfly
set_option linter.unusedSectionVars false

noncomputable def shear (s : ℝ) : ℝ := (Real.sqrt (s^2+4)+s)/2

theorem shear_pos {s : ℝ} (hs : 0≤s) : 0<shear s := by
  have hp : 0<Real.sqrt (s^2+4) := Real.sqrt_pos.2 (by positivity)
  dsimp [shear]
  linarith

theorem shear_eq (s : ℝ) : shear s^2=s*shear s+1 := by
  have h := Real.sq_sqrt (show 0≤s^2+4 by positivity)
  dsimp [shear]
  nlinarith

theorem shear_energy {s A B : ℝ} (hs : 0≤s) :
    A^2+(B+s*A)^2≤(shear s)^2*(A^2+B^2) := by
  let a := shear s
  have ha : 0<a := shear_pos hs
  have h := shear_eq s
  change a^2=s*a+1 at h
  change A^2+(B+s*A)^2≤a^2*(A^2+B^2)
  have hid : a*(a^2*(A^2+B^2)-(A^2+(B+s*A)^2))=s*(a*B-A)^2 := by
    linear_combination (a*(A^2+B^2)+s*A^2)*h
  have hn : 0≤s*(a*B-A)^2 := mul_nonneg hs (sq_nonneg _)
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_left (by rw [mul_comm,hid]; exact hn) ha)

section Blocks
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def switch (I : Finset ι) (f : ι→ℝ) (j : ι) : ℝ :=
  f j + if j∈I then 0 else ∑ i ∈ I, f i

theorem switch_nonneg (I : Finset ι) (f : ι→ℝ) (hf : ∀ i,0≤f i) (j : ι) :
    0≤switch I f j := by
  unfold switch
  split
  · simpa using hf j
  · exact add_nonneg (hf j) (sum_nonneg fun _ _ => hf _)

theorem switch_energy (I : Finset ι) (f : ι→ℝ) (hf : ∀ i,0≤f i)
    (s : ℝ) (hs : 0≤s) (hcap : (I.card:ℝ)*(Iᶜ.card:ℝ)≤s^2) :
    (∑ j, (switch I f j)^2)≤(shear s)^2*(∑ j, (f j)^2) := by
  let O : Finset ι := Iᶜ
  let A := Real.sqrt (∑ i ∈ I, (f i)^2)
  let B := Real.sqrt (∑ i ∈ O, (f i)^2)
  let U := ∑ i ∈ I,f i
  let W := ∑ i ∈ O,f i
  have hA : A^2=∑ i ∈ I,(f i)^2 := Real.sq_sqrt (by positivity)
  have hB : B^2=∑ i ∈ O,(f i)^2 := Real.sq_sqrt (by positivity)
  have hU : U^2≤(I.card:ℝ)*A^2 := by
    rw [hA]
    exact sq_sum_le_card_mul_sum_sq
  have hW : W^2≤(O.card:ℝ)*B^2 := by
    rw [hB]
    exact sq_sum_le_card_mul_sum_sq
  have hA0 : 0≤A := Real.sqrt_nonneg _
  have hB0 : 0≤B := Real.sqrt_nonneg _
  have hU0 : 0≤U := sum_nonneg fun _ _ => hf _
  have hW0 : 0≤W := sum_nonneg fun _ _ => hf _
  have hsplit : (∑ j, (switch I f j)^2)=A^2+B^2+2*U*W+(O.card:ℝ)*U^2 := by
    rw [←sum_add_sum_compl I]
    change (∑ j ∈ I, (switch I f j)^2)+(∑ j ∈ O, (switch I f j)^2)=_
    rw [hA,hB]
    have h1 : (∑ j ∈ I,(switch I f j)^2)=∑ j ∈ I,f j^2 := by
      apply sum_congr rfl
      intro j hj
      simp [switch,hj]
    have h2 : (∑ j ∈ O,(switch I f j)^2)=∑ j ∈ O,(f j+U)^2 := by
      apply sum_congr rfl
      intro j hj
      have hn : j∉I := mem_compl.mp hj
      simp [switch,hn,U]
    rw [h1,h2]
    simp_rw [add_sq,sum_add_distrib]
    simp only [mul_assoc,←mul_sum,sum_const,nsmul_eq_mul]
    dsimp [W]
    rw [←sum_mul]
    ring
  have hfull : (∑ j, f j^2)=A^2+B^2 := by rw [←sum_add_sum_compl I,hA,hB]
  have hUU : (O.card:ℝ)*U^2≤s^2*A^2 := by
    calc
      _ ≤ (O.card:ℝ)*((I.card:ℝ)*A^2) := mul_le_mul_of_nonneg_left hU (by positivity)
      _ = (I.card:ℝ)*(O.card:ℝ)*A^2 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hcap (sq_nonneg _)
  have hUWsq : (U*W)^2≤(s*A*B)^2 := by
    calc
      _ = U^2*W^2 := by ring
      _ ≤ U^2*((O.card:ℝ)*B^2) := mul_le_mul_of_nonneg_left hW (sq_nonneg _)
      _ = ((O.card:ℝ)*U^2)*B^2 := by ring
      _ ≤ s^2*A^2*B^2 := mul_le_mul_of_nonneg_right hUU (sq_nonneg _)
      _ = _ := by ring
  have hUW : U*W≤s*A*B := by
    exact (sq_le_sq₀ (mul_nonneg hU0 hW0) (by positivity)).1 hUWsq
  rw [hsplit,hfull]
  have ht := shear_energy (A:=A) (B:=B) hs
  nlinarith

end Blocks
end Butterfly

namespace Butterfly
set_option linter.unusedSectionVars false

noncomputable def radix (r : ℕ) : ℝ := shear (Real.sqrt ((r*r/4:ℕ):ℝ))

theorem card_compl_cap {ι : Type*} [Fintype ι] [DecidableEq ι] (I : Finset ι) :
    (I.card:ℝ)*(Iᶜ.card:ℝ)≤(Real.sqrt ((Fintype.card ι*Fintype.card ι/4:ℕ):ℝ))^2 := by
  rw [Real.sq_sqrt (by positivity)]
  have he : I.card+Iᶜ.card=Fintype.card ι := by
    rw [Finset.card_compl]
    have := I.card_le_univ
    simp at this
    omega
  have hn : 4*(I.card*Iᶜ.card)≤Fintype.card ι*Fintype.card ι := by
    have h1 : (4:ℤ)*(I.card:ℤ)*(Iᶜ.card:ℤ)≤((Fintype.card ι:ℤ))^2 := by
      have h' : (I.card:ℤ)+(Iᶜ.card:ℤ)=Fintype.card ι := by exact_mod_cast he
      nlinarith [sq_nonneg ((I.card:ℤ)-(Iᶜ.card:ℤ))]
    exact_mod_cast (show (4:ℤ)*((I.card:ℤ)*(Iᶜ.card:ℤ))≤(Fintype.card ι:ℤ)*(Fintype.card ι:ℤ) by nlinarith)
  have hc : I.card*Iᶜ.card≤Fintype.card ι*Fintype.card ι/4 := by
    omega
  exact_mod_cast hc

theorem radix_pos (r : ℕ) : 0<radix r := shear_pos (Real.sqrt_nonneg _)

theorem radix_lt (r : ℕ) (hr : 2≤r) : radix r<(r:ℝ) := by
  let s := Real.sqrt ((r*r/4:ℕ):ℝ)
  have hs : 0≤s := Real.sqrt_nonneg _
  have hsq : s^2=((r*r/4:ℕ):ℝ) := Real.sq_sqrt (by positivity)
  have hnat : (r*r/4)*4≤r*r := Nat.div_mul_le_self _ _
  have hnat' : (((r*r/4:ℕ):ℝ))*4≤(r:ℝ)^2 := by exact_mod_cast (show (r*r/4)*4≤r^2 by simpa [pow_two] using hnat)
  have hr' : (2:ℝ)≤r := by exact_mod_cast hr
  have hsR : s≤(r:ℝ)/2 := by
    by_contra! he
    nlinarith
  let a := shear s
  have ha : 0<a := shear_pos hs
  have h := shear_eq s
  change a^2=s*a+1 at h
  change a<(r:ℝ)
  by_contra! hge
  have hmul := mul_le_mul_of_nonneg_right hsR ha.le
  have hmul2 : (r:ℝ)*a≤a^2 := by nlinarith [mul_le_mul_of_nonneg_right hge ha.le]
  have hmul3 : (r:ℝ)*a≥4 := by nlinarith [mul_le_mul_of_nonneg_right hr' (show 0≤a by positivity)]
  linarith

/-- Parallel stars with arbitrary partition into r-port switches, represented by a genuine bijective
coordinate chart. Every orientation chooses its own inward set in each block. -/
noncomputable def parallelStage {W G : Type*} [Fintype W] [Fintype G]
    (r : ℕ) (e : W ≃ G×Fin r) (I : G→Finset (Fin r)) (f : W→ℝ) : W→ℝ :=
  fun w => switch (I (e w).1) (fun j=> f (e.symm ((e w).1,j))) (e w).2

theorem parallel_nonneg {W G : Type*} [Fintype W] [Fintype G]
    (r : ℕ) (e : W ≃ G×Fin r) (I : G→Finset (Fin r)) (f : W→ℝ) (hf : ∀ w,0≤f w) :
    ∀ w,0≤parallelStage r e I f w :=
  fun w=>switch_nonneg _ _ (fun j=>hf (e.symm ((e w).1,j))) (e w).2

theorem parallel_energy {W G : Type*} [Fintype W] [Fintype G]
    (r : ℕ) (e : W ≃ G×Fin r) (I : G→Finset (Fin r)) (f : W→ℝ) (hf : ∀ w,0≤f w) :
    (∑ w,(parallelStage r e I f w)^2)≤(radix r)^2*(∑ w,f w^2) := by
  classical
  rw [←e.symm.sum_comp (fun w=>(parallelStage r e I f w)^2),
      ←e.symm.sum_comp (fun w=> f w^2)]
  simp only [parallelStage,Equiv.apply_symm_apply,Fintype.sum_prod_type,mul_sum]
  apply sum_le_sum
  intro g hg
  rw [←mul_sum]
  exact switch_energy (I g) (fun j=>f (e.symm (g,j))) (fun j=>hf _) _ (Real.sqrt_nonneg _)
    (by simpa using card_compl_cap (I g))

end Butterfly

namespace Butterfly
set_option linter.unusedSectionVars false

section Iteration
variable {W G : Type*} [Fintype W] [Fintype G]
noncomputable def counts (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) : ℕ→W→ℝ
  | 0 => fun _=>1
  | k+1 => parallelStage r (e k) (I k) (counts r e I k)

theorem counts_nonneg (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) :
    ∀ w,0≤counts r e I k w := by
  induction k with
  | zero => simp [counts]
  | succ k ih => exact parallel_nonneg r (e k) (I k) (counts r e I k) ih

theorem counts_energy (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) :
    (∑ w,(counts r e I k w)^2)≤(radix r)^(2*k)*(Fintype.card W:ℝ) := by
  induction k with
  | zero => simp [counts]
  | succ k ih =>
    calc
      _ ≤ (radix r)^2*(∑ w,(counts r e I k w)^2) := parallel_energy r _ _ _ (counts_nonneg r e I k)
      _ ≤ (radix r)^2*((radix r)^(2*k)*(Fintype.card W:ℝ)) :=
        mul_le_mul_of_nonneg_left ih (sq_nonneg _)
      _ = _ := by rw [show 2*(k+1)=2+2*k by omega,pow_add]; ring

theorem counts_total (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) :
    (∑ w,counts r e I k w)≤(Fintype.card W:ℝ)*(radix r)^k := by
  have hC : (∑ w,counts r e I k w)^2≤(Fintype.card W:ℝ)*(∑ w,(counts r e I k w)^2) := by
    simpa using (sq_sum_le_card_mul_sum_sq (s:=univ) (f:=counts r e I k))
  have h2 := counts_energy r e I k
  have hn : 0≤(∑ w,counts r e I k w) := sum_nonneg fun w _=>counts_nonneg r e I k w
  have hpos : 0≤(Fintype.card W:ℝ)*(radix r)^k := mul_nonneg (by positivity) (pow_nonneg (radix_pos r).le _)
  apply (sq_le_sq₀ hn hpos).mp
  calc
    _ ≤ (Fintype.card W:ℝ)*(∑ w,(counts r e I k w)^2) := hC
    _ ≤ (Fintype.card W:ℝ)*((radix r)^(2*k)*(Fintype.card W:ℝ)) :=
      mul_le_mul_of_nonneg_left h2 (by positivity)
    _ = _ := by rw [mul_comm 2 k,pow_mul]; ring

end Iteration
end Butterfly

namespace Butterfly
set_option linter.unusedSectionVars false

section Routes
variable {W G : Type*} [Fintype W] [Fintype G] [DecidableEq W] [DecidableEq G]

/-- A port-to-port directed move through one layer, including staying at the same port.
Distinct moves are exactly inward to outward through a single star center. -/
def step {r : ℕ} (e : W≃G×Fin r) (I : G→Finset (Fin r)) (x y : W) : Prop :=
  x=y ∨ ((e x).1=(e y).1 ∧ (e x).2∈I (e x).1 ∧ (e y).2∉I (e y).1)

instance stepDecidable {r : ℕ} (e : W≃G×Fin r) (I : G→Finset (Fin r)) (x y : W) : Decidable (step e I x y) := by
  unfold step
  infer_instance

theorem parallel_sum_step (r : ℕ) (e : W≃G×Fin r) (I : G→Finset (Fin r))
    (f : W→ℝ) (y : W) :
    parallelStage r e I f y = ∑ x, if step e I x y then f x else 0 := by
  classical
  rw [←e.symm.sum_comp (fun x=> if step e I x y then f x else 0)]
  rw [Fintype.sum_prod_type]
  let g := (e y).1
  let b := (e y).2
  have hy : e.symm (g,b)=y := e.symm_apply_apply y
  have hterm : ∀ a j, (if step e I (e.symm (a,j)) y then f (e.symm (a,j)) else 0) =
      if a=g then (if j=b ∨ j∈I g ∧ b∉I g then f (e.symm (a,j)) else 0) else 0 := by
    intro a j
    have he : (e.symm (a,j)=y)↔ a=g ∧ j=b := by
      rw [←hy]
      simp
    simp only [step,he,Equiv.apply_symm_apply]
    by_cases h : a=g
    · subst a
      simp [g,b]
    · simp [g,b] at h ⊢
      simp [h]
  simp_rw [hterm]
  have hsum : (∑ a, ∑ j : Fin r, if a=g then
      (if j=b ∨ j∈I g ∧ b∉I g then f (e.symm (a,j)) else 0) else 0) =
      ∑ j : Fin r, if j=b ∨ j∈I g ∧ b∉I g then f (e.symm (g,j)) else 0 := by
    rw [sum_comm]
    apply sum_congr rfl
    intro j hj
    simp
  rw [hsum]
  change switch (I g) (fun j=>f (e.symm (g,j))) b=_
  rw [switch]
  by_cases hb : b∈I g
  · simp [hb,hy]
  · simp only [hb,if_false,not_false_eq_true,and_true]
    have hsplit : (∑ j : Fin r, if j=b ∨ j∈I g then f (e.symm (g,j)) else 0) =
        f y + ∑ j ∈ I g,f (e.symm (g,j)) := by
      rw [←sum_filter,show (univ.filter fun j : Fin r=>j=b ∨ j∈I g)=insert b (I g) by ext; simp,
          sum_insert hb,hy]
    rw [hy]
    exact hsplit.symm

/-- Existence of a composed directed route through the first k layers. -/
def route (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) : ℕ→W→W→Prop
  | 0,x,y => x=y
  | k+1,x,y => ∃ z, route r e I k x z ∧ step (e k) (I k) z y

noncomputable instance routeDecidable (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) (x y : W) : Decidable (route r e I k x y) := Classical.propDecidable _

/-- Number of source-to-port composable paths; includes all distinct sources once at time zero. -/
noncomputable def paths (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) : ℕ→W→W→ℝ
  | 0,x,y => if x=y then 1 else 0
  | k+1,x,y => ∑ z, if step (e k) (I k) z y then paths r e I k x z else 0

theorem paths_nonneg (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) :
    ∀ x y,0≤paths r e I k x y := by
  induction k with
  | zero => intro x y; simp [paths]; split <;> norm_num
  | succ k ih =>
    intro x y
    rw [paths]
    apply sum_nonneg
    intro z hz
    split
    · exact ih _ _
    · rfl

theorem route_has_path (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) :
    ∀ x y,route r e I k x y→1≤paths r e I k x y := by
  induction k with
  | zero => intro x y h; simp [route] at h; subst y; simp [paths]
  | succ k ih =>
    intro x y h
    obtain ⟨z,hxz,hzy⟩ := h
    rw [paths]
    calc
      1≤paths r e I k x z := ih _ _ hxz
      _ = if step (e k) (I k) z y then paths r e I k x z else 0 := by simp [hzy]
      _ ≤ _ := single_le_sum (s:=univ) (f:=fun w : W=> if step (e k) (I k) w y then paths r e I k x w else 0)
        (fun w _=>by dsimp; split; exact paths_nonneg r e I k _ _; exact le_rfl) (mem_univ z)

theorem all_source_paths (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) :
    ∀ y,counts r e I k y=∑ x,paths r e I k x y := by
  induction k with
  | zero => intro y; simp [counts,paths]
  | succ k ih =>
    intro y
    rw [counts,parallel_sum_step]
    simp only [paths,ih]
    rw [sum_comm]
    apply sum_congr rfl
    intro z hz
    split <;> simp_all

noncomputable def reachablePairs (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) : ℝ :=
  ∑ x,∑ y,if route r e I k x y then 1 else 0

theorem reachable_pairs_upper (r : ℕ) (e : ℕ→W≃G×Fin r) (I : ℕ→G→Finset (Fin r)) (k : ℕ) :
    reachablePairs r e I k≤(Fintype.card W:ℝ)*(radix r)^k := by
  classical
  rw [reachablePairs]
  apply le_trans (b:=∑ x,∑ y,paths r e I k x y)
  · apply sum_le_sum
    intro x hx
    apply sum_le_sum
    intro y hy
    split
    · exact route_has_path r e I k _ _ (by assumption)
    · exact paths_nonneg r e I k _ _
  · rw [sum_comm]
    simp_rw [←all_source_paths]
    exact counts_total r e I k

end Routes
end Butterfly

namespace Butterfly

/-- The actual radix wire labels, with d+1 coordinates. -/
abbrev Wire (r d : ℕ) := Fin (d+1)→Fin r
abbrev Group (r d : ℕ) := Fin d→Fin r

def wireChart (r d : ℕ) (j : Fin (d+1)) :
    Wire r d ≃ Group r d × Fin r :=
  (Fin.insertNthEquiv (fun _ : Fin (d+1)=>Fin r) j).symm.trans (Equiv.prodComm _ _)

def cyclicChart (r d : ℕ) (j : ℕ) : Wire r d ≃ Group r d × Fin r :=
  wireChart r d ⟨j%(d+1),Nat.mod_lt _ (by omega)⟩

theorem wireChart_first (r d : ℕ) (j : Fin (d+1)) (x : Wire r d) :
    (wireChart r d j x).1 = fun i=>x (j.succAbove i) := rfl

theorem wireChart_second (r d : ℕ) (j : Fin (d+1)) (x : Wire r d) :
    (wireChart r d j x).2 = x j := rfl

theorem wire_group_equiv (r d : ℕ) (j : Fin (d+1)) (x y : Wire r d) :
    (wireChart r d j x).1=(wireChart r d j y).1 ↔ ∀ i, i≠j→x i=y i := by
  rw [wireChart_first,wireChart_first]
  constructor
  · intro h i hi
    obtain ⟨t,ht⟩ := Fin.exists_succAbove_eq hi
    exact ht ▸ congrFun h t
  · intro h
    funext i
    exact h _ (Fin.succAbove_ne _ _)

theorem butterfly_terminal_upper (r d : ℕ) (I : ℕ→Group r d→Finset (Fin r)) :
    reachablePairs r (cyclicChart r d) I (d+1)≤(r:ℝ)^(d+1)*(radix r)^(d+1) := by
  simpa using reachable_pairs_upper r (cyclicChart r d) I (d+1)

def mixedRoute {W G : Type*} (r : ℕ) (e : ℕ→W≃G×Fin r) : ℕ→W→W→Prop
  | 0,x,y => x=y
  | k+1,x,y=>∃ z,mixedRoute r e k x z ∧ (e k z).1=(e k y).1

def bridge (r d : ℕ) (x y : Wire r d) (j : ℕ) : Wire r d :=
  fun i=>if i.val<j then y i else x i

theorem mixed_bridge (r d : ℕ) (x y : Wire r d) (k : ℕ) (hk : k≤d+1) :
    mixedRoute r (cyclicChart r d) k x (bridge r d x y k) := by
  induction k with
  | zero => rw [mixedRoute]; funext i; simp [bridge]
  | succ k ih =>
    refine ⟨bridge r d x y k,ih (by omega),?_⟩
    have hmod : k%(d+1)=k := Nat.mod_eq_of_lt (by omega)
    simp only [cyclicChart]
    rw [wire_group_equiv]
    intro i hi
    have hv : i.val≠k := by
      intro he
      apply hi
      apply Fin.ext
      simpa [hmod] using he
    simp only [bridge]
    by_cases h : i.val<k
    · simp [h,show i.val<k+1 by omega]
    · simp [h,show ¬i.val<k+1 by omega]

theorem every_mixed_pair (r d : ℕ) (x y : Wire r d) :
    mixedRoute r (cyclicChart r d) (d+1) x y := by
  have h := mixed_bridge r d x y (d+1) (le_refl _)
  have he : bridge r d x y (d+1)=y := by
    funext i
    simp [bridge,i.isLt]
  rwa [he] at h

noncomputable instance mixedRouteDecidable {W G : Type*} (r : ℕ) (e : ℕ→W≃G×Fin r) (k : ℕ) (x y : W) : Decidable (mixedRoute r e k x y) := Classical.propDecidable _

noncomputable def optimisticPairs (r d : ℕ) : ℝ :=
  ∑ x : Wire r d,∑ y : Wire r d, if mixedRoute r (cyclicChart r d) (d+1) x y then 1 else 0

theorem optimistic_pairs_exact (r d : ℕ) : optimisticPairs r d=(r:ℝ)^(2*(d+1)) := by
  simp [optimisticPairs,every_mixed_pair]
  rw [mul_comm 2 (d+1),pow_mul]
  ring

theorem butterfly_ratio_upper (r d : ℕ) (hr : 2≤r) (I : ℕ→Group r d→Finset (Fin r)) :
    reachablePairs r (cyclicChart r d) I (d+1) / optimisticPairs r d ≤ (radix r/(r:ℝ))^(d+1) := by
  have hr' : (0:ℝ)<r := by positivity
  rw [optimistic_pairs_exact]
  apply (div_le_iff₀ (by positivity : 0<(r:ℝ)^(2*(d+1)))).2
  refine (butterfly_terminal_upper r d I).trans_eq ?_
  rw [mul_comm 2 (d+1),pow_mul,div_pow]
  field_simp

end Butterfly

namespace Butterfly

/-- Uniformly over all inward sets in the actual radix butterfly, no fixed optimistic
terminal fraction can survive at every depth. -/
theorem no_constant_retention (r : ℕ) (hr : 2≤r) (ε : ℝ) (hε : 0<ε) :
    ∃ d : ℕ, ∀ I : ℕ→Group r d→Finset (Fin r),
      reachablePairs r (cyclicChart r d) I (d+1) / optimisticPairs r d < ε := by
  have hr' : 0<(r:ℝ) := by positivity
  have ha : 0≤radix r/(r:ℝ) := div_nonneg (radix_pos r).le hr'.le
  have hb : radix r/(r:ℝ)<1 := (div_lt_one hr').mpr (radix_lt r hr)
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one ha hb
  have hev : ∀ᶠ k : ℕ in Filter.atTop, (radix r/(r:ℝ))^k<ε :=
    ht.eventually (gt_mem_nhds hε)
  obtain ⟨N,hN⟩ := Filter.eventually_atTop.mp hev
  exact ⟨N,fun I=>(butterfly_ratio_upper r N hr I).trans_lt (hN _ (by omega))⟩

end Butterfly

#print axioms Butterfly.shear_pos
#print axioms Butterfly.shear_eq
#print axioms Butterfly.shear_energy
#print axioms Butterfly.switch_nonneg
#print axioms Butterfly.switch_energy
#print axioms Butterfly.card_compl_cap
#print axioms Butterfly.radix_pos
#print axioms Butterfly.radix_lt
#print axioms Butterfly.parallel_nonneg
#print axioms Butterfly.parallel_energy
#print axioms Butterfly.counts_nonneg
#print axioms Butterfly.counts_energy
#print axioms Butterfly.counts_total
#print axioms Butterfly.parallel_sum_step
#print axioms Butterfly.paths_nonneg
#print axioms Butterfly.route_has_path
#print axioms Butterfly.all_source_paths
#print axioms Butterfly.reachable_pairs_upper
#print axioms Butterfly.wireChart_first
#print axioms Butterfly.wireChart_second
#print axioms Butterfly.wire_group_equiv
#print axioms Butterfly.butterfly_terminal_upper
#print axioms Butterfly.mixed_bridge
#print axioms Butterfly.every_mixed_pair
#print axioms Butterfly.optimistic_pairs_exact
#print axioms Butterfly.butterfly_ratio_upper
#print axioms Butterfly.no_constant_retention
