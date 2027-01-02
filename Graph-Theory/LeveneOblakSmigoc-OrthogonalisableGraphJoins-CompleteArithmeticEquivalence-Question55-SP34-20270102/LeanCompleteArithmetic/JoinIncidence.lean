import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Rat.Lemmas
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Push
import Mathlib.Tactic.Positivity

namespace JoinIncidence
open Finset
open scoped BigOperators
noncomputable section
open Classical

def colSum {R I : Type} [Fintype R] [DecidableEq I] (V : R→Finset I) (i : I) : ℕ :=
    ∑r,if i∈V r then 1 else 0

def Interior {k l : ℕ} (a : Fin k→ℕ) (b : Fin l→ℕ) : Prop :=
    ∃N : ℕ, ∃V : Fin N→Finset (Fin k), ∃W : Fin N→Finset (Fin l),
      (∀i,colSum V i=a i) ∧ (∀j,colSum W j=b j) ∧
      (∀r,(V r).card=(W r).card) ∧ (∀i j,∃r,i∈V r ∧ j∈W r)

def Compatible {k l : ℕ} (a : Fin k→ℕ) (b : Fin l→ℕ) : Prop :=
    ∃a' : Fin k→ℕ, ∃b' : Fin l→ℕ,
      (∀i,0<a' i ∧ a' i≤a i ∧ a i≤a' i+2) ∧
      (∀j,0<b' j ∧ b' j≤b j ∧ b j≤b' j+2) ∧ Interior a' b'

theorem colSum_eq_filter {R I : Type} [Fintype R] [DecidableEq I] (V : R→Finset I) (i : I) :
    colSum V i=(univ.filter (fun r=>i∈V r)).card := by
  unfold colSum
  rw [Finset.sum_boole]
  rfl

theorem colSum_total {R I : Type} [Fintype R] [Fintype I] [DecidableEq I] (V : R→Finset I) :
    (∑i,colSum V i)=∑r,(V r).card := by
  unfold colSum
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro r hr
  rw [Finset.sum_boole]
  simp

theorem interior_of_rows {R : Type} [Fintype R] {k l : ℕ} (a : Fin k→ℕ) (b : Fin l→ℕ)
    (V : R→Finset (Fin k)) (W : R→Finset (Fin l))
    (ha:∀i,colSum V i=a i) (hb:∀j,colSum W j=b j)
    (he:∀r,(V r).card=(W r).card) (hc:∀i j,∃r,i∈V r ∧ j∈W r) :
    Interior a b := by
  let e:=Fintype.equivFin R
  refine ⟨Fintype.card R,V∘e.symm,W∘e.symm,?_,?_,?_,?_⟩
  · intro i
    unfold colSum at *
    rw [←ha i]
    exact Fintype.sum_equiv e.symm _ _ (fun _=>rfl)
  · intro j
    unfold colSum at *
    rw [←hb j]
    exact Fintype.sum_equiv e.symm _ _ (fun _=>rfl)
  · intro r
    exact he (e.symm r)
  · intro i j
    obtain ⟨r,hr⟩ := hc i j
    exact ⟨e r,by simpa [Function.comp_def] using hr⟩

theorem equal_totals {k l : ℕ} {a : Fin k→ℕ} {b : Fin l→ℕ} (h:Interior a b) :
    (∑i,a i)=∑j,b j := by
  obtain ⟨N,V,W,ha,hb,he,hc⟩ := h
  rw [←Finset.sum_congr rfl (fun i _=>ha i),←Finset.sum_congr rfl (fun j _=>hb j),colSum_total,colSum_total]
  exact Finset.sum_congr rfl (fun r _=>he r)

theorem row_cover_bound {R J : Type} [Fintype R] [Fintype J] [DecidableEq J]
    (T : Finset R) (U : R→Finset J) (S : Finset J)
    (hc:∀j∈S,∃r∈T,j∈U r) :
    S.card≤∑r∈T,(U r).card := by
  calc
    S.card=∑j∈S,1 := by simp
    _ ≤ ∑j∈S,∑r∈T,if j∈U r then 1 else 0 := by
      apply Finset.sum_le_sum
      intro j hj
      obtain ⟨r,hr,hjr⟩ := hc j hj
      have h := Finset.single_le_sum (f:=fun r=>if j∈U r then (1:ℕ) else 0) (fun _ _=>Nat.zero_le _) hr
      simpa [hjr] using h
    _ = ∑r∈T,∑j∈S,if j∈U r then 1 else 0 := Finset.sum_comm
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro r hr
      rw [Finset.sum_boole]
      exact Finset.card_le_card (fun j hj=>(Finset.mem_filter.mp hj).2)

theorem left_column_lower {k l N : ℕ} (V : Fin N→Finset (Fin k)) (W : Fin N→Finset (Fin l))
    (he:∀r,(V r).card=(W r).card) (hc:∀i j,∃r,i∈V r ∧ j∈W r) (i : Fin k) :
    l≤k*colSum V i := by
  let T:=univ.filter (fun r=>i∈V r)
  have h := row_cover_bound T W univ (by
    intro j hj
    obtain ⟨r,hi,hj'⟩ := hc i j
    exact ⟨r,by simp [T,hi],hj'⟩)
  have hsum : (∑r∈T,(W r).card)≤∑r∈T,k := by
    apply Finset.sum_le_sum
    intro r hr
    rw [←he r]
    simpa using Finset.card_le_univ (V r)
  have hh := h.trans hsum
  simpa [T,←colSum_eq_filter,mul_comm] using hh

end
end JoinIncidence

#print axioms JoinIncidence.colSum_eq_filter
#print axioms JoinIncidence.colSum_total
#print axioms JoinIncidence.interior_of_rows
#print axioms JoinIncidence.equal_totals
#print axioms JoinIncidence.row_cover_bound
#print axioms JoinIncidence.left_column_lower


namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

abbrev Tokens {I : Type} (u : I→ℕ) := Σi,Fin (u i)

theorem token_count {I : Type} [Fintype I] (u : I→ℕ) : Fintype.card (Tokens u)=∑i,u i := by
  simp [Tokens,Fintype.card_sigma]

theorem token_column {I : Type} [Fintype I] (u : I→ℕ) (i : I) :
    (∑t:Tokens u, if t.1=i then 1 else 0)=u i := by
  rw [Fintype.sum_sigma]
  calc
    _ = ∑x,if x=i then u x else 0 := by
      apply Finset.sum_congr rfl
      intro x hx
      by_cases hh:x=i <;> simp [hh]
    _ = u i := by simp

theorem interior_extend {k l : ℕ} {a : Fin k→ℕ} {b : Fin l→ℕ}
    (u : Fin k→ℕ) (v : Fin l→ℕ) (h:Interior a b)
    (ht:(∑i,u i)=∑j,v j) :
    Interior (fun i=>a i+u i) (fun j=>b j+v j) := by
  obtain ⟨N,V,W,ha,hb,he,hc⟩ := h
  let e : Tokens u ≃ Tokens v := Fintype.equivOfCardEq (by rw [token_count,token_count,ht])
  let V' : Sum (Fin N) (Tokens u)→Finset (Fin k) := Sum.elim V (fun t=>{t.1})
  let W' : Sum (Fin N) (Tokens u)→Finset (Fin l) := Sum.elim W (fun t=>{(e t).1})
  apply interior_of_rows _ _ V' W'
  · intro i
    unfold colSum
    rw [Fintype.sum_sum_type]
    change colSum V i + (∑ t:Tokens u, if i∈({t.1}:Finset (Fin k)) then 1 else 0)=a i+u i
    rw [ha i]
    congr 1
    simpa [Finset.mem_singleton,eq_comm] using token_column u i
  · intro j
    unfold colSum
    rw [Fintype.sum_sum_type]
    change colSum W j + (∑ t:Tokens u, if j∈({(e t).1}:Finset (Fin l)) then 1 else 0)=b j+v j
    rw [hb j]
    congr 1
    calc
      _ = ∑t:Tokens v,if j∈({t.1}:Finset (Fin l)) then 1 else 0 := Fintype.sum_equiv e _ _ (fun _=>rfl)
      _ = _ := by simpa [Finset.mem_singleton,eq_comm] using token_column v j
  · intro r
    cases r with
    | inl x => exact he x
    | inr t => simp [V',W']
  · intro i j
    obtain ⟨r,hr⟩ := hc i j
    exact ⟨Sum.inl r,hr⟩

def tokenRows {I R : Type} [Fintype I] [DecidableEq I] [DecidableEq R]
    (b : I→ℕ) (f : Tokens b→R) (r : R) : Finset I :=
  univ.filter (fun j=>∃t:Fin (b j),f ⟨j,t⟩=r)

theorem tokenRows_col {I R : Type} [Fintype I] [Fintype R] [DecidableEq I] [DecidableEq R]
    (b : I→ℕ) (f : Tokens b→R)
    (hin:∀j,Function.Injective (fun t:Fin (b j)=>f ⟨j,t⟩)) (j : I) :
    colSum (tokenRows b f) j=b j := by
  rw [colSum_eq_filter]
  have he : univ.filter (fun r=>j∈tokenRows b f r)=univ.image (fun t:Fin (b j)=>f ⟨j,t⟩) := by
    ext r
    simp [tokenRows]
  rw [he,Finset.card_image_of_injective _ (hin j)]
  simp

theorem tokenRows_row {I R : Type} [Fintype I] [Fintype R] [DecidableEq I] [DecidableEq R]
    (b : I→ℕ) (f : Tokens b→R)
    (hin:∀j,Function.Injective (fun t:Fin (b j)=>f ⟨j,t⟩)) (r : R) :
    (tokenRows b f r).card=(univ.filter (fun t:Tokens b=>f t=r)).card := by
  have he : tokenRows b f r = (univ.filter (fun t:Tokens b=>f t=r)).image Sigma.fst := by
    ext j
    simp only [tokenRows,mem_filter,mem_univ,true_and,mem_image,Sigma.exists]
    constructor
    · rintro ⟨t,ht⟩
      exact ⟨j,t,ht,rfl⟩
    · rintro ⟨x,t,ht,hx⟩
      subst x
      exact ⟨t,ht⟩
  rw [he]
  apply Finset.card_image_of_injOn
  intro x hx y hy hxy
  have hx' := (Finset.mem_filter.mp hx).2
  have hy' := (Finset.mem_filter.mp hy).2
  obtain ⟨i,t⟩:=x
  obtain ⟨j,s⟩:=y
  dsimp at hxy
  subst j
  have h := hin i (hx'.trans hy'.symm)
  exact congrArg (Sigma.mk i) h

end
end JoinIncidence

#print axioms JoinIncidence.token_count
#print axioms JoinIncidence.token_column
#print axioms JoinIncidence.interior_extend
#print axioms JoinIncidence.tokenRows_col
#print axioms JoinIncidence.tokenRows_row

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

def prefixSum {l : ℕ} (b : Fin l→ℕ) (j : Fin l) : ℕ := ∑i∈univ.filter (·<j),b i

theorem prefix_step {l : ℕ} (b : Fin l→ℕ) {i j : Fin l} (h:i<j) :
    prefixSum b i+b i≤prefixSum b j := by
  unfold prefixSum
  have hn : i∉univ.filter (·<i) := by simp
  have hs : insert i (univ.filter (·<i))⊆univ.filter (·<j) := by
    intro x hx
    simp only [mem_insert,mem_filter,mem_univ,true_and] at hx ⊢
    exact hx.elim (fun hh=>hh.symm ▸ h) (fun hh=>hh.trans h)
  have hh := Finset.sum_le_sum_of_subset_of_nonneg hs (f:=b) (fun _ _ _=>Nat.zero_le _)
  rw [Finset.sum_insert hn] at hh
  omega

theorem prefix_bound {l : ℕ} (b : Fin l→ℕ) (i : Fin l) :
    prefixSum b i+b i≤∑j,b j := by
  unfold prefixSum
  have hn : i∉univ.filter (·<i) := by simp
  have hs : insert i (univ.filter (·<i))⊆univ := Finset.subset_univ _
  have hh := Finset.sum_le_sum_of_subset_of_nonneg hs (f:=b) (fun _ _ _=>Nat.zero_le _)
  rw [Finset.sum_insert hn] at hh
  omega

def linearPos {l k ψ : ℕ} (b : Fin l→ℕ) (h:(∑j,b j)=k*ψ) (t : Tokens b) : Fin (k*ψ) :=
  ⟨prefixSum b t.1+t.2.val,by
    have hh:=prefix_bound b t.1
    have ht:=t.2.isLt
    rw [h] at hh
    omega⟩

theorem linearPos_injective {l k ψ : ℕ} (b : Fin l→ℕ) (h:(∑j,b j)=k*ψ) :
    Function.Injective (linearPos b h) := by
  intro x y he
  obtain ⟨i,t⟩:=x
  obtain ⟨j,s⟩:=y
  have hval := congrArg Fin.val he
  change prefixSum b i+t.val=prefixSum b j+s.val at hval
  have hij:i=j := by
    by_contra hh
    rcases lt_or_gt_of_ne hh with hh|hh
    · have hstep:=prefix_step b hh
      have ht:=t.isLt
      omega
    · have hstep:=prefix_step b hh
      have hs:=s.isLt
      omega
  subst j
  have hts : t=s := Fin.ext (by omega)
  exact congrArg (Sigma.mk i) hts

def linearEquiv {l k ψ : ℕ} (b : Fin l→ℕ) (h:(∑j,b j)=k*ψ) :
    Tokens b ≃ Fin (k*ψ) :=
  Equiv.ofBijective (linearPos b h) ((Fintype.bijective_iff_injective_and_card _).2
    ⟨linearPos_injective b h,by rw [token_count,h,Fintype.card_fin]⟩)

theorem product_fiber_card {T : Type} [Fintype T] {k ψ : ℕ}
    (g : T ≃ Fin k×Fin ψ) (r : Fin ψ) :
    (univ.filter (fun t:T=>(g t).2=r)).card=k := by
  let e : {t:T // (g t).2=r} ≃ Fin k :=
    { toFun := fun t => (g t.val).1
      invFun := fun i => ⟨g.symm (i,r),by simp⟩
      left_inv := by
        intro t
        apply Subtype.ext
        apply g.injective
        simp only [Equiv.apply_symm_apply]
        exact Prod.ext rfl t.property.symm
      right_inv := by intro i; simp }
  have hh := Fintype.card_congr e
  rw [Fintype.card_subtype,Fintype.card_fin] at hh
  exact hh

theorem cyclic_core {k l ψ : ℕ} (_hψ:0<ψ) (b : Fin l→ℕ) (hb:∀j,0<b j)
    (hsize:∀j,b j≤ψ) (hsum:(∑j,b j)=k*ψ) :
    Interior (fun _ : Fin k=>ψ) b := by
  let e:=linearEquiv b hsum
  let g:Tokens b≃Fin k×Fin ψ:=e.trans finProdFinEquiv.symm
  let f : Tokens b→Fin ψ:=fun t=>(g t).2
  have hf (t : Tokens b) : (f t).val=(prefixSum b t.1+t.2.val)%ψ := rfl
  have hin : ∀j,Function.Injective (fun t:Fin (b j)=>f ⟨j,t⟩) := by
    intro j t s he
    have hmod := congrArg Fin.val he
    rw [hf,hf] at hmod
    have heq : Nat.ModEq ψ (prefixSum b j+t.val) (prefixSum b j+s.val) := hmod
    have ht := Nat.ModEq.add_left_cancel' (prefixSum b j) heq
    change t.val%ψ=s.val%ψ at ht
    rw [Nat.mod_eq_of_lt (t.isLt.trans_le (hsize j)),Nat.mod_eq_of_lt (s.isLt.trans_le (hsize j))] at ht
    exact Fin.ext ht
  let V : Fin ψ→Finset (Fin k) := fun _=>univ
  let W : Fin ψ→Finset (Fin l) := tokenRows b f
  apply interior_of_rows _ _ V W
  · intro i
    simp [V,colSum]
  · exact tokenRows_col b f hin
  · intro r
    change (univ:Finset (Fin k)).card=(tokenRows b f r).card
    rw [tokenRows_row b f hin,product_fiber_card g r]
    simp
  · intro i j
    let t : Fin (b j):=⟨0,hb j⟩
    refine ⟨f ⟨j,t⟩,by simp [V],?_⟩
    simp only [W,tokenRows,mem_filter,mem_univ,true_and]
    exact ⟨t,rfl⟩

end
end JoinIncidence

#print axioms JoinIncidence.prefix_step
#print axioms JoinIncidence.prefix_bound
#print axioms JoinIncidence.linearPos_injective
#print axioms JoinIncidence.product_fiber_card
#print axioms JoinIncidence.cyclic_core

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

theorem partition_rows {R I : Type} [Fintype R] [Fintype I] [DecidableEq I]
    (w : R→ℕ) (ht:(∑r,w r)=Fintype.card I) :
    ∃V : R→Finset I,(∀r,(V r).card=w r) ∧ (∀i,colSum V i=1) := by
  let e : Tokens w ≃ I := Fintype.equivOfCardEq (by rw [token_count,ht])
  let V : R→Finset I := fun r=>univ.image (fun t:Fin (w r)=>e ⟨r,t⟩)
  refine ⟨V,?_,?_⟩
  · intro r
    unfold V
    rw [Finset.card_image_of_injective]
    · simp
    · intro a b hab
      have he:=e.injective hab
      exact eq_of_heq (Sigma.mk.inj_iff.mp he).2
  · intro i
    have hm (r:R) : i∈V r ↔ (e.symm i).1=r := by
      unfold V
      simp only [mem_image,mem_univ,true_and]
      constructor
      · rintro ⟨t,ht⟩
        have h : (⟨r,t⟩:Tokens w)=e.symm i := e.apply_eq_iff_eq_symm_apply.mp ht
        exact congrArg Sigma.fst h.symm
      · intro h
        rcases he : e.symm i with ⟨r',t⟩
        rw [he] at h
        dsimp at h
        subst r'
        exact ⟨t,by rw [←he]; simp⟩
    rw [colSum_eq_filter]
    have hs : univ.filter (fun r=>i∈V r)={(e.symm i).1} := by
      ext r
      simp [hm,eq_comm]
    rw [hs]
    simp

theorem fin_prefix_card (B n : ℕ) (hn:n≤B) :
    (univ.filter (fun r : Fin B=>r.val<n)).card=n := by
  let e : {r:Fin B // r.val<n} ≃ Fin n :=
    { toFun := fun r=>⟨r.val.val,r.property⟩
      invFun := fun t=>⟨⟨t.val,t.isLt.trans_le hn⟩,t.isLt⟩
      left_inv := by intro r; apply Subtype.ext; apply Fin.ext; rfl
      right_inv := by intro t; apply Fin.ext; rfl }
  have h:=Fintype.card_congr e
  rwa [Fintype.card_subtype,Fintype.card_fin] at h

theorem delete_one_card (l : ℕ) (j0 : Fin l) : Fintype.card {j : Fin l // j≠j0}=l-1 := by
  rw [Fintype.card_subtype]
  have he : univ.filter (fun j : Fin l=>j≠j0)=univ.erase j0 := by ext j; simp
  rw [he,Finset.card_erase_of_mem (Finset.mem_univ j0)]
  simp

end
end JoinIncidence

#print axioms JoinIncidence.partition_rows
#print axioms JoinIncidence.fin_prefix_card
#print axioms JoinIncidence.delete_one_card

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

theorem singleton_forces_full {k l N : ℕ} (V : Fin N→Finset (Fin k)) (W : Fin N→Finset (Fin l))
    (hc:∀i j,∃r,i∈V r ∧ j∈W r) (j : Fin l) (hj:colSum W j=1) :
    ∃r,V r=univ ∧ j∈W r := by
  rw [colSum_eq_filter] at hj
  obtain ⟨r,hr⟩ := Finset.card_eq_one.mp hj
  have hjr : j∈W r := by
    have hm : r∈univ.filter (fun t=>j∈W t) := by rw [hr]; simp
    exact (Finset.mem_filter.mp hm).2
  refine ⟨r,?_,hjr⟩
  ext i
  simp only [mem_univ,iff_true]
  obtain ⟨r',hi,hj'⟩ := hc i j
  have hm : r'∈univ.filter (fun t=>j∈W t) := by simp [hj']
  rw [hr,Finset.mem_singleton] at hm
  simpa [hm] using hi

def coreRight {l : ℕ} (j0 : Fin l) (d : ℕ) : Fin l→ℕ := fun j=>if j=j0 then d+1 else 1

theorem coreRight_total {l : ℕ} (j0 : Fin l) (d : ℕ) : (∑j,coreRight j0 d j)=l+d := by
  have he : coreRight j0 d = fun j=>1+(if j=j0 then d else 0) := by
    funext j
    unfold coreRight
    split <;> omega
  rw [he,Finset.sum_add_distrib]
  simp

theorem negative_core {k l ψ d : ℕ} (hk:0<k) (hψ:0<ψ) (hl:(ψ-1)*k<l-1) (hd:ψ≤d)
    (j0 : Fin l) : ¬Interior (fun _ : Fin k=>ψ) (coreRight j0 d) := by
  intro h
  obtain ⟨N,V,W,ha,hb,he,hc⟩ := h
  let T:=univ.filter (fun r=>V r=univ)
  let S:=univ.erase j0
  have hs : S.card=l-1 := by simp [S,Finset.card_erase_of_mem]
  have hcover : S.card≤∑r∈T,(W r).card := by
    apply row_cover_bound
    intro j hj
    have hj0 : j≠j0 := (Finset.mem_erase.mp hj).1
    have hcol : colSum W j=1 := by rw [hb]; simp [coreRight,hj0]
    obtain ⟨r,hfull,hjr⟩:=singleton_forces_full V W hc j hcol
    exact ⟨r,by simp [T,hfull],hjr⟩
  have hsum : (∑r∈T,(W r).card)=T.card*k := by
    calc
      _ = ∑r∈T,k := by
        apply Finset.sum_congr rfl
        intro r hr
        have hfull:V r=univ := (Finset.mem_filter.mp hr).2
        rw [←he r,hfull]
        simp
      _ = _ := by simp
  have hTbig : ψ≤T.card := by
    by_contra hn
    push Not at hn
    have hle : T.card*k≤(ψ-1)*k := Nat.mul_le_mul_right k (by omega)
    rw [hs,hsum] at hcover
    omega
  have hsub (i : Fin k) : T⊆univ.filter (fun r=>i∈V r) := by
    intro r hr
    have hf:V r=univ := (Finset.mem_filter.mp hr).2
    simp [hf]
  have hTexact (i : Fin k) : T=univ.filter (fun r=>i∈V r) := by
    apply Finset.eq_of_subset_of_card_le (hsub i)
    rw [←colSum_eq_filter,ha]
    exact hTbig
  have hsubset : univ.filter (fun r=>j0∈W r)⊆T := by
    intro r hr
    have hj : j0∈W r := (Finset.mem_filter.mp hr).2
    have hv : 0<(V r).card := by rw [he r]; exact Finset.card_pos.mpr ⟨j0,hj⟩
    obtain ⟨i,hi⟩:=Finset.card_pos.mp hv
    rw [hTexact i]
    simp [hi]
  let i0:Fin k:=⟨0,hk⟩
  have hTsmall : T.card≤ψ := by
    have hh:=Finset.card_le_card (hsub i0)
    rwa [←colSum_eq_filter,ha] at hh
  have hbad:=Finset.card_le_card hsubset
  rw [←colSum_eq_filter,hb] at hbad
  simp [coreRight] at hbad
  omega

end
end JoinIncidence

#print axioms JoinIncidence.singleton_forces_full
#print axioms JoinIncidence.coreRight_total
#print axioms JoinIncidence.negative_core

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

theorem exceptional_core {k l ψ : ℕ} (hψ:0<ψ) (b : Fin l→ℕ)
    (hb:∀j,0<b j) (hsum:(∑j,b j)=k*ψ)
    (hcount:l-1=(ψ-1)*k)
    (j0 : Fin l) (hmax:∀j,b j≤b j0) :
    Interior (fun _ : Fin k=>ψ) b := by
  let J:={j:Fin l // j≠j0}
  have hcard : Fintype.card J=l-1 := delete_one_card l j0
  have holdSum : (∑ _ : Fin (ψ-1),k)=Fintype.card J := by simp [hcard,hcount]
  obtain ⟨U,hUrow,hUcol⟩:=partition_rows (I:=J) (fun _ : Fin (ψ-1)=>k) holdSum
  let oldW : Fin (ψ-1)→Finset (Fin l) := fun r=>(U r).map ⟨Subtype.val,Subtype.val_injective⟩
  let oldV : Fin (ψ-1)→Finset (Fin k) := fun _=>univ
  have holdRow (r : Fin (ψ-1)) : (oldW r).card=k := by simpa [oldW] using hUrow r
  have holdZero (r : Fin (ψ-1)) : j0∉oldW r := by
    intro h
    obtain ⟨j,hj,he⟩:=Finset.mem_map.mp h
    exact j.property he
  have holdMem (r : Fin (ψ-1)) (j : Fin l) (hj:j≠j0) :
      j∈oldW r ↔ (⟨j,hj⟩:J)∈U r := by
    constructor
    · intro h
      obtain ⟨z,hz,he⟩:=Finset.mem_map.mp h
      have he' : z=⟨j,hj⟩ := Subtype.ext he
      rwa [←he']
    · intro h
      exact Finset.mem_map.mpr ⟨⟨j,hj⟩,h,rfl⟩
  have holdCol (j : Fin l) : colSum oldW j=(if j=j0 then 0 else 1) := by
    by_cases hj:j=j0
    · subst j
      simp [colSum,holdZero]
    · rw [if_neg hj]
      unfold colSum at *
      simpa only [holdMem _ j hj] using hUcol ⟨j,hj⟩
  let B:=b j0
  let newW : Fin B→Finset (Fin l) := fun r=>univ.filter (fun j=>j=j0 ∨ r.val<b j-1)
  have hnewCol (j : Fin l) : colSum newW j=(if j=j0 then b j else b j-1) := by
    by_cases hj:j=j0
    · subst j
      simp [colSum,newW,B]
    · rw [if_neg hj,colSum_eq_filter]
      have he : univ.filter (fun r=>j∈newW r)=univ.filter (fun r:Fin B=>r.val<b j-1) := by
        ext r
        simp [newW,hj]
      rw [he,fin_prefix_card B (b j-1) (by have hh:=hmax j; dsimp [B]; omega)]
  have hcolAdd (j : Fin l) : colSum oldW j+colSum newW j=b j := by
    rw [holdCol,hnewCol]
    by_cases hj:j=j0
    · simp [hj]
    · have hp:=hb j
      simp [hj]
      omega
  have hnewSum : (∑r,(newW r).card)=k := by
    have ht : (∑r,(oldW r).card)+(∑r,(newW r).card)=k*ψ := by
      rw [←colSum_total,←colSum_total,←Finset.sum_add_distrib]
      simpa only [hcolAdd] using hsum
    have hold : (∑r,(oldW r).card)=(ψ-1)*k := by simp [holdRow]
    rw [hold] at ht
    have hh:(ψ-1)*k+k=k*ψ := by
      have h:=Nat.sub_add_cancel (show 1≤ψ by omega)
      nlinarith
    omega
  obtain ⟨newV,hnewRow,hnewVcol⟩:=partition_rows (I:=Fin k) (fun r:Fin B=>(newW r).card) (by simpa using hnewSum)
  let V : Sum (Fin (ψ-1)) (Fin B)→Finset (Fin k):=Sum.elim oldV newV
  let W : Sum (Fin (ψ-1)) (Fin B)→Finset (Fin l):=Sum.elim oldW newW
  apply interior_of_rows _ _ V W
  · intro i
    unfold colSum
    rw [Fintype.sum_sum_type]
    change colSum oldV i+colSum newV i=ψ
    rw [hnewVcol]
    have hh : colSum oldV i=ψ-1 := by simp [colSum,oldV]
    omega
  · intro j
    unfold colSum
    rw [Fintype.sum_sum_type]
    exact hcolAdd j
  · intro r
    cases r with
    | inl t => simpa [V,W,oldV] using (holdRow t).symm
    | inr t => exact hnewRow t
  · intro i j
    by_cases hj:j=j0
    · subst j
      have hh:=hnewVcol i
      rw [colSum_eq_filter] at hh
      obtain ⟨r,hr⟩:=Finset.card_pos.mp (show 0<(univ.filter (fun r=>i∈newV r)).card by omega)
      exact ⟨Sum.inr r,(Finset.mem_filter.mp hr).2,by simp [W,newW]⟩
    · have hh:=holdCol j
      rw [if_neg hj,colSum_eq_filter] at hh
      obtain ⟨r,hr⟩:=Finset.card_pos.mp (show 0<(univ.filter (fun r=>j∈oldW r)).card by omega)
      exact ⟨Sum.inl r,by simp [V,oldV],(Finset.mem_filter.mp hr).2⟩

end
end JoinIncidence

#print axioms JoinIncidence.exceptional_core

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

theorem allocate {I : Type} [DecidableEq I] (s : Finset I) (c : I→ℕ) (T : ℕ)
    (h:T≤∑i∈s,c i) :
    ∃f : I→ℕ,(∀i,f i≤c i) ∧ (∑i∈s,f i)=T := by
  induction s using Finset.induction_on generalizing T with
  | empty =>
    have hT:T=0 := by simpa using h
    exact ⟨fun _=>0,fun i=>Nat.zero_le _,by simp [hT]⟩
  | @insert a s hn ih =>
    rw [Finset.sum_insert hn] at h
    let x:=min (c a) T
    have hx : T-x≤∑i∈s,c i := by dsimp [x]; omega
    obtain ⟨f,hf,ht⟩:=ih (T-x) hx
    let g : I→ℕ:=fun i=>if i=a then x else f i
    refine ⟨g,?_,?_⟩
    · intro i
      by_cases hi:i=a
      · subst i
        simp [g,x]
      · simp [g,hi,hf i]
    · rw [Finset.sum_insert hn]
      have he : (∑i∈s,g i)=∑i∈s,f i := by
        apply Finset.sum_congr rfl
        intro i hi
        have hh:i≠a:=fun he=>hn (he▸hi)
        simp [g,hh]
      rw [he,ht]
      simp [g,x]

def starCount {I : Type} [Fintype I] (a : I→ℕ) (t : ℕ) : ℕ :=
  (univ.filter (fun i=>t≤a i)).card

theorem cap_sum {I : Type} [Fintype I] (a : I→ℕ) (t : ℕ) :
    (∑ i,min 2 (a i-t))=starCount a (t+1)+starCount a (t+2) := by
  have h1 : (∑i,if t+1≤a i then (1:ℕ) else 0)=starCount a (t+1) := by simp [starCount]
  have h2 : (∑i,if t+2≤a i then (1:ℕ) else 0)=starCount a (t+2) := by simp [starCount]
  rw [←h1,←h2,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  split <;> split <;> omega

def BasicTests {k l : ℕ} (ψ : ℕ) (a : Fin k→ℕ) (b : Fin l→ℕ) : Prop :=
    (∀i,ψ≤a i) ∧ (∀j,1≤b j) ∧
    (∑j,b j)≤(∑i,a i)+starCount b 2+starCount b 3 ∧
    (∑i,a i)≤(∑j,b j)+starCount a (ψ+1)+starCount a (ψ+2)

def singletonCount {I : Type} [Fintype I] (b : I→ℕ) : ℕ :=
    (univ.filter (fun j=>b j=1)).card

def FullTests {k l : ℕ} (ψ : ℕ) (a : Fin k→ℕ) (b : Fin l→ℕ) : Prop :=
    BasicTests ψ a b ∧ (k<l→(singletonCount b:ℚ)≤max (((ψ:ℚ)-1)*k) ((ψ:ℚ)/((ψ:ℚ)-1)*(l-k:ℕ)))

theorem reduce_equal_totals {k l ψ : ℕ} (a : Fin k→ℕ) (b : Fin l→ℕ) (h:BasicTests ψ a b) :
    ∃a' : Fin k→ℕ, ∃b' : Fin l→ℕ,
      (∀i,ψ≤a' i ∧ a' i≤a i ∧ a i≤a' i+2) ∧
      (∀j,1≤b' j ∧ b' j≤b j ∧ b j≤b' j+2) ∧ (∑i,a' i)=∑j,b' j := by
  obtain ⟨ha,hb,hBL,hAL⟩:=h
  by_cases hle:(∑j,b j)≤∑i,a i
  · have hc := cap_sum a ψ
    have hneed:(∑i,a i)-(∑j,b j)≤∑i,min 2 (a i-ψ) := by omega
    obtain ⟨δ,hδ,ht⟩:=allocate univ (fun i=>min 2 (a i-ψ)) _ hneed
    let a' : Fin k→ℕ:=fun i=>a i-δ i
    have hδa (i : Fin k) : δ i≤a i := by have h:=hδ i; omega
    refine ⟨a',b,?_,fun j=>⟨hb j,le_rfl,by omega⟩,?_⟩
    · intro i
      have hh:=hδ i
      have h1:=ha i
      dsimp [a']
      omega
    · dsimp [a']
      rw [Finset.sum_tsub_distrib _ (fun i _=>hδa i),ht]
      omega
  · have hc := cap_sum b 1
    norm_num at hc
    have hneed:(∑j,b j)-(∑i,a i)≤∑j,min 2 (b j-1) := by omega
    obtain ⟨ε,hε,ht⟩:=allocate univ (fun j=>min 2 (b j-1)) _ hneed
    let b' : Fin l→ℕ:=fun j=>b j-ε j
    have hεb (j : Fin l) : ε j≤b j := by have h:=hε j; omega
    refine ⟨a,b',fun i=>⟨ha i,le_rfl,by omega⟩,?_,?_⟩
    · intro j
      have hh:=hε j
      have h1:=hb j
      dsimp [b']
      omega
    · dsimp [b']
      rw [Finset.sum_tsub_distrib _ (fun j _=>hεb j),ht]
      omega

theorem core_vector_bound {l k ψ : ℕ} (b : Fin l→ℕ) (hb:∀j,1≤b j)
    (hsum:(∑j,b j)=k*ψ) (j : Fin l) :
    b j≤k*ψ-l+1 := by
  have ht : (∑j,(b j-1))=k*ψ-l := by
    rw [Finset.sum_tsub_distrib _ (fun j _=>hb j),hsum]
    simp
  have h := Finset.single_le_sum (f:=fun j=>b j-1) (fun _ _=>Nat.zero_le _) (Finset.mem_univ j)
  change b j-1≤∑j,(b j-1) at h
  omega

theorem positive_compatible {k l ψ : ℕ} (_hk:0<k) (hl:0<l) (hψ:0<ψ)
    (_hlow:(ψ-1)*k<l) (hhigh:l≤k*ψ) (hgood:l-(ψ-1)*k=1 ∨ k*ψ-l<ψ)
    (a : Fin k→ℕ) (b : Fin l→ℕ) (h:BasicTests ψ a b) :
    Compatible a b := by
  obtain ⟨a',b',ha,hb,ht⟩:=reduce_equal_totals a b h
  have hA : k*ψ≤∑i,a' i := by
    calc
      _ = ∑i:Fin k,ψ := by simp
      _ ≤ _ := Finset.sum_le_sum (fun i _=>(ha i).1)
  have hB : k*ψ-l≤∑j,(b' j-1) := by
    rw [Finset.sum_tsub_distrib _ (fun j _=>(hb j).1)]
    simp
    omega
  obtain ⟨c,hc,hcs⟩:=allocate univ (fun j=>b' j-1) _ hB
  let b0 : Fin l→ℕ:=fun j=>1+c j
  have hb0 (j : Fin l):0<b0 j := by dsimp [b0]; omega
  have hb0' (j : Fin l):b0 j≤b' j := by have hh:=hc j; have h':=(hb j).1; dsimp [b0]; omega
  have hsum : (∑j,b0 j)=k*ψ := by
    dsimp [b0]
    rw [Finset.sum_add_distrib,hcs]
    simp
    omega
  have hcore : Interior (fun _ : Fin k=>ψ) b0 := by
    rcases hgood with h1|h2
    · have hcount : l-1=(ψ-1)*k := by omega
      have hnon : (univ:Finset (Fin l)).Nonempty := ⟨⟨0,hl⟩,mem_univ _⟩
      obtain ⟨j0,_,hmax⟩:=Finset.exists_max_image univ b0 hnon
      exact exceptional_core hψ b0 hb0 hsum hcount j0 (fun j=>hmax j (mem_univ _))
    · refine cyclic_core hψ b0 hb0 (fun j=>?_ ) hsum
      have hh:=core_vector_bound b0 (fun j=>hb0 j) hsum j
      omega
  have hres : (∑i,(a' i-ψ))=∑j,(b' j-b0 j) := by
    rw [Finset.sum_tsub_distrib _ (fun i _=>(ha i).1),Finset.sum_tsub_distrib _ (fun j _=>hb0' j),hsum,ht]
    simp
  have hExt:=interior_extend (fun i=>a' i-ψ) (fun j=>b' j-b0 j) hcore hres
  have heA : (fun i=>ψ+(a' i-ψ))=a' := by funext i; have hh:=(ha i).1; omega
  have heB : (fun j=>b0 j+(b' j-b0 j))=b' := by funext j; have hh:=hb0' j; omega
  rw [heA,heB] at hExt
  refine ⟨a',b',?_,hb,hExt⟩
  intro i
  have hh:=ha i
  omega

end
end JoinIncidence

#print axioms JoinIncidence.allocate
#print axioms JoinIncidence.cap_sum
#print axioms JoinIncidence.reduce_equal_totals
#print axioms JoinIncidence.core_vector_bound
#print axioms JoinIncidence.positive_compatible

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

theorem left_lower_psi {k l ψ : ℕ} (hlow:(ψ-1)*k<l)
    {a : Fin k→ℕ} {b : Fin l→ℕ} (h:Interior a b) (i : Fin k) : ψ≤a i := by
  obtain ⟨N,V,W,ha,hb,he,hc⟩:=h
  have hle:=left_column_lower V W he hc i
  rw [ha i] at hle
  by_contra hn
  push Not at hn
  have hh : k*a i≤(ψ-1)*k := by rw [mul_comm k]; exact Nat.mul_le_mul_right k (by omega)
  omega

def paddedRight {l : ℕ} (j0 : Fin l) (d : ℕ) : Fin l→ℕ := fun j=>coreRight j0 d j+2

theorem padded_total {l : ℕ} (j0 : Fin l) (d : ℕ) : (∑j,paddedRight j0 d j)=l+d+2*l := by
  unfold paddedRight
  rw [Finset.sum_add_distrib,coreRight_total]
  simp [mul_comm]

theorem padded_tests {k l ψ d : ℕ} (hψ:0<ψ) (hsum:l+d=k*ψ) (j0 : Fin l) :
    FullTests ψ (fun _ : Fin k=>ψ) (paddedRight j0 d) := by
  have hmin (j : Fin l) : 3≤paddedRight j0 d j := by
    unfold paddedRight coreRight
    split <;> omega
  have h2 : starCount (paddedRight j0 d) 2=l := by
    unfold starCount
    have he : univ.filter (fun j=>2≤paddedRight j0 d j)=univ :=
      Finset.filter_true_of_mem (fun j _=>by have h:=hmin j; omega)
    simp [he]
  have h3 : starCount (paddedRight j0 d) 3=l := by
    unfold starCount
    have he : univ.filter (fun j=>3≤paddedRight j0 d j)=univ :=
      Finset.filter_true_of_mem (fun j _=>hmin j)
    simp [he]
  have hsing : singletonCount (paddedRight j0 d)=0 := by
    unfold singletonCount
    have he : univ.filter (fun j=>paddedRight j0 d j=1)=∅ :=
      Finset.filter_false_of_mem (fun j _=>by have h:=hmin j; omega)
    simp [he]
  refine ⟨⟨fun _=>le_rfl,fun j=>by have h:=hmin j; omega,?_,?_⟩,?_⟩
  · rw [padded_total,h2,h3,hsum]
    simp
    omega
  · rw [padded_total,hsum]
    simp
    omega
  · intro _
    rw [hsing]
    have hψ' : (1:ℚ)≤ψ := by exact_mod_cast hψ
    exact le_trans (mul_nonneg (by linarith : 0≤(ψ:ℚ)-1) (by positivity : 0≤(k:ℚ))) (le_max_left _ _)

theorem padded_incompatible {k l ψ d : ℕ} (hk:0<k) (hψ:0<ψ)
    (hlow:(ψ-1)*k<l-1) (hd:ψ≤d) (hsum:l+d=k*ψ) (j0 : Fin l) :
    ¬Compatible (fun _ : Fin k=>ψ) (paddedRight j0 d) := by
  intro h
  obtain ⟨a',b',ha,hb,hi⟩:=h
  have ha' (i : Fin k):a' i=ψ := by
    have hl := left_lower_psi (by omega : (ψ-1)*k<l) hi i
    have hh:=(ha i).2.1
    change a' i≤ψ at hh
    omega
  have haeq : a'=(fun _ : Fin k=>ψ) := funext ha'
  have hbLower (j : Fin l):coreRight j0 d j≤b' j := by
    have hh:=(hb j).2.2
    unfold paddedRight at hh
    omega
  have ht:=equal_totals hi
  rw [haeq] at ht
  have hsumA : (∑i:Fin k,ψ)=k*ψ := by simp
  rw [hsumA] at ht
  have ht' : (∑j,b' j)=∑j,coreRight j0 d j := by rw [coreRight_total,hsum,←ht]
  have hbeq : b'=coreRight j0 d := by
    funext j
    by_contra hn
    have hlt : coreRight j0 d j<b' j := lt_of_le_of_ne (hbLower j) (Ne.symm hn)
    have hh:=Finset.sum_lt_sum (fun i _=>hbLower i) ⟨j,mem_univ _,hlt⟩
    omega
  rw [haeq,hbeq] at hi
  exact negative_core hk hψ hlow hd j0 hi

theorem universal_component_classification {k l ψ : ℕ} (hk:0<k) (hl:0<l)
    (hψ:0<ψ) (hlow:(ψ-1)*k<l) (hhigh:l≤k*ψ) :
    (∀a : Fin k→ℕ,∀b : Fin l→ℕ, FullTests ψ a b→Compatible a b) ↔
    l-(ψ-1)*k=1 ∨ k*ψ-l<ψ := by
  constructor
  · intro h
    by_contra hn
    push Not at hn
    let d:=k*ψ-l
    have hd:ψ≤d := by dsimp [d]; omega
    have hg:(ψ-1)*k<l-1 := by omega
    have hs:l+d=k*ψ := by dsimp [d]; omega
    let j0:Fin l:=⟨0,hl⟩
    exact padded_incompatible hk hψ hg hd hs j0
      (h _ _ (padded_tests hψ hs j0))
  · intro h a b ht
    exact positive_compatible hk hl hψ hlow hhigh h a b ht.1

def ceilCount (k l : ℕ) : ℕ := (l+k-1)/k

theorem ceilCount_bounds (k l : ℕ) (hk:0<k) (hl:0<l) :
    0<ceilCount k l ∧ (ceilCount k l-1)*k<l ∧ l≤k*ceilCount k l := by
  let ψ:=ceilCount k l
  have he := Nat.mod_add_div (l+k-1) k
  have hrem := Nat.mod_lt (l+k-1) hk
  change (l+k-1)%k+k*ψ=l+k-1 at he
  have hp : 0<ψ := by
    by_contra hn
    have hz:ψ=0:=by omega
    rw [hz,mul_zero,add_zero] at he
    omega
  have hmul : (ψ-1)*k+k=k*ψ := by
    have h:=Nat.sub_add_cancel (show 1≤ψ by omega)
    nlinarith
  change 0<ψ ∧ (ψ-1)*k<l ∧ l≤k*ψ
  exact ⟨hp,by omega,by omega⟩

theorem exact_SP34_arithmetic (k l : ℕ) (hk:0<k) (hkl:k≤l) :
    let ψ:=ceilCount k l
    (∀a : Fin k→ℕ,∀b : Fin l→ℕ,FullTests ψ a b→Compatible a b) ↔
      l-(ψ-1)*k=1 ∨ k*ψ-l<ψ := by
  dsimp
  obtain ⟨hp,hlow,hhigh⟩:=ceilCount_bounds k l hk (by omega)
  exact universal_component_classification hk (by omega) hp hlow hhigh

end
end JoinIncidence

#print axioms JoinIncidence.left_lower_psi
#print axioms JoinIncidence.padded_total
#print axioms JoinIncidence.padded_tests
#print axioms JoinIncidence.padded_incompatible
#print axioms JoinIncidence.universal_component_classification
#print axioms JoinIncidence.ceilCount_bounds
#print axioms JoinIncidence.exact_SP34_arithmetic

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

theorem compatible_basic {k l ψ : ℕ} (hlow:(ψ-1)*k<l)
    {a : Fin k→ℕ} {b : Fin l→ℕ} (h:Compatible a b) : BasicTests ψ a b := by
  obtain ⟨a',b',ha,hb,hi⟩:=h
  have hmin (i : Fin k) : ψ≤a' i := left_lower_psi hlow hi i
  have hδ (i : Fin k) : a i-a' i≤min 2 (a i-ψ) := by have hh:=ha i; have hm:=hmin i; omega
  have hε (j : Fin l) : b j-b' j≤min 2 (b j-1) := by have hh:=hb j; omega
  have hsδ := Finset.sum_le_sum (s:=univ) (fun i _=>hδ i)
  have hsε := Finset.sum_le_sum (s:=univ) (fun j _=>hε j)
  rw [Finset.sum_tsub_distrib _ (fun i _=>(ha i).2.1),cap_sum] at hsδ
  rw [Finset.sum_tsub_distrib _ (fun j _=>(hb j).2.1),cap_sum] at hsε
  norm_num at hsε
  have ht:=equal_totals hi
  have hsa : (∑i,a' i)≤∑i,a i := Finset.sum_le_sum (fun i _=>(ha i).2.1)
  have hsb : (∑j,b' j)≤∑j,b j := Finset.sum_le_sum (fun j _=>(hb j).2.1)
  refine ⟨fun i=>(hmin i).trans (ha i).2.1,fun j=>(hb j).1.trans_le (hb j).2.1,?_,?_⟩ <;> omega

theorem singleton_capacity {k l N : ℕ} (V : Fin N→Finset (Fin k)) (W : Fin N→Finset (Fin l))
    (he:∀r,(V r).card=(W r).card) (hc:∀i j,∃r,i∈V r ∧ j∈W r)
    (S : Finset (Fin l)) (hs:∀j∈S,colSum W j=1) :
    ∃q : ℕ,S.card≤q*k ∧ q*k≤S.card+q*(l-S.card) := by
  let T:=univ.filter (fun r=>V r=univ)
  let q:=T.card
  have hrow (r) (hr:r∈T) : (W r).card=k := by
    have hf:V r=univ := (Finset.mem_filter.mp hr).2
    rw [←he r,hf]
    simp
  have hsum : (∑r∈T,(W r).card)=q*k := by
    calc
      _ = ∑r∈T,k := Finset.sum_congr rfl hrow
      _ = _ := by simp [q]
  have hl : S.card≤q*k := by
    rw [←hsum]
    apply row_cover_bound
    intro j hj
    obtain ⟨r,hf,hj'⟩:=singleton_forces_full V W hc j (hs j hj)
    exact ⟨r,by simp [T,hf],hj'⟩
  have hterm (j : Fin l) : (∑r∈T,if j∈W r then (1:ℕ) else 0)≤if j∈S then 1 else q := by
    by_cases hj:j∈S
    · rw [if_pos hj]
      calc
        _ ≤ colSum W j := by
          unfold colSum
          exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ T) (fun _ _ _=>Nat.zero_le _)
        _ = 1 := hs j hj
    · rw [if_neg hj]
      have h : (∑r∈T,if j∈W r then (1:ℕ) else 0)≤∑r∈T,1 :=
        Finset.sum_le_sum (fun r _=>by split <;> omega)
      simpa [q] using h
  have htotal : (∑r∈T,(W r).card)=∑j,∑r∈T,if j∈W r then (1:ℕ) else 0 := by
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro r hr
    simp
  have hcardCompl : (univ.filter (fun j : Fin l=>j∉S)).card=l-S.card := by
    have h := Finset.card_filter_add_card_filter_not (s:=univ) (fun j : Fin l=>j∈S)
    simp at h
    omega
  have hsumR : (∑j:Fin l, if j∈S then (1:ℕ) else q)=S.card+q*(l-S.card) := by
    rw [Finset.sum_ite]
    simp [hcardCompl,mul_comm]
  have hh:=Finset.sum_le_sum (s:=univ) (fun j _=>hterm j)
  rw [←htotal,hsum,hsumR] at hh
  exact ⟨q,hl,hh⟩

theorem compatible_full {k l ψ : ℕ} (hlow:(ψ-1)*k<l) (hhigh:l≤k*ψ)
    {a : Fin k→ℕ} {b : Fin l→ℕ} (h:Compatible a b) : FullTests ψ a b := by
  refine ⟨compatible_basic hlow h,?_⟩
  intro hkl
  obtain ⟨a',b',ha,hb,hi⟩:=h
  obtain ⟨N,V,W,hA,hB,he,hc⟩:=hi
  let S:=univ.filter (fun j=>b j=1)
  have hs (j : Fin l) (hj:j∈S) : colSum W j=1 := by
    have hh: b j=1 := (Finset.mem_filter.mp hj).2
    have hbb:=hb j
    rw [hB]
    omega
  obtain ⟨q,hql,hqu⟩:=singleton_capacity V W he hc S hs
  let s:=S.card
  have hsl:s≤l := by dsimp [s]; simpa using Finset.card_le_univ S
  have hψ:2≤ψ := by
    by_contra hn
    have hp:ψ≤1:=by omega
    have hh := Nat.mul_le_mul_left k hp
    omega
  change (s:ℚ)≤max (((ψ:ℚ)-1)*k) ((ψ:ℚ)/((ψ:ℚ)-1)*(l-k:ℕ))
  by_cases hsmall:s≤(ψ-1)*k
  · apply le_trans _ (le_max_left _ _)
    have hh : (s:ℚ)≤((ψ-1:ℕ):ℚ)*(k:ℚ) := by exact_mod_cast hsmall
    rw [Nat.cast_sub (by omega : 1≤ψ)] at hh
    exact hh
  · apply le_trans _ (le_max_right _ _)
    have hq:ψ≤q := by
      by_contra hn
      have hh:=Nat.mul_le_mul_right k (show q≤ψ-1 by omega)
      dsimp [s] at hsmall
      omega
    have hq0 : (1:ℚ)<q := by exact_mod_cast (show 1<q by omega)
    have hψ0 : (1:ℚ)<ψ := by exact_mod_cast (show 1<ψ by omega)
    have hs' : (s:ℚ)≤l := by exact_mod_cast hsl
    have hk' : (k:ℚ)<l := by exact_mod_cast hkl
    have hq' : (ψ:ℚ)≤q := by exact_mod_cast hq
    change q*k≤s+q*(l-s) at hqu
    have hqu' : (q:ℚ)*(k:ℚ)≤(s:ℚ)+(q:ℚ)*((l:ℚ)-s) := by
      have hh : (q:ℚ)*(k:ℚ)≤(s:ℚ)+(q:ℚ)*((l-s:ℕ):ℚ) := by exact_mod_cast hqu
      rwa [Nat.cast_sub hsl] at hh
    rw [Nat.cast_sub hkl.le]
    have h1 : (s:ℚ)≤(q:ℚ)/((q:ℚ)-1)*((l:ℚ)-k) := by
      rw [div_mul_eq_mul_div]
      apply (le_div_iff₀ (by linarith : 0<(q:ℚ)-1)).2
      nlinarith
    have h2 : (q:ℚ)/((q:ℚ)-1)≤(ψ:ℚ)/((ψ:ℚ)-1) :=
      (div_le_div_iff₀ (by linarith) (by linarith)).2 (by nlinarith)
    exact h1.trans (mul_le_mul_of_nonneg_right h2 (by linarith))

end
end JoinIncidence

#print axioms JoinIncidence.compatible_basic
#print axioms JoinIncidence.singleton_capacity
#print axioms JoinIncidence.compatible_full

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

def capMass {I : Type} [Fintype I] (ψ : ℕ) (b : I→ℕ) : ℕ := ∑j,min ψ (b j)

def StrongTests {k l : ℕ} (ψ : ℕ) (a : Fin k→ℕ) (b : Fin l→ℕ) : Prop :=
    BasicTests ψ a b ∧
    k*ψ+((∑j,b j)-(∑i,a i)-starCount b (ψ+1)-starCount b (ψ+2))≤capMass ψ b

theorem capMass_ge {l k ψ : ℕ} (b : Fin l→ℕ) (hb:∀j,1≤b j)
    (hhigh:l≤k*ψ) (hsmall:k*ψ-l<ψ) (hsum:k*ψ≤∑j,b j) :
    k*ψ≤capMass ψ b := by
  have hc : k*ψ-l≤∑j,(b j-1) := by
    rw [Finset.sum_tsub_distrib _ (fun j _=>hb j)]
    simp
    omega
  obtain ⟨c,hc,hct⟩:=allocate univ (fun j=>b j-1) _ hc
  let b0 : Fin l→ℕ:=fun j=>1+c j
  have hb0 (j : Fin l) : 1≤b0 j := by dsimp [b0]; omega
  have hb0' (j : Fin l) : b0 j≤b j := by have hh:=hb j; have hc':=hc j; dsimp [b0]; omega
  have ht : (∑j,b0 j)=k*ψ := by
    dsimp [b0]
    rw [Finset.sum_add_distrib,hct]
    simp
    omega
  rw [←ht]
  apply Finset.sum_le_sum
  intro j hj
  have hbound:=core_vector_bound b0 hb0 ht j
  have hle:=hb0' j
  omega

theorem capLoss_total {I : Type} [Fintype I] (ψ : ℕ) (b b' : I→ℕ)
    (h:∀j,b' j≤b j ∧ b j≤b' j+2) :
    (∑j,b j)-(∑j,b' j)≤
      capMass ψ b-capMass ψ b'+starCount b (ψ+1)+starCount b (ψ+2) := by
  have hp (j : I) : b j-b' j≤min ψ (b j)-min ψ (b' j)+min 2 (b j-ψ) := by
    have hh:=h j
    omega
  have hcap (j : I) : min ψ (b' j)≤min ψ (b j) := by have hh:=h j; omega
  have ht:=Finset.sum_le_sum (s:=univ) (fun j _=>hp j)
  rw [Finset.sum_tsub_distrib _ (fun j _=>(h j).1),Finset.sum_add_distrib,
    Finset.sum_tsub_distrib _ (fun j _=>hcap j),cap_sum] at ht
  simpa [capMass,add_assoc] using ht

theorem strong_from_basic {k l ψ : ℕ} (hhigh:l≤k*ψ) (hsmall:k*ψ-l<ψ)
    (a : Fin k→ℕ) (b : Fin l→ℕ) (h:BasicTests ψ a b) :
    StrongTests ψ a b := by
  obtain ⟨a',b',ha,hb,ht⟩:=reduce_equal_totals a b h
  have hA : k*ψ≤∑i,a' i := by
    calc
      _ = ∑i:Fin k,ψ := by simp
      _ ≤ _ := Finset.sum_le_sum (fun i _=>(ha i).1)
  have hmass:=capMass_ge b' (fun j=>(hb j).1) hhigh hsmall (ht ▸ hA)
  have hcap : capMass ψ b'≤capMass ψ b :=
    Finset.sum_le_sum (fun j _=>by have hh:=(hb j).2.1; omega)
  have hsum : (∑i,a' i)≤∑i,a i := Finset.sum_le_sum (fun i _=>(ha i).2.1)
  have hdiff:=capLoss_total ψ b b' (fun j=>(hb j).2)
  refine ⟨h,?_⟩
  omega

theorem exceptional_not_strong {k l ψ : ℕ} (hk:0<k) (hl:0<l) (hψ:0<ψ)
    (hcount:l-(ψ-1)*k=1) (hlow:(ψ-1)*k<l) (hhigh:l≤k*ψ)
    (hbig:ψ≤k*ψ-l) :
    ∃a : Fin k→ℕ,∃b : Fin l→ℕ, Compatible a b ∧ FullTests ψ a b ∧ ¬StrongTests ψ a b := by
  have hl' : l=(ψ-1)*k+1 := by omega
  have hmul:(ψ-1)*k+k=k*ψ := by
    have h:=Nat.sub_add_cancel (show 1≤ψ by omega)
    nlinarith
  have hkψ:ψ<k := by omega
  let j0:Fin l:=⟨0,hl⟩
  let a : Fin k→ℕ:=fun _=>ψ
  let b:=coreRight j0 (k-1)
  have htotal : (∑j,b j)=k*ψ := by
    dsimp [b]
    rw [coreRight_total]
    omega
  have hAtotal : (∑i,a i)=k*ψ := by simp [a]
  have hbasic : BasicTests ψ a b := by
    refine ⟨fun _=>le_rfl,?_,?_,?_⟩
    · intro j
      dsimp [b,coreRight]
      split <;> omega
    · rw [htotal,hAtotal]; omega
    · rw [htotal,hAtotal]; omega
  have hc:=positive_compatible hk hl hψ hlow hhigh (Or.inl hcount) a b hbasic
  have hfull:=compatible_full hlow hhigh hc
  have hmass : capMass ψ b=l+ψ-1 := by
    unfold capMass
    have he : (fun j=>min ψ (b j))=fun j=>1+(if j=j0 then ψ-1 else 0) := by
      funext j
      dsimp [b,coreRight]
      by_cases hj:j=j0 <;> simp [hj] <;> omega
    rw [he,Finset.sum_add_distrib]
    simp
    omega
  refine ⟨a,b,hc,hfull,?_⟩
  intro h
  have h' := h.2
  rw [hmass] at h'
  omega

theorem all_three_equivalent_iff {k l ψ : ℕ} (hk:0<k) (hl:0<l) (hψ:0<ψ)
    (hlow:(ψ-1)*k<l) (hhigh:l≤k*ψ) :
    (∀a : Fin k→ℕ,∀b : Fin l→ℕ,
      (Compatible a b ↔ FullTests ψ a b) ∧ (Compatible a b ↔ StrongTests ψ a b)) ↔ k*ψ-l<ψ := by
  constructor
  · intro h
    by_contra hn
    push Not at hn
    have h1 : (∀a : Fin k→ℕ,∀b : Fin l→ℕ,FullTests ψ a b→Compatible a b) :=
      fun a b=> (h a b).1.mpr
    have hg: l-(ψ-1)*k=1 ∨ k*ψ-l<ψ :=
      (universal_component_classification hk hl hψ hlow hhigh).mp h1
    have hcount:l-(ψ-1)*k=1 := hg.resolve_right (by omega)
    obtain ⟨a,b,hc,hf,hs⟩:=exceptional_not_strong hk hl hψ hcount hlow hhigh hn
    exact hs ((h a b).2.mp hc)
  · intro h a b
    have hp:=positive_compatible hk hl hψ hlow hhigh (Or.inr h) a b
    exact ⟨⟨compatible_full hlow hhigh,fun hf=>hp hf.1⟩,
      ⟨fun hc=>strong_from_basic hhigh h a b (compatible_basic hlow hc),fun hs=>hp hs.1⟩⟩

theorem exact_SP34_all_conditions (k l : ℕ) (hk:0<k) (hkl:k≤l) :
    let ψ:=ceilCount k l
    (∀a : Fin k→ℕ,∀b : Fin l→ℕ,
      (Compatible a b ↔ FullTests ψ a b) ∧ (Compatible a b ↔ StrongTests ψ a b)) ↔ k*ψ-l<ψ := by
  dsimp
  obtain ⟨hp,hlow,hhigh⟩:=ceilCount_bounds k l hk (by omega)
  exact all_three_equivalent_iff hk (by omega) hp hlow hhigh

end
end JoinIncidence

#print axioms JoinIncidence.capMass_ge
#print axioms JoinIncidence.capLoss_total
#print axioms JoinIncidence.strong_from_basic
#print axioms JoinIncidence.exceptional_not_strong
#print axioms JoinIncidence.all_three_equivalent_iff
#print axioms JoinIncidence.exact_SP34_all_conditions

namespace JoinIncidence
open Finset
open scoped BigOperators
open Classical
noncomputable section

theorem basicTests_original {k l ψ : ℕ} (a : Fin k→ℕ) (b : Fin l→ℕ) :
    BasicTests ψ a b ↔
    (∀i,ψ≤a i) ∧ (∀j,1≤b j) ∧
    (∑j,b j)-starCount b 2-starCount b 3≤∑i,a i ∧
    (∑i,a i)≤(∑j,b j)+starCount a (ψ+1)+starCount a (ψ+2) := by
  unfold BasicTests
  constructor
  · rintro ⟨h1,h2,h3,h4⟩
    exact ⟨h1,h2,by omega,h4⟩
  · rintro ⟨h1,h2,h3,h4⟩
    exact ⟨h1,h2,by omega,h4⟩

theorem capMass_star_sum {I : Type} [Fintype I] (ψ : ℕ) (b : I→ℕ) :
    (∑t∈Icc 1 ψ,starCount b t)=capMass ψ b := by
  calc
    _ = ∑t∈Icc 1 ψ,∑j,if t≤b j then (1:ℕ) else 0 := by
      apply Finset.sum_congr rfl
      intro t ht
      simp [starCount]
    _ = ∑j,∑t∈Icc 1 ψ,if t≤b j then (1:ℕ) else 0 := Finset.sum_comm
    _ = _ := by
      unfold capMass
      apply Finset.sum_congr rfl
      intro j hj
      rw [Finset.sum_boole]
      have he : (Icc 1 ψ).filter (fun t=>t≤b j)=Icc 1 (min ψ (b j)) := by
        ext t
        simp only [mem_filter,mem_Icc]
        omega
      rw [he]
      simp [Nat.card_Icc]

end
end JoinIncidence

#print axioms JoinIncidence.basicTests_original
#print axioms JoinIncidence.capMass_star_sum

namespace JoinIncidence

theorem exact_SP34_equivalence (k l : ℕ) (hk:0<k) (hkl:k≤l) :
    let ψ:=ceilCount k l
    (∀a : Fin k→ℕ,∀b : Fin l→ℕ,Compatible a b ↔ FullTests ψ a b) ↔
      l-(ψ-1)*k=1 ∨ k*ψ-l<ψ := by
  dsimp
  obtain ⟨hp,hlow,hhigh⟩:=ceilCount_bounds k l hk (by omega)
  constructor
  · intro h
    exact (exact_SP34_arithmetic k l hk hkl).mp (fun a b=>(h a b).mpr)
  · intro h a b
    exact ⟨compatible_full hlow hhigh,(exact_SP34_arithmetic k l hk hkl).mpr h a b⟩

end JoinIncidence

#print axioms JoinIncidence.exact_SP34_equivalence
