import BarthLattice
import Mathlib.GroupTheory.Perm.Centralizer
open scoped BigOperators
namespace Barth

section ActualLocal
variable (p:ℕ) [Fact p.Prime]

theorem integer_unit_factor (x:ℤ) (hx:x≠0) :
    ∃ u:ℤ, ¬(p:ℤ)∣u ∧ x=(p:ℤ)^(padicValNat p x.natAbs)*u := by
  have hd : (p:ℤ)^(padicValNat p x.natAbs) ∣ x := by
    apply Int.natAbs_dvd_natAbs.mp
    simpa only [Int.natAbs_pow,Int.natAbs_natCast] using
      (pow_padicValNat_dvd (p:=p) (n:=x.natAbs))
  obtain ⟨u,hu⟩:=hd
  refine ⟨u,?_,hu⟩
  intro hpu
  obtain ⟨v,hv⟩:=hpu
  have he : (p:ℤ)^(padicValNat p x.natAbs+1) ∣ x := by
    refine ⟨v,?_⟩
    calc
      x = (p:ℤ)^(padicValNat p x.natAbs)*u := hu
      _ = (p:ℤ)^(padicValNat p x.natAbs+1)*v := by rw [hv,pow_succ]; ring
  have hnat := Int.natAbs_dvd_natAbs.mpr he
  simp only [Int.natAbs_pow,Int.natAbs_natCast] at hnat
  exact pow_succ_padicValNat_not_dvd (Int.natAbs_ne_zero.mpr hx) hnat

theorem actual_columns_local_pair (M:AddSubgroup Vec) (c0 c1 j0 j1:ℤ)
    (hc0:c0≠0) (hc1:c1≠0) (hj:j1≠j0)
    (he:padicValNat p c0.natAbs ≤ padicValNat p c1.natAbs)
    (h0:col c0 j0∈M) (h1:col c1 j1∈M) :
    ∃ F:LocalPair M p,
      F.e0=padicValNat p c0.natAbs ∧
      F.e1=padicValNat p c1.natAbs ∧
      F.d=padicValNat p (j1-j0).natAbs ∧ F.j0=j0 ∧ F.j1=j1 := by
  obtain ⟨u0,hu0,hf0⟩:=integer_unit_factor p c0 hc0
  obtain ⟨u1,hu1,hf1⟩:=integer_unit_factor p c1 hc1
  obtain ⟨v,hv,hfv⟩:=integer_unit_factor p (j1-j0) (sub_ne_zero.mpr hj)
  refine ⟨⟨_,_,_,he,u0,u1,v,j0,j1,hu0,hu1,hv,hfv,?_,?_⟩,rfl,rfl,rfl,rfl,rfl⟩
  · rw [←hf0]; exact h0
  · rw [←hf1]; exact h1

theorem integer_power_dvd (x:ℤ) (e:ℕ) (h:e≤padicValNat p x.natAbs) :
    (p:ℤ)^e ∣ x := by
  apply Int.natAbs_dvd_natAbs.mp
  simpa only [Int.natAbs_pow,Int.natAbs_natCast] using
    (padicValNat_dvd_iff (p:=p) e x.natAbs).2 (Or.inr h)

/-- Actual integer columns with prime valuations bounded by those of the
    two target coordinates yield an explicit LocalPair certificate. -/
theorem local_pair_from_valuations (M:AddSubgroup Vec) (c0 c1 j0 j1:ℤ)
    (hc0:c0≠0) (hc1:c1≠0) (hj:j1≠j0)
    (he:padicValNat p c0.natAbs≤padicValNat p c1.natAbs)
    (h0:col c0 j0∈M) (h1:col c1 j1∈M) (n:ℤ)
    (hx:padicValNat p c0.natAbs≤padicValNat p (n-1).natAbs)
    (hy:padicValNat p c1.natAbs+padicValNat p (j1-j0).natAbs≤
        padicValNat p ((vStar n).2-j0*(vStar n).1).natAbs)
    (hd:padicValNat p c1.natAbs+padicValNat p (j1-j0).natAbs≤
        padicValNat p (indexD n).natAbs) :
    ∃ F:LocalPair M p,F.rep (vStar n) ∧ F.rep (axis (indexD n)) := by
  obtain ⟨F,he0,he1,hdd,hj0,hj1⟩ := actual_columns_local_pair p M c0 c1 j0 j1 hc0 hc1 hj he h0 h1
  refine ⟨F,?_,?_⟩
  · unfold LocalPair.rep
    rw [he0,he1,hdd,hj0]
    exact ⟨integer_power_dvd p _ _ hx,integer_power_dvd p _ _ hy⟩
  · unfold LocalPair.rep
    rw [he0,he1,hdd,hj0]
    change (p:ℤ) ^ padicValNat p c0.natAbs ∣ 0 ∧
      (p:ℤ) ^ (padicValNat p c1.natAbs+padicValNat p (j1-j0).natAbs) ∣ indexD n-j0*0
    simp only [mul_zero,sub_zero]
    exact ⟨dvd_zero _,integer_power_dvd p _ _ hd⟩

end ActualLocal

section DerangementClass

def DerangementType (n:ℕ) (ty:Multiset ℕ) : Prop :=
  ty.sum = n ∧ ∀ a∈ty,2≤a

def classCount (n:ℕ) (ty:Multiset ℕ) : ℕ :=
  (Finset.univ.filter (fun g:Equiv.Perm (Fin n) => g.cycleType = ty)).card

def momentLattice (n:ℕ) : AddSubgroup Vec :=
  AddSubgroup.closure {v | ∃ ty:Multiset ℕ, DerangementType n ty ∧
     v=col (classCount n ty) (ty.count 2)}

theorem class_nonfixed {n:ℕ} {ty:Multiset ℕ} (h:DerangementType n ty)
    {g:Equiv.Perm (Fin n)} (hg:g.cycleType=ty) (a:Fin n) : g a≠a := by
  have hsum:=Equiv.Perm.sum_cycleType g
  rw [hg,h.1] at hsum
  have he:g.support=Finset.univ:=Finset.eq_univ_of_card _ (by simpa using hsum.symm)
  exact Equiv.Perm.mem_support.mp (he ▸ Finset.mem_univ a)

theorem classCount_pos {n:ℕ} {ty:Multiset ℕ} (h:DerangementType n ty) :
    0<classCount n ty := by
  apply Nat.pos_of_ne_zero
  intro hc
  have hh := (Equiv.Perm.card_of_cycleType_eq_zero_iff (Fin n) (m:=ty)).1 hc
  exact hh ⟨by rw [Fintype.card_fin,h.1], h.2⟩

def cycleDen (ty:Multiset ℕ) : ℕ :=
  ty.prod * ∏ a∈ty.toFinset, Nat.factorial (ty.count a)

theorem actual_class_factorial {n:ℕ} {ty:Multiset ℕ} (h:DerangementType n ty) :
    classCount n ty * cycleDen ty = Nat.factorial n := by
  have hh:=Equiv.Perm.card_of_cycleType_mul_eq (Fin n) ty
  rw [Fintype.card_fin, h.1, Nat.sub_self,Nat.factorial_zero,one_mul,
    if_pos ⟨Nat.le_refl _,h.2⟩] at hh
  exact hh

theorem actual_class_column_mem {n:ℕ} {ty:Multiset ℕ} (h:DerangementType n ty) :
    col (classCount n ty) (ty.count 2)∈momentLattice n :=
  AddSubgroup.subset_closure ⟨ty,h,rfl⟩

theorem cycleDen_replicate (p t:ℕ) :
    cycleDen (Multiset.replicate t p) = p^t * Nat.factorial t := by
  unfold cycleDen
  simp only [Multiset.prod_replicate,Multiset.toFinset_replicate]
  by_cases ht:t=0
  · simp [ht]
  · simp [ht,Multiset.count_replicate]

theorem cycleDen_add_disjoint (ty mu:Multiset ℕ) (hd:Disjoint ty.toFinset mu.toFinset) :
    cycleDen (ty+mu)=cycleDen ty*cycleDen mu := by
  unfold cycleDen
  rw [Multiset.prod_add,Multiset.toFinset_add,Finset.prod_union hd]
  have h₁:(∏ a∈ty.toFinset,Nat.factorial ((ty+mu).count a))=
      (∏ a∈ty.toFinset,Nat.factorial (ty.count a)) := by
    apply Finset.prod_congr rfl
    intro a ha
    have hn:a∉mu:=by
      intro h
      exact (Finset.disjoint_left.mp hd ha) (Multiset.mem_toFinset.mpr h)
    rw [Multiset.count_add,Multiset.count_eq_zero_of_notMem hn,add_zero]
  have h₂:(∏ a∈mu.toFinset,Nat.factorial ((ty+mu).count a))=
      (∏ a∈mu.toFinset,Nat.factorial (mu.count a)) := by
    apply Finset.prod_congr rfl
    intro a ha
    have hn:a∉ty:=by
      intro h
      exact (Finset.disjoint_left.mp hd.symm ha) (Multiset.mem_toFinset.mpr h)
    rw [Multiset.count_add,Multiset.count_eq_zero_of_notMem hn,zero_add]
  rw [h₁,h₂]
  ring

theorem cycleDen_single (a:ℕ) : cycleDen ({a}:Multiset ℕ)=a := by
  simp [cycleDen,Multiset.count_singleton]

theorem cycleDen_two_distinct (a b:ℕ) (hab:a≠b) :
    cycleDen (({a}:Multiset ℕ)+{b})=a*b := by
  rw [cycleDen_add_disjoint,cycleDen_single,cycleDen_single]
  simpa using hab

theorem cycleDen_two_same (a:ℕ) : cycleDen (({a}:Multiset ℕ)+{a})=2*a^2 := by
  have he : ({a}:Multiset ℕ)+{a}=Multiset.replicate 2 a := by rfl
  rw [he,cycleDen_replicate]
  norm_num [Nat.factorial]
  ring

theorem class_valuation_actual {p n:ℕ} [Fact p.Prime] {ty:Multiset ℕ}
    (h:DerangementType n ty) (t r s e u:ℕ) (hn:n=p*t+r) (hr:r<p)
    (hu:0<u) (hunit:¬p∣u)
    (hden:cycleDen ty=p^e*Nat.factorial s*u) :
    padicValNat p (classCount n ty)+e+padicValNat p (Nat.factorial s) =
      t+padicValNat p (Nat.factorial t) := by
  apply class_valuation_general p t r s e _ u hr (classCount_pos h) hu hunit
  have hh:=actual_class_factorial h
  rw [←hn]
  rwa [hden] at hh

theorem class_type_replicate_append {p t n:ℕ} {tail:Multiset ℕ}
    (hp:2≤p) (h:∀ a∈tail,2≤a) (hs:n=t*p+tail.sum) :
    DerangementType n (Multiset.replicate t p+tail) := by
  constructor
  · simp [Multiset.sum_add,Multiset.sum_replicate,hs]
  · intro a ha
    rcases Multiset.mem_add.mp ha with ha|ha
    · exact (Multiset.mem_replicate.mp ha).2 ▸ hp
    · exact h a ha

theorem cycleDen_append_prime {p t:ℕ} {tail:Multiset ℕ} (h:p∉tail) :
    cycleDen (Multiset.replicate t p+tail)=p^t*Nat.factorial t*cycleDen tail := by
  rw [cycleDen_add_disjoint,cycleDen_replicate]
  apply Finset.disjoint_left.mpr
  intro a ha hb
  have he: a=p := (Multiset.mem_replicate.mp (Multiset.mem_toFinset.mp ha)).2
  exact h (he ▸ Multiset.mem_toFinset.mp hb)

theorem class_valuation_remainder_ge_four (p t r:ℕ) [Fact p.Prime]
    (hr:4≤r) (hrp:r<p) :
    ∃ F:LocalPair (momentLattice (p*t+r)) p,
      F.rep (vStar (p*t+r)) ∧ F.rep (axis (indexD (p*t+r))) := by
  have hp:5≤p:=by omega
  let tail0:Multiset ℕ:={r}
  let tail1:Multiset ℕ:=({2}:Multiset ℕ)+{r-2}
  let A:=Multiset.replicate t p+tail0
  let B:=Multiset.replicate t p+tail1
  have hA:DerangementType (p*t+r) A := by
    apply class_type_replicate_append (by omega : 2≤p)
    · simp [tail0]
      omega
    · simp [tail0,Nat.mul_comm p t]
  have hB:DerangementType (p*t+r) B := by
    apply class_type_replicate_append (by omega : 2≤p)
    · intro a ha
      simp [tail1] at ha
      rcases ha with h|h <;> omega
    · simp [tail1,Nat.mul_comm p t]
      omega
  have h0p:p∉tail0:=by simp [tail0]; omega
  have h1p:p∉tail1:=by simp [tail1]; omega
  have hdenA:cycleDen A = p^t*Nat.factorial t*r := by
    change cycleDen (Multiset.replicate t p+tail0) = _
    rw [cycleDen_append_prime h0p]
    simp [tail0,cycleDen_single]
  have hdenB : cycleDen B = p^t*Nat.factorial t*cycleDen tail1 := by
    change cycleDen (Multiset.replicate t p+tail1) = _
    rw [cycleDen_append_prime h1p]
  have htail : 0<cycleDen tail1 ∧ ¬ p∣cycleDen tail1 := by
    have hp' := Fact.out (p:=Nat.Prime p)
    by_cases hh:r=4
    · have he:cycleDen tail1=8:=by change cycleDen (({2}:Multiset ℕ)+{r-2})=8; rw [hh]; change cycleDen (({2}:Multiset ℕ)+{2})=8; rw [cycleDen_two_same]; decide
      rw [he]
      refine ⟨by decide,?_⟩
      intro hd
      have h: p∣ 2*2*2:=by simpa using hd
      rcases hp'.dvd_mul.mp h with h|h
      · rcases hp'.dvd_mul.mp h with h|h <;> have := Nat.le_of_dvd (by decide : 0<2) h <;> omega
      · have := Nat.le_of_dvd (by decide : 0<2) h
        omega
    · have he:cycleDen tail1=2*(r-2):=by change cycleDen (({2}:Multiset ℕ)+{r-2})=2*(r-2); rw [cycleDen_two_distinct]; omega
      rw [he]
      refine ⟨by omega,?_⟩
      intro hd
      rcases hp'.dvd_mul.mp hd with h|h
      · have := Nat.le_of_dvd (by decide : 0<2) h
        omega
      · have := Nat.le_of_dvd (by omega : 0<r-2) h
        omega
  have hn0:¬p∣r:=fun h=>by have := Nat.le_of_dvd (by omega : 0<r) h; omega
  have valA:padicValNat p (classCount (p*t+r) A)=0 := by
    have hh:=class_valuation_actual hA t r t t r rfl hrp (by omega) hn0 hdenA
    omega
  have valB:padicValNat p (classCount (p*t+r) B)=0 := by
    have hh:=class_valuation_actual hB t r t t (cycleDen tail1) rfl hrp htail.1 htail.2 hdenB
    omega
  have jA:A.count 2=0:=by
    simp [A,tail0,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega,show 2≠r by omega]
  have jB:B.count 2=if r=4 then 2 else 1 := by
    simp [B,tail1,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega,Multiset.count_singleton]
    split <;> split <;> omega
  have hjunit : padicValNat p ((B.count 2:ℤ)-(A.count 2:ℤ)).natAbs=0 := by
    rw [jA,jB]
    simp only [Nat.cast_zero,sub_zero,Int.natAbs_natCast]
    apply padicValNat.eq_zero_of_not_dvd
    intro hd
    have hpos:0<(if r=4 then 2 else 1):=by split <;> omega
    have hh:=Nat.le_of_dvd hpos hd
    split at hh <;> omega
  have hj:(B.count 2:ℤ)≠(A.count 2:ℤ):=by rw [jA,jB]; split <;> omega
  have valA' : padicValNat p (classCount (p*t+r) A:ℤ).natAbs=0 := by simpa using valA
  have valB' : padicValNat p (classCount (p*t+r) B:ℤ).natAbs=0 := by simpa using valB
  exact local_pair_from_valuations p _ _ _ _ _
    (by exact_mod_cast (classCount_pos hA).ne')
    (by exact_mod_cast (classCount_pos hB).ne') hj
    (by rw [valA',valB']) (actual_class_column_mem hA) (actual_class_column_mem hB)
    _ (by rw [valA']; omega) (by rw [valB',hjunit]; omega) (by rw [valB',hjunit]; omega)

end DerangementClass

end Barth

#print axioms Barth.integer_unit_factor
#print axioms Barth.actual_columns_local_pair
#print axioms Barth.integer_power_dvd
#print axioms Barth.local_pair_from_valuations
#print axioms Barth.class_nonfixed
#print axioms Barth.classCount_pos
#print axioms Barth.actual_class_factorial
#print axioms Barth.actual_class_column_mem
#print axioms Barth.cycleDen_replicate
#print axioms Barth.cycleDen_add_disjoint
#print axioms Barth.cycleDen_single
#print axioms Barth.cycleDen_two_distinct
#print axioms Barth.cycleDen_two_same
#print axioms Barth.class_valuation_actual
#print axioms Barth.class_type_replicate_append
#print axioms Barth.cycleDen_append_prime
#print axioms Barth.class_valuation_remainder_ge_four
