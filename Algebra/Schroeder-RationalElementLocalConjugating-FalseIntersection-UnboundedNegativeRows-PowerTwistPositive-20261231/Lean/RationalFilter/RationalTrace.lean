import RationalFilter
import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Analysis.SpecialFunctions.Complex.Log
open scoped BigOperators
namespace RationalTrace
open RationalFilter
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable (F : ι→Type*) [∀ i,Field (F i)] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)]
variable (ψ : ∀ i,AddChar (F i) ℂ)
noncomputable def lam (a : ∀ i,F i) : ℂ := ∏ i,ψ i (a i)
omit [DecidableEq ι] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)] in
theorem lam_zero : lam F ψ 0=1 := by simp [lam,AddChar.map_zero_eq_one]
omit [DecidableEq ι] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)] in
theorem lam_add (a b : ∀ i,F i) : lam F ψ (a+b)=lam F ψ a*lam F ψ b := by
  unfold lam
  simp only [Pi.add_apply,AddChar.map_add_eq_mul,Finset.prod_mul_distrib]
omit [DecidableEq ι] [∀ i,Fintype (F i)] [∀ i,DecidableEq (F i)] in
theorem lam_nonzero (a : ∀ i,F i) : lam F ψ a≠0 := by
  have h := lam_add F ψ a (-a)
  rw [add_neg_cancel,lam_zero] at h
  exact fun hn=>by rw [hn,zero_mul] at h; norm_num at h
noncomputable def tr (a : ∀ i,F i) : ℂ := ∑ h:H F,lam F ψ (act F h a)
omit [DecidableEq ι] in
theorem tr_zero : tr F ψ 0=Fintype.card (H F) := by
  unfold tr
  have he : ∀ h:H F,act F h 0=0 := by intro h; funext i; simp [act]
  simp [he,lam_zero]
omit [DecidableEq ι] in
theorem tr_invariant (h : H F) (a : ∀ i,F i) : tr F ψ (act F h a)=tr F ψ a := by
  unfold tr
  simp_rw [←act_mul]
  exact Equiv.sum_comp (Equiv.mulRight h) (fun k=>lam F ψ (act F k a))
noncomputable def stratum (S : Finset ι) : Finset (∀ i,F i) :=
    Fintype.piFinset (fun i=>if i∈S then Finset.univ.erase 0 else {0})
theorem stratum_mem (S : Finset ι) (a : ∀ i,F i) :
    a∈stratum F S ↔ support F a=S := by
  unfold stratum
  rw [Fintype.mem_piFinset]
  constructor
  · intro h
    ext i
    rw [support_mem]
    by_cases hi:i∈S
    · have hh := h i
      simp [hi] at hh
      simp [hh,hi]
    · have hh := h i
      simp [hi] at hh
      simp [hh,hi]
  · intro h i
    by_cases hi:i∈S
    · have hh : i∈support F a := h.symm ▸ hi
      simpa [hi] using (support_mem F a i).1 hh
    · have hh : i∉support F a := h.symm ▸ hi
      have hz : a i=0 := by simpa [support_mem] using hh
      simp [hi,hz]
omit [Fintype ι] [DecidableEq ι] in
theorem sum_scaled_nonzero (i : ι) (h : (F i)ˣ) (hψ : ψ i≠1) :
    (∑ x∈(Finset.univ.erase (0:F i)),ψ i ((h:F i)*x))=-1 := by
  have ht : (∑ x:F i,ψ i ((h:F i)*x))=0 := by
    calc
      _ = ∑ x:F i,ψ i x := Equiv.sum_comp (Equiv.mulLeft₀ (h:F i) (Units.ne_zero h)) (ψ i)
      _ = 0 := AddChar.sum_eq_zero_of_ne_one hψ
  have he := Finset.sum_erase_add (Finset.univ : Finset (F i)) (fun x=>ψ i ((h:F i)*x)) (Finset.mem_univ (0:F i))
  rw [ht] at he
  simp only [mul_zero,AddChar.map_zero_eq_one] at he
  linear_combination he
theorem stratum_trace_sum (S : Finset ι) (hψ : ∀ i,ψ i≠1) :
    (∑ a∈stratum F S,tr F ψ a)=(Fintype.card (H F):ℂ)*(-1:ℂ)^S.card := by
  classical
  unfold tr
  rw [Finset.sum_comm]
  have hh : ∀ h:H F,(∑ a∈stratum F S,lam F ψ (act F h a))=(-1:ℂ)^S.card := by
    intro h
    unfold stratum lam
    simp only [act]
    rw [← Finset.prod_univ_sum (fun i=>if i∈S then Finset.univ.erase (0:F i) else {0}) (fun i x=>ψ i ((h.val i:F i)*x))]
    have he : ∀ i, (∑ j∈(if i∈S then Finset.univ.erase (0:F i) else {0}),ψ i ((h.val i:F i)*j))=
        if i∈S then (-1:ℂ) else 1 := by
      intro i
      by_cases hi:i∈S
      · simpa [hi] using sum_scaled_nonzero F ψ i (h.val i) (hψ i)
      · simp [hi,AddChar.map_zero_eq_one]
    simp_rw [he]
    rw [Finset.prod_ite]
    simp
  simp_rw [hh]
  simp [nsmul_eq_mul]
omit [DecidableEq ι] in
theorem orbit_self (a : ∀ i,F i) : a∈orbit F a :=
  Finset.mem_image.2 ⟨1,Finset.mem_univ _,act_one F a⟩
omit [DecidableEq ι] in
theorem orbit_eq_of_mem (a b : ∀ i,F i) (hb : b∈orbit F a) : orbit F b=orbit F a := by
  obtain ⟨h,_,rfl⟩ := Finset.mem_image.1 hb
  ext c
  constructor
  · intro hc
    obtain ⟨k,_,rfl⟩ := Finset.mem_image.1 hc
    exact Finset.mem_image.2 ⟨k*h,Finset.mem_univ _,act_mul F k h a⟩
  · intro hc
    obtain ⟨k,_,rfl⟩ := Finset.mem_image.1 hc
    exact Finset.mem_image.2 ⟨k*h⁻¹,Finset.mem_univ _,by rw [←act_mul,mul_assoc,inv_mul_cancel,mul_one]⟩
omit [DecidableEq ι] in
theorem orbit_tr_const (a b : ∀ i,F i) (hb : b∈orbit F a) : tr F ψ b=tr F ψ a := by
  obtain ⟨h,_,rfl⟩ := Finset.mem_image.1 hb
  exact tr_invariant F ψ h a
noncomputable def orbitSets (S : Finset ι) : Finset (Finset (∀ i,F i)) :=
    (stratum F S).image (orbit F)
noncomputable def orbitValue (O : Finset (∀ i,F i)) : ℂ := (∑ a∈O,tr F ψ a)/(O.card:ℂ)
omit [DecidableEq ι] in
theorem orbitValue_repr (a : ∀ i,F i) : orbitValue F ψ (orbit F a)=tr F ψ a := by
  unfold orbitValue
  have he : (∑ b∈orbit F a,tr F ψ b)=(orbit F a).card • tr F ψ a := by
    rw [←Finset.sum_const]
    exact Finset.sum_congr rfl (fun b hb=>orbit_tr_const F ψ a b hb)
  rw [he,nsmul_eq_mul]
  have hc : (orbit F a).card≠0 := Nat.ne_of_gt (Finset.card_pos.2 ⟨a,orbit_self F a⟩)
  have hc' : ((orbit F a).card:ℂ)≠0 := by exact_mod_cast hc
  rw [mul_comm]
  exact mul_div_cancel_right₀ _ hc'
theorem orbitSets_union (S : Finset ι) : (orbitSets F S).biUnion id=stratum F S := by
  ext a
  constructor
  · intro ha
    obtain ⟨O,hO,haO⟩ := Finset.mem_biUnion.1 ha
    obtain ⟨b,hb,rfl⟩ := Finset.mem_image.1 hO
    obtain ⟨h,_,rfl⟩ := Finset.mem_image.1 haO
    exact (stratum_mem F S _).2 ((support_act F h b).trans ((stratum_mem F S b).1 hb))
  · intro ha
    exact Finset.mem_biUnion.2 ⟨orbit F a,Finset.mem_image.2 ⟨a,ha,rfl⟩,orbit_self F a⟩
theorem orbitSets_disjoint (S : Finset ι) :
    (↑(orbitSets F S) : Set (Finset (∀ i,F i))).Pairwise Disjoint := by
  intro O hO P hP hne
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.1 hO
  obtain ⟨b,hb,rfl⟩ := Finset.mem_image.1 hP
  apply Finset.disjoint_left.2
  intro x hx hx'
  exact hne ((orbit_eq_of_mem F a x hx).symm.trans (orbit_eq_of_mem F b x hx'))
noncomputable def stratumRow (S : Finset ι) : ℂ := ∑ O∈orbitSets F S,orbitValue F ψ O
def orbitSize (S : Finset ι) : ℕ :=
  if S.Nonempty then 2*∏ i∈S,(Fintype.card (F i)-1)/2 else 1
omit [Fintype ι] [DecidableEq ι] in
theorem orbitSize_pos (S : Finset ι) (hodd : ∀ i,ringChar (F i)≠2) : 0<orbitSize F S := by
  classical
  unfold orbitSize
  by_cases hS : S.Nonempty
  · have he : ∀ i,0<(Fintype.card (F i)-1)/2 := by
      intro i
      have h := signSet_card F i (hodd i) 1 (Or.inl rfl)
      have hp : 0<(signSet F i 1).card := Finset.card_pos.2 ⟨1,(signSet_mem F i 1 1).2 (by simp)⟩
      rwa [h] at hp
    simp only [hS,if_true]
    exact Nat.mul_pos (by norm_num) (Finset.prod_pos (fun i _=>he i))
  · simp [hS]
theorem orbitSize_eq (S : Finset ι) (a : ∀ i,F i)
    (ha : a∈stratum F S) (hodd : ∀ i,ringChar (F i)≠2) :
    (orbit F a).card=orbitSize F S := by
  have hs := (stratum_mem F S a).1 ha
  by_cases hn : S.Nonempty
  · have hn' : (support F a).Nonempty := hs.symm ▸ hn
    rw [orbit_card_support F a hn' hodd,hs,orbitSize,if_pos hn]
  · have hS := Finset.not_nonempty_iff_eq_empty.1 hn
    have hz : a=0 := by
      funext i
      have h : i∉support F a := by simp [hs,hS]
      simpa [support_mem] using h
    have he : orbit F a={0} := by
      rw [hz]
      ext b
      constructor
      · intro hb
        obtain ⟨u,_,rfl⟩ := Finset.mem_image.1 hb
        apply Finset.mem_singleton.2
        funext i
        simp [act]
      · intro hb
        rw [Finset.mem_singleton.1 hb]
        exact orbit_self F 0
    simp [he,orbitSize,hn]
theorem stratum_row_formula (S : Finset ι) (hodd : ∀ i,ringChar (F i)≠2) (hψ : ∀ i,ψ i≠1) :
    stratumRow F ψ S=(Fintype.card (H F):ℂ)*(-1:ℂ)^S.card/(orbitSize F S:ℂ) := by
  classical
  unfold stratumRow
  have hcard : ∀ O∈orbitSets F S,O.card=orbitSize F S := by
    intro O hO
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.1 hO
    exact orbitSize_eq F S a ha hodd
  unfold orbitValue
  calc
    _ = ∑ O∈orbitSets F S,(∑ a∈O,tr F ψ a)/(orbitSize F S:ℂ) := Finset.sum_congr rfl (fun O hO=>by rw [hcard O hO])
    _ = (∑ O∈orbitSets F S,∑ a∈O,tr F ψ a)/(orbitSize F S:ℂ) := by rw [Finset.sum_div]
    _ = (∑ a∈stratum F S,tr F ψ a)/(orbitSize F S:ℂ) := by
      congr 1
      rw [← orbitSets_union F S]
      simpa only [id_eq] using (Finset.sum_biUnion (f:=tr F ψ) (s:=orbitSets F S) (t:=id) (orbitSets_disjoint F S)).symm
    _ = _ := by rw [stratum_trace_sum F ψ S hψ]
namespace ExamplesTrace
open RationalFilter.Examples
noncomputable def rationalSupports : Finset (Finset (Fin 4)) :=
  Finset.univ.powerset.filter (fun S=>∀ i∈S,∀ j∈S,i=j)
noncomputable def jointSupports : Finset (Finset (Fin 5)) :=
  Finset.univ.powerset.filter (fun S=>∀ i∈S,∀ j∈S,block5 i=block5 j)
theorem rationalSupports_list : rationalSupports={∅,{0},{1},{2},{3}} := by decide
theorem jointSupports_list : jointSupports={∅,{0},{1},{2},{3},{4},{1,3}} := by decide
theorem rational_support_filter (a : ∀ i,F4 i) :
    rationalElement F4 a ↔ support F4 a∈rationalSupports := by
  rw [rational4_exact,rationalSupports,Finset.mem_filter,Finset.mem_powerset]
  simp only [Finset.subset_univ,true_and,support_mem]
  tauto
theorem joint4_support_filter (a : ∀ i,F4 i) :
    scalarFixed F4 19 a ∧ scalarFixed F4 43 a ↔ support F4 a∈rationalSupports := by
  rw [joint19_43,rationalSupports,Finset.mem_filter,Finset.mem_powerset]
  simp only [Finset.subset_univ,true_and,support_mem]
  tauto
theorem joint5_support_filter (a : ∀ i,F5 i) :
    scalarFixed F5 (-1) a ∧ scalarFixed F5 2 a ↔ support F5 a∈jointSupports := by
  rw [jointNeg1_2,jointSupports,Finset.mem_filter,Finset.mem_powerset]
  simp only [Finset.subset_univ,true_and,support_mem]
  tauto
noncomputable def row4 (ψ : ∀ i,AddChar (F4 i) ℂ) : ℂ :=
  ∑ S∈rationalSupports,stratumRow F4 ψ S
noncomputable def row5 (ψ : ∀ i,AddChar (F5 i) ℂ) : ℂ :=
  ∑ S∈jointSupports,stratumRow F5 ψ S
theorem row4_exact (ψ : ∀ i,AddChar (F4 i) ℂ) (hψ : ∀ i,ψ i≠1) :
    row4 ψ=-1 := by
  unfold row4
  simp_rw [stratum_row_formula F4 ψ _ odd4 hψ,H4_card]
  rw [rationalSupports_list]
  have h0 : orbitSize F4 ∅=1 := by decide
  have h1 : orbitSize F4 {0}=2 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h2 : orbitSize F4 {1}=4 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h3 : orbitSize F4 {2}=6 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h4 : orbitSize F4 {3}=10 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  rw [Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_singleton]
  rw [h0,h1,h2,h3,h4]
  norm_num
theorem row5_exact (ψ : ∀ i,AddChar (F5 i) ℂ) (hψ : ∀ i,ψ i≠1) :
    row5 ψ=-12 := by
  unfold row5
  simp_rw [stratum_row_formula F5 ψ _ odd5 hψ,H5_card]
  rw [jointSupports_list]
  have h0 : orbitSize F5 ∅=1 := by decide
  have h1 : orbitSize F5 {0}=2 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h2 : orbitSize F5 {1}=4 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h3 : orbitSize F5 {2}=6 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h4 : orbitSize F5 {3}=12 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h5 : orbitSize F5 {4}=16 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_singleton,ZMod.card]; decide
  have h6 : orbitSize F5 {1,3}=24 := by
    rw [orbitSize,if_pos (by simp),Finset.prod_pair (by decide),ZMod.card,ZMod.card]; decide
  rw [Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_singleton]
  rw [h0,h1,h2,h3,h4,h5,h6]
  have hpair : ({1,3}:Finset (Fin 5)).card=2 := by decide
  rw [hpair]
  norm_num
end ExamplesTrace
noncomputable def standardAddChar (n : ℕ) [NeZero n] : AddChar (ZMod n) ℂ where
  toFun := fun x=>Complex.exp (2*Real.pi*Complex.I*(x.val:ℂ)/n)
  map_zero_eq_one' := by simp
  map_add_eq_mul' := by
    intro a b
    let k := a.val+b.val
    have hn : (n:ℂ)≠0 := by exact_mod_cast (NeZero.ne n)
    change Complex.exp (2*Real.pi*Complex.I*((a+b).val:ℂ)/n)=_
    rw [ZMod.val_add,← Complex.exp_add]
    have hmod : ((k%n:ℕ):ℂ)+(n:ℂ)*(k/n:ℕ)=(k:ℂ) := by exact_mod_cast Nat.mod_add_div k n
    have he : 2*Real.pi*Complex.I*(a.val:ℂ)/n+2*Real.pi*Complex.I*(b.val:ℂ)/n =
        2*Real.pi*Complex.I*((k%n:ℕ):ℂ)/n+((k/n:ℕ):ℂ)*(2*Real.pi*Complex.I) := by
      have hk : (k:ℂ)=(a.val:ℂ)+b.val := by simp [k]
      calc
        _ = 2*Real.pi*Complex.I*((k:ℂ))/n := by rw [hk]; ring
        _ = _ := by rw [←hmod]; field_simp [hn]
    rw [he,Complex.exp_add,Complex.exp_nat_mul,Complex.exp_two_pi_mul_I,one_pow,mul_one]
theorem standardAddChar_nontrivial (n : ℕ) [NeZero n] (hn : 1<n) :
    standardAddChar n≠1 := by
  intro h
  haveI : Fact (1<n) := ⟨hn⟩
  have hh := congrArg (fun ψ : AddChar (ZMod n) ℂ=>ψ 1) h
  change Complex.exp (2*Real.pi*Complex.I*((1:ZMod n).val:ℂ)/n)=1 at hh
  rw [ZMod.val_one n,Nat.cast_one] at hh
  have hd := (Complex.exp_two_pi_mul_I_mul_div_eq_one_iff (k:=1) (N:=n) (NeZero.ne n)).1 (by simpa using hh)
  have h1 := Nat.dvd_one.1 hd
  omega
open RationalFilter.Examples
noncomputable def ψ4 (i : Fin 4) : AddChar (F4 i) ℂ := standardAddChar (p4 i)
noncomputable def ψ5 (i : Fin 5) : AddChar (F5 i) ℂ := standardAddChar (p5 i)
theorem ψ4_nontrivial : ∀ i,ψ4 i≠1 := fun i=>standardAddChar_nontrivial (p4 i) (by fin_cases i <;> decide)
theorem ψ5_nontrivial : ∀ i,ψ5 i≠1 := fun i=>standardAddChar_nontrivial (p5 i) (by fin_cases i <;> decide)
theorem concrete_row4 : ExamplesTrace.row4 ψ4=-1 := ExamplesTrace.row4_exact ψ4 ψ4_nontrivial
theorem concrete_row5 : ExamplesTrace.row5 ψ5=-12 := ExamplesTrace.row5_exact ψ5 ψ5_nontrivial
end RationalTrace

#print axioms RationalTrace.lam_zero
#print axioms RationalTrace.lam_add
#print axioms RationalTrace.lam_nonzero
#print axioms RationalTrace.tr_zero
#print axioms RationalTrace.tr_invariant
#print axioms RationalTrace.stratum_mem
#print axioms RationalTrace.sum_scaled_nonzero
#print axioms RationalTrace.stratum_trace_sum
#print axioms RationalTrace.orbit_self
#print axioms RationalTrace.orbit_eq_of_mem
#print axioms RationalTrace.orbit_tr_const
#print axioms RationalTrace.orbitValue_repr
#print axioms RationalTrace.orbitSets_union
#print axioms RationalTrace.orbitSets_disjoint
#print axioms RationalTrace.orbitSize_pos
#print axioms RationalTrace.orbitSize_eq
#print axioms RationalTrace.stratum_row_formula
#print axioms RationalTrace.ExamplesTrace.rationalSupports_list
#print axioms RationalTrace.ExamplesTrace.jointSupports_list
#print axioms RationalTrace.ExamplesTrace.rational_support_filter
#print axioms RationalTrace.ExamplesTrace.joint4_support_filter
#print axioms RationalTrace.ExamplesTrace.joint5_support_filter
#print axioms RationalTrace.ExamplesTrace.row4_exact
#print axioms RationalTrace.ExamplesTrace.row5_exact
#print axioms RationalTrace.standardAddChar_nontrivial
#print axioms RationalTrace.concrete_row4
#print axioms RationalTrace.concrete_row5
