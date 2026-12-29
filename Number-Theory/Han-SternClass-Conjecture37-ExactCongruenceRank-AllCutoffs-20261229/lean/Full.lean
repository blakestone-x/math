import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Polynomial.Degree.TrailingDegree
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Rank

open Polynomial
open scoped BigOperators
namespace SternColumns

abbrev F := ZMod 2
noncomputable def B : F[X] := 1+X+X^2
noncomputable def A : F[X] := X^4*B^2

noncomputable def col (e : ℕ) : F[X] :=
  if e=0 then 0 else if e=1 then X^2+X^3+X^7
  else if e%2=0 then X^7*A^(e-1)
  else X^7*A^(e-1)+X^9*B*A^((e-3)/2)

def lead (e : ℕ) : ℕ :=
  if e=1 then 2 else if e%2=0 then 4*e+3 else 2*e+3

theorem B_zero : B.coeff 0=1 := by norm_num [B,coeff_add,coeff_X_pow,coeff_X]
theorem Bpow_zero (k : ℕ) : (B^k).coeff 0=1 := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ,coeff_mul]; simp [ih,B_zero]

theorem shift_zero (k n i : ℕ) (hi : i<n) : (X^n*B^k).coeff i=0 := by
  rw [coeff_X_pow_mul',if_neg (by omega)]
theorem shift_lead (k n : ℕ) : (X^n*B^k).coeff n=1 := by
  rw [coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,Bpow_zero]

theorem A_pow (k : ℕ) : A^k = X^(4*k)*B^(2*k) := by
  simp [A,mul_pow, ← pow_mul]

theorem term_one (e : ℕ) :
    X^7*A^(e-1)=X^(7+4*(e-1))*B^(2*(e-1)) := by
  rw [A_pow,pow_add]; ring

theorem term_two (k : ℕ) :
    X^9*B*A^k=X^(9+4*k)*B^(1+2*k) := by
  rw [A_pow,pow_add,pow_add,pow_one]; ring

theorem lead_even (e : ℕ) (he : 2≤e) (hp : e%2=0) :
    col e=X^(lead e)*B^(2*(e-1)) := by
  rw [col,if_neg (by omega),if_neg (by omega),if_pos hp,term_one,lead,
    if_neg (by omega),if_pos hp]
  congr 2
  omega

theorem odd_terms (e : ℕ) (he : 3≤e) (hp : e%2=1) :
    col e=X^(4*e+3)*B^(2*(e-1))+X^(lead e)*B^(1+2*((e-3)/2)) := by
  rw [col,if_neg (by omega),if_neg (by omega),if_neg (by omega),term_one,term_two,lead,
    if_neg (by omega),if_neg (by omega)]
  have h1 : 7+4*(e-1)=4*e+3 := by omega
  have h2 : 9+4*((e-3)/2)=2*e+3 := by omega
  rw [h1,h2]

theorem col_first_nonzero (e : ℕ) (he : 0<e) : (col e).coeff (lead e)=1 := by
  by_cases h : e=1
  · subst e; norm_num [col,lead,coeff_add,coeff_X_pow]
  by_cases hp : e%2=0
  · rw [lead_even e (by omega) hp,shift_lead]
  · have hp' : e%2=1 := by omega
    rw [odd_terms e (by omega) hp',coeff_add,shift_lead]
    have hlt : lead e<4*e+3 := by simp [lead,h,hp]; omega
    rw [shift_zero _ _ _ hlt,zero_add]

theorem col_before_zero (e i : ℕ) (he : 0<e) (hi : i<lead e) : (col e).coeff i=0 := by
  by_cases h : e=1
  · subst e
    have hi' : i<2 := by simpa [lead] using hi
    simp [col,coeff_add,coeff_X_pow,show i≠2 by omega,show i≠3 by omega,show i≠7 by omega]
  by_cases hp : e%2=0
  · rw [lead_even e (by omega) hp,shift_zero _ _ _ hi]
  · have hp' : e%2=1 := by omega
    rw [odd_terms e (by omega) hp',coeff_add,shift_zero _ _ _ hi]
    have hh : lead e<4*e+3 := by simp [lead,h,hp]; omega
    rw [shift_zero _ _ _ (hi.trans hh),zero_add]

theorem lead_inj {e f : ℕ} (he : 0<e) (hf : 0<f) (h : lead e=lead f) : e=f := by
  unfold lead at h
  split at h <;> split at h <;> try omega
  all_goals split at h <;> try omega
  all_goals split at h <;> omega

theorem exponent_le_lead (e : ℕ) (he : 0<e) : e≤lead e := by
  unfold lead
  split
  · omega
  · split <;> omega

noncomputable def trunc (D e : ℕ) : Fin (D+1) → F := fun j => (col e).coeff j
def active (D : ℕ) : Finset ℕ := (Finset.range (D+1)).filter fun e => 0<e ∧ lead e≤D

theorem mem_active {D e : ℕ} : e ∈ active D ↔ 0<e ∧ lead e≤D := by
  simp [active]
  intro h1 h2
  exact (exponent_le_lead e h1).trans h2

theorem inactive_zero (D e : ℕ) (he : e ∉ active D) : trunc D e=0 := by
  funext j
  change (col e).coeff j=0
  by_cases hz : e=0
  · subst e; simp [col]
  · have hlead : D<lead e := by
      rw [mem_active] at he
      omega
    exact col_before_zero e j (by omega) (by have := j.isLt; omega)

theorem active_independent (D : ℕ) :
    LinearIndependent F (fun e : active D => trunc D e.val) := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro g hsum e
  by_contra hne
  let S := Finset.univ.filter fun e : active D => g e ≠ 0
  have hS : S.Nonempty := ⟨e,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hne⟩⟩
  obtain ⟨a,ha,hmin⟩ := Finset.exists_min_image S (fun e => lead e.val) hS
  have hga : g a≠0 := (Finset.mem_filter.mp ha).2
  have ha' := mem_active.mp a.property
  let j : Fin (D+1) := ⟨lead a.val,by omega⟩
  have hj := congrFun hsum j
  change (∑ i, g i • trunc D i.val) j=0 at hj
  rw [Finset.sum_apply] at hj
  simp only [Pi.smul_apply,smul_eq_mul] at hj
  have hterm : ∀ b : active D, b≠a → g b*trunc D b.val j=0 := by
    intro b hba
    by_cases hgb : g b=0
    · simp [hgb]
    · have hbS : b ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hgb⟩
      have hb' := mem_active.mp b.property
      have hle := hmin b hbS
      have hlt : lead a.val<lead b.val := by
        apply lt_of_le_of_ne hle
        intro hh
        exact hba (Subtype.ext (lead_inj hb'.1 ha'.1 hh.symm))
      change g b*(col b.val).coeff (lead a.val)=0
      rw [col_before_zero b.val _ hb'.1 hlt,mul_zero]
  rw [Finset.sum_eq_single a (fun b _ hba => hterm b hba) (by simp)] at hj
  change g a*(col a.val).coeff (lead a.val)=0 at hj
  rw [col_first_nonzero a.val ha'.1,mul_one] at hj
  exact hga hj

theorem full_span_eq (D : ℕ) :
    Submodule.span F (Set.range (trunc D)) =
    Submodule.span F (Set.range fun e : active D => trunc D e.val) := by
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨e,rfl⟩
    by_cases h : e ∈ active D
    · exact Submodule.subset_span ⟨⟨e,h⟩,rfl⟩
    · rw [inactive_zero D e h]; exact Submodule.zero_mem _
  · rw [Submodule.span_le]
    rintro _ ⟨e,rfl⟩
    exact Submodule.subset_span ⟨e.val,rfl⟩

theorem rank_formula (D : ℕ) :
    Module.finrank F ↥(Submodule.span F (Set.range (trunc D))) = (active D).card := by
  rw [full_span_eq,finrank_span_eq_card (active_independent D),Fintype.card_coe]

def index8 (q i : ℕ) : ℕ :=
  if i=0 then 1 else if i<q then 2*i else 2*(i-q+1)+1

theorem index8_mem (q i : ℕ) (hq : 1≤q) (hi : i<3*q-2) :
    index8 q i ∈ active (8*q) := by
  rw [mem_active]
  unfold index8
  split
  · simp [lead]; omega
  split
  · have hp : (2*i)%2=0 := by omega
    have hn : 2*i≠1 := by omega
    simp [lead,hp,hn]; omega
  · have hp : (2*(i-q+1)+1)%2≠0 := by omega
    have hn : 2*(i-q+1)+1≠1 := by omega
    simp [lead]; omega

theorem index8_inj (q i j : ℕ)
    (h : index8 q i=index8 q j) : i=j := by
  unfold index8 at h
  split at h <;> split at h <;> try omega
  all_goals split at h <;> try omega
  all_goals split at h <;> omega

theorem index8_surj (q e : ℕ) (hq : 1≤q) (he : e ∈ active (8*q)) :
    ∃ i<3*q-2, index8 q i=e := by
  have he' := mem_active.mp he
  by_cases h : e=1
  · subst e; exact ⟨0,by omega,by simp [index8]⟩
  by_cases hp : e%2=0
  · have hlead : 4*e+3≤8*q := by simpa [lead,h,hp] using he'.2
    refine ⟨e/2,by omega,?_⟩
    have hn : e/2≠0 := by omega
    have hlt : e/2<q := by omega
    simp [index8,hn,hlt]; omega
  · have hlead : 2*e+3≤8*q := by simpa [lead,h,hp] using he'.2
    refine ⟨q+(e-3)/2,by omega,?_⟩
    have hn : q+(e-3)/2≠0 := by omega
    have hlt : ¬ q+(e-3)/2<q := by omega
    rw [index8,if_neg hn,if_neg hlt]
    omega

theorem rank_count8 (q : ℕ) (hq : 1≤q) : (active (8*q)).card=3*q-2 := by
  classical
  have h : (Finset.range (3*q-2)).card=(active (8*q)).card := by
    apply Finset.card_bij (fun i _ => index8 q i)
    · intro i hi
      exact index8_mem q i hq (Finset.mem_range.mp hi)
    · intro i _ j _ h
      exact index8_inj q i j h
    · intro e he
      obtain ⟨i,hi,hh⟩ := index8_surj q e hq he
      exact ⟨i,Finset.mem_range.mpr hi,hh⟩
  simpa using h.symm

theorem rank8 (q : ℕ) (hq : 1≤q) :
    Module.finrank F ↥(Submodule.span F (Set.range (trunc (8*q))))=3*q-2 := by
  rw [rank_formula,rank_count8 q hq]

noncomputable def pcol (e : ℕ) : F[X] :=
  if e=0 then 0 else X^3*(X^2*B)^(e-1)

theorem pcol_succ (e : ℕ) (he : 0<e) :
    pcol (e+1)=(X^2*B)*pcol e := by
  rw [pcol,if_neg (by omega),pcol,if_neg (by omega)]
  have hh : e+1-1=(e-1)+1 := by omega
  rw [hh,pow_succ]
  ring

theorem pcol_base : pcol 1=X^3 := by simp [pcol]

theorem B_comp_sq : B.comp (X^2)=B^2 := by
  unfold B
  simp only [add_comp,one_comp,X_comp,pow_comp]
  have h2 : (2 : F[X])=0 := by exact CharP.cast_eq_zero _ 2
  have h3 : (3 : F[X])=1 := by calc
    (3:F[X])=2+1 := by norm_num
    _=1 := by rw [h2,zero_add]
  ring_nf
  rw [h2,h3]
  ring

theorem pcol_comp (e : ℕ) (he : 0<e) :
    (pcol e).comp (X^2)=X^6*A^(e-1) := by
  rw [pcol,if_neg (by omega)]
  simp only [mul_comp,pow_comp,X_comp,B_comp_sq,A]
  ring

theorem pcol_recurrence (e j : ℕ) :
    (pcol (e+1)).coeff (j+4)=(pcol e).coeff (j+2)+(pcol e).coeff (j+1)+(pcol e).coeff j := by
  by_cases h : e=0
  · subst e; simp [pcol,coeff_X_pow,show j+4≠3 by omega]
  · rw [pcol_succ e (by omega)]
    have hpoly : X^2*B*pcol e=X^2*pcol e+X^3*pcol e+X^4*pcol e := by unfold B; ring
    rw [hpoly,coeff_add,coeff_add,coeff_X_pow_mul',coeff_X_pow_mul',coeff_X_pow_mul']
    simp only [show 2≤j+4 by omega, show 3≤j+4 by omega,show 4≤j+4 by omega,if_true]
    rw [show j+4-2=j+2 by omega, show j+4-3=j+1 by omega,show j+4-4=j by omega]

/-- The exact column extraction from μ(t²+t³)+tP(t²)+μt³B P(t)²:
    characteristic two replaces P(t)² by its coefficient-column squares. -/
noncomputable def extracted (e : ℕ) : F[X] :=
  (if e=1 then X^2+X^3 else 0)+X*(pcol e).comp (X^2)+
    (if 3≤e ∧ e%2=1 then X^3*B*(pcol ((e-1)/2)).comp (X^2) else 0)

theorem extraction_eq (e : ℕ) : extracted e=col e := by
  by_cases h0 : e=0
  · subst e; simp [extracted,col,pcol]
  by_cases h1 : e=1
  · subst e; simp [extracted,col,pcol]; ring
  by_cases hp : e%2=0
  · rw [extracted,if_neg h1,pcol_comp e (by omega),if_neg (by omega),col,
      if_neg h0,if_neg h1,if_pos hp]
    ring
  · rw [extracted,if_neg h1,pcol_comp e (by omega),if_pos ⟨by omega,by omega⟩,
      pcol_comp ((e-1)/2) (by omega),col,if_neg h0,if_neg h1,if_neg hp]
    rw [show (e-1)/2-1=(e-3)/2 by omega]
    ring

noncomputable def pCoefficient (j : ℤ) (e : ℕ) : F :=
  if j=-1 ∨ j=-2 then if e=0 then 1 else 0
  else if j<0 then 0 else (pcol e).coeff j.toNat

theorem pCoefficient_pos (j e : ℕ) :
    pCoefficient (j:ℤ) e=(pcol e).coeff j := by simp [pCoefficient]

theorem pcol_small (j : ℕ) (hj : j<3) (e : ℕ) :
    (pcol e).coeff j=0 := by
  by_cases he : e=0
  · subst e; simp [pcol]
  · rw [pcol,if_neg he,coeff_X_pow_mul',if_neg (by omega)]

theorem pcol_three (e : ℕ) :
    (pcol e).coeff 3=if e=1 then 1 else 0 := by
  by_cases h0 : e=0
  · subst e; simp [pcol]
  by_cases h1 : e=1
  · subst e; simp [pcol_base,coeff_X_pow]
  have hh : 0<e-1 := by omega
  rw [pcol,if_neg h0,coeff_X_pow_mul',if_pos le_rfl,Nat.sub_self,if_neg h1,
    show e-1=(e-2)+1 by omega,pow_succ,coeff_mul]
  simp [coeff_X_pow_mul',B]

theorem pCoefficient_initial_neg (e : ℕ) :
    pCoefficient (-2) e=(if e=0 then 1 else 0) ∧
    pCoefficient (-1) e=(if e=0 then 1 else 0) := by simp [pCoefficient]

theorem pCoefficient_initial (e : ℕ) :
    pCoefficient 0 e=0 ∧ pCoefficient 1 e=0 ∧ pCoefficient 2 e=0 ∧
    pCoefficient 3 e=(if e=1 then 1 else 0) := by
  change pCoefficient ((0:ℕ):ℤ) e=0 ∧ pCoefficient ((1:ℕ):ℤ) e=0 ∧
    pCoefficient ((2:ℕ):ℤ) e=0 ∧ pCoefficient ((3:ℕ):ℤ) e=(if e=1 then 1 else 0)
  simp only [pCoefficient_pos]
  exact ⟨pcol_small 0 (by decide) e,pcol_small 1 (by decide) e,
    pcol_small 2 (by decide) e,pcol_three e⟩

noncomputable def oddColumns (e : ℕ) : F[X] :=
  X*(pcol e).comp (X^2) + (if e=1 then X^3 else 0)+
    (if 3≤e ∧ e%2=1 then
      (X^3+X^5)*(pcol ((e-1)/2)).comp (X^2) else 0)

noncomputable def evenColumns (e : ℕ) : F[X] :=
  (if e=1 then X^2 else 0)+
    (if 3≤e ∧ e%2=1 then X^4*(pcol ((e-1)/2)).comp (X^2) else 0)

theorem odd_even_assemble (e : ℕ) : oddColumns e+evenColumns e=col e := by
  rw [← extraction_eq]
  unfold oddColumns evenColumns extracted
  by_cases h : e=1 <;> by_cases hp : 3≤e ∧ e%2=1 <;> simp [h,hp,B] <;> ring

theorem comp_coeff_even (p : F[X]) (n : ℕ) :
    (p.comp (X^2)).coeff (2*n)=p.coeff n := by
  rw [← expand_eq_comp_X_pow,show 2*n=n*2 by omega,coeff_expand_mul (by decide : 0<2)]

theorem comp_coeff_odd (p : F[X]) (n : ℕ) :
    (p.comp (X^2)).coeff (2*n+1)=0 := by
  rw [← expand_eq_comp_X_pow,coeff_expand (by decide : 0<2),if_neg (by omega)]

theorem shift_comp_same_parity (p : F[X]) (k j : ℕ) (b : ℕ) (_hb : b≤1) :
    (X^(2*k+b)*p.comp (X^2)).coeff (2*j+b) =
      if k≤j then p.coeff (j-k) else 0 := by
  by_cases h : k≤j
  · rw [coeff_X_pow_mul',if_pos (by omega),if_pos h,show 2*j+b-(2*k+b)=2*(j-k) by omega,comp_coeff_even]
  · rw [coeff_X_pow_mul',if_neg (by omega),if_neg h]

theorem shift_comp_other_parity (p : F[X]) (k j b c : ℕ) (hb : b≤1) (hc : c≤1) (hne : b≠c) :
    (X^(2*k+b)*p.comp (X^2)).coeff (2*j+c)=0 := by
  rw [coeff_X_pow_mul']
  split
  · rename_i h
    have ho : 2*j+c-(2*k+b)=2*((2*j+c-(2*k+b))/2)+1 := by omega
    rw [ho,comp_coeff_odd]
  · rfl

theorem odd_even_coeff (e j : ℕ) :
    (oddColumns e).coeff (2*j+2)=0 ∧ (evenColumns e).coeff (2*j+1)=0 := by
  have hz : 2*j+2=2*(j+1)+0 := by omega
  have hX (p : F[X]) : (X*p.comp (X^2)).coeff (2*j+2)=0 := by
    rw [hz]
    simpa only [Nat.reduceMul,Nat.reduceAdd,pow_one] using
      shift_comp_other_parity p 0 (j+1) 1 0 (by decide) (by decide) (by decide)
  have h3 (p : F[X]) : (X^3*p.comp (X^2)).coeff (2*j+2)=0 := by
    rw [hz]
    exact shift_comp_other_parity p 1 (j+1) 1 0 (by decide) (by decide) (by decide)
  have h5 (p : F[X]) : (X^5*p.comp (X^2)).coeff (2*j+2)=0 := by
    rw [hz]
    exact shift_comp_other_parity p 2 (j+1) 1 0 (by decide) (by decide) (by decide)
  have h4 (p : F[X]) : (X^4*p.comp (X^2)).coeff (2*j+1)=0 :=
    shift_comp_other_parity p 2 j 0 1 (by decide) (by decide) (by decide)
  constructor
  · unfold oddColumns
    rw [coeff_add,coeff_add,hX,zero_add]
    split
    · rw [coeff_X_pow,if_neg (by omega),zero_add]
      split
      · rw [add_mul,coeff_add,h3,h5,zero_add]
      · simp
    · rw [coeff_zero,zero_add]
      split
      · rw [add_mul,coeff_add,h3,h5,zero_add]
      · simp
  · unfold evenColumns
    rw [coeff_add]
    split
    · rw [coeff_X_pow,if_neg (by omega),zero_add]
      split
      · exact h4 _
      · simp
    · rw [coeff_zero,zero_add]
      split
      · exact h4 _
      · simp

theorem pcoef_shift (e j k : ℕ) (he : 0<e) :
    pCoefficient ((j:ℤ)-(k:ℤ)) e= if k≤j then (pcol e).coeff (j-k) else 0 := by
  by_cases h : k≤j
  · have hh : ((j-k:ℕ):ℤ)=(j:ℤ)-(k:ℤ) := by omega
    rw [← hh,pCoefficient_pos,if_pos h]
  · rw [if_neg h]
    unfold pCoefficient
    split
    · simp [show e≠0 by omega]
    · rw [if_pos (by omega)]

theorem pcoef_zero_index (j : ℤ) :
    pCoefficient j 0=if j=-1 ∨ j=-2 then 1 else 0 := by
  unfold pCoefficient
  split
  · simp
  · split <;> simp [pcol]

theorem odd_row_exact (e j : ℕ) :
    (col e).coeff (2*j+1)=pCoefficient (j:ℤ) e +
      if e%2=1 then pCoefficient ((j:ℤ)-1) ((e-1)/2)+pCoefficient ((j:ℤ)-2) ((e-1)/2) else 0 := by
  rw [← odd_even_assemble,coeff_add,(odd_even_coeff e j).2,add_zero]
  unfold oddColumns
  rw [coeff_add,coeff_add,pCoefficient_pos]
  have hX : (X*(pcol e).comp (X^2)).coeff (2*j+1)=(pcol e).coeff j := by
    simpa only [Nat.reduceMul,Nat.reduceAdd,pow_one,zero_le,if_true,Nat.sub_zero] using
      shift_comp_same_parity (pcol e) 0 j 1 (by decide)
  rw [hX]
  by_cases h1 : e=1
  · subst e
    norm_num [coeff_X_pow,pcoef_zero_index]
    have h2 : (1+1:F)=0 := by decide
    by_cases hj0 : j=0
    · subst j; norm_num [h2]
    by_cases hj1 : j=1
    · subst j; norm_num
    have hh1 : (j:ℤ)-1≠-2 := by omega
    have hh2 : (j:ℤ)-2≠-1 := by omega
    simp [hj1,hh1,hh2,hj0]
  · rw [if_neg h1,coeff_zero,add_zero]
    by_cases hp : e%2=1
    · rw [if_pos hp,if_pos ⟨by omega,hp⟩,add_mul,coeff_add]
      have ha : (X^3*(pcol ((e-1)/2)).comp (X^2)).coeff (2*j+1) =
          if 1≤j then (pcol ((e-1)/2)).coeff (j-1) else 0 :=
        shift_comp_same_parity _ 1 j 1 (by decide)
      have hb : (X^5*(pcol ((e-1)/2)).comp (X^2)).coeff (2*j+1) =
          if 2≤j then (pcol ((e-1)/2)).coeff (j-2) else 0 :=
        shift_comp_same_parity _ 2 j 1 (by decide)
      rw [ha,hb]
      have hpos : 0<(e-1)/2 := by omega
      have hpa := pcoef_shift ((e-1)/2) j 1 hpos
      have hpb := pcoef_shift ((e-1)/2) j 2 hpos
      simp only [Nat.cast_one,Nat.cast_ofNat] at hpa hpb
      rw [hpa,hpb]
    · rw [if_neg hp,if_neg (by omega),coeff_zero]

theorem even_row_exact (e j : ℕ) :
    (col e).coeff (2*j+2)=
      if e%2=1 then pCoefficient ((j:ℤ)-1) ((e-1)/2) else 0 := by
  rw [← odd_even_assemble,coeff_add,(odd_even_coeff e j).1,zero_add]
  unfold evenColumns
  by_cases h1 : e=1
  · subst e
    norm_num [coeff_add,coeff_X_pow,pcoef_zero_index]
    by_cases hj : j=0
    · subst j; norm_num
    · have hh : (j:ℤ)-1≠-2 := by omega
      simp [hj,hh]
  · rw [if_neg h1,coeff_add,coeff_zero,zero_add]
    by_cases hp : e%2=1
    · rw [if_pos hp,if_pos ⟨by omega,hp⟩]
      have hshift : (X^4*(pcol ((e-1)/2)).comp (X^2)).coeff (2*j+2)=
          if 1≤j then (pcol ((e-1)/2)).coeff (j-1) else 0 := by
        rw [show 2*j+2=2*(j+1)+0 by omega]
        rw [shift_comp_same_parity _ 2 (j+1) 0 (by decide)]
        rw [show j+1-2=j-1 by omega]
        by_cases hh : 1≤j
        · rw [if_pos (by omega),if_pos hh]
        · rw [if_neg (by omega),if_neg hh]
      rw [hshift]
      have hpa := pcoef_shift ((e-1)/2) j 1 (by omega)
      simpa using hpa.symm
    · rw [if_neg hp,if_neg (by omega),coeff_zero]

noncomputable def coeffMatrix (D : ℕ) : Matrix (Fin (D+1)) (Fin (D+1)) F :=
  fun i e => (col e).coeff i

theorem finite_col_span (D : ℕ) :
    Submodule.span F (Set.range (coeffMatrix D).col) =
    Submodule.span F (Set.range (trunc D)) := by
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro _ ⟨e,rfl⟩
    exact Submodule.subset_span ⟨e.val,rfl⟩
  · rw [Submodule.span_le]
    rintro _ ⟨e,rfl⟩
    by_cases he : e<D+1
    · exact Submodule.subset_span ⟨⟨e,he⟩,rfl⟩
    · have hn : e ∉ active D := by
        intro hh
        have hh' := mem_active.mp hh
        have := exponent_le_lead e hh'.1
        omega
      rw [inactive_zero D e hn]
      exact Submodule.zero_mem _

theorem finite_matrix_rank (D : ℕ) : (coeffMatrix D).rank=(active D).card := by
  rw [Matrix.rank_eq_finrank_span_cols,finite_col_span,rank_formula]

theorem finite_row_rank (D : ℕ) :
    Module.finrank F ↥(Submodule.span F (Set.range (coeffMatrix D).row))=(active D).card := by
  have h := Matrix.rank_eq_finrank_span_cols (coeffMatrix D).transpose
  rw [Matrix.rank_transpose,finite_matrix_rank] at h
  exact h.symm

theorem finite_row_rank8 (q : ℕ) (hq : 1≤q) :
    Module.finrank F ↥(Submodule.span F (Set.range (coeffMatrix (8*q)).row))=3*q-2 := by
  rw [finite_row_rank,rank_count8 q hq]

theorem lead_profile (d : ℕ) :
    (∃ e, 0<e ∧ lead e=d) ↔ d=2 ∨ ∃ q, 1≤q ∧ (d=8*q+1 ∨ d=8*q+3 ∨ d=8*q+5) := by
  constructor
  · rintro ⟨e,he,rfl⟩
    by_cases h : e=1
    · left; simp [lead,h]
    right
    by_cases hp : e%2=0
    · refine ⟨e/2,by omega,Or.inr (Or.inl ?_)⟩
      simp [lead,h,hp]; omega
    · by_cases hm : e%4=1
      · refine ⟨e/4,by omega,Or.inr (Or.inr ?_)⟩
        simp [lead,h,hp]; omega
      · refine ⟨(e+1)/4,by omega,Or.inl ?_⟩
        simp [lead,h,hp]; omega
  · rintro (rfl|⟨q,hq,h⟩)
    · exact ⟨1,by decide,by decide⟩
    rcases h with rfl|rfl|rfl
    · refine ⟨4*q-1,by omega,?_⟩
      have h : 4*q-1≠1 := by omega
      have hp : (4*q-1)%2≠0 := by omega
      simp [lead,h,hp]; omega
    · refine ⟨2*q,by omega,?_⟩
      have h : 2*q≠1 := by omega
      have hp : (2*q)%2=0 := by omega
      simp [lead,h,hp]; omega
    · refine ⟨4*q+1,by omega,?_⟩
      have h : 4*q+1≠1 := by omega
      have hp : (4*q+1)%2≠0 := by omega
      simp [lead,hp,show q≠0 by omega]; omega

#print axioms B_zero
#print axioms Bpow_zero
#print axioms shift_zero
#print axioms shift_lead
#print axioms A_pow
#print axioms term_one
#print axioms term_two
#print axioms lead_even
#print axioms odd_terms
#print axioms col_first_nonzero
#print axioms col_before_zero
#print axioms lead_inj
#print axioms exponent_le_lead
#print axioms mem_active
#print axioms inactive_zero
#print axioms active_independent
#print axioms full_span_eq
#print axioms rank_formula
#print axioms index8_mem
#print axioms index8_inj
#print axioms index8_surj
#print axioms rank_count8
#print axioms rank8
#print axioms pcol_succ
#print axioms pcol_base
#print axioms B_comp_sq
#print axioms pcol_comp
#print axioms pcol_recurrence
#print axioms extraction_eq
#print axioms pCoefficient_pos
#print axioms pcol_small
#print axioms pcol_three
#print axioms pCoefficient_initial_neg
#print axioms pCoefficient_initial
#print axioms odd_even_assemble
#print axioms comp_coeff_even
#print axioms comp_coeff_odd
#print axioms shift_comp_same_parity
#print axioms shift_comp_other_parity
#print axioms odd_even_coeff
#print axioms pcoef_shift
#print axioms pcoef_zero_index
#print axioms odd_row_exact
#print axioms even_row_exact
#print axioms finite_col_span
#print axioms finite_matrix_rank
#print axioms finite_row_rank
#print axioms finite_row_rank8
#print axioms lead_profile
end SternColumns
