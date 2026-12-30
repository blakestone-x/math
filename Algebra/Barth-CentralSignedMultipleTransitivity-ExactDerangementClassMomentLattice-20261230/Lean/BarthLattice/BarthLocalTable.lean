import BarthClasses
open scoped BigOperators
namespace Barth

section Remaining

theorem vStar_residual_twice (n j:ℤ) :
    2*((vStar n).2-j*(vStar n).1)=-(n-1)*(n*(n-3)+2*j) := by
  change 2*(-(n-3)*halfPair n-j*(n-1))=_
  linear_combination -(n-3)*halfPair_twice n

theorem halfD_twice (n:ℤ) : 2*halfD n=n*(n-1)*(n-2)*(n-3) := by
  unfold halfD
  linear_combination (n-2)*(n-3)*halfPair_twice n

theorem odd_power_cancel_two (p e:ℕ) [Fact p.Prime] (hp:3≤p) (x:ℤ)
    (h:(p:ℤ)^e∣2*x) : (p:ℤ)^e∣x := by
  have hcop:p.Coprime 2 := (Fact.out (p:=Nat.Prime p)).coprime_iff_not_dvd.mpr
    (fun hh=>by have := Nat.le_of_dvd (by decide : 0<2) hh; omega)
  apply Int.natAbs_dvd_natAbs.mp
  have hh:=Int.natAbs_dvd_natAbs.mpr h
  simp only [Int.natAbs_pow,Int.natAbs_natCast,Int.natAbs_mul] at hh ⊢
  exact (hcop.pow_left e).dvd_of_dvd_mul_left hh

theorem indexD_of_two_dvd (p e:ℕ) [Fact p.Prime] (hp:3≤p) (n:ℤ)
    (h:(p:ℤ)^e∣n*(n-1)*(n-2)*(n-3)) : (p:ℤ)^e∣indexD n := by
  have hh:(p:ℤ)^e∣halfD n := odd_power_cancel_two p e hp _ (by rw [halfD_twice]; exact h)
  unfold indexD
  split
  · exact hh
  · exact dvd_mul_of_dvd_right hh _

theorem actual_pair_from_dvd {p n:ℕ} [Fact p.Prime] {A B:Multiset ℕ}
    (hA:DerangementType n A) (hB:DerangementType n B)
    (a b d:ℕ)
    (ea:padicValNat p (classCount n A)=a)
    (eb:padicValNat p (classCount n B)=b)
    (hord:a≤b)
    (hj:(B.count 2:ℤ)≠A.count 2)
    (ed:padicValNat p ((B.count 2:ℤ)-A.count 2).natAbs=d)
    (hx:(p:ℤ)^a∣(n:ℤ)-1)
    (hy:(p:ℤ)^(b+d)∣(vStar n).2-(A.count 2:ℤ)*(vStar n).1)
    (hd:(p:ℤ)^(b+d)∣indexD n) :
    ∃ F:LocalPair (momentLattice n) p,
      F.rep (vStar n) ∧ F.rep (axis (indexD n)) := by
  have ea' : padicValNat p (classCount n A:ℤ).natAbs=a:=by simpa using ea
  have eb' : padicValNat p (classCount n B:ℤ).natAbs=b:=by simpa using eb
  obtain ⟨F,he0,he1,hdd,hj0,_⟩:=actual_columns_local_pair p (momentLattice n)
    (classCount n A) (classCount n B) (A.count 2) (B.count 2)
    (by exact_mod_cast (classCount_pos hA).ne')
    (by exact_mod_cast (classCount_pos hB).ne') hj
    (by rw [ea',eb']; exact hord) (actual_class_column_mem hA) (actual_class_column_mem hB)
  refine ⟨F,?_,?_⟩
  · unfold LocalPair.rep
    rw [he0,he1,hdd,hj0,ea',eb',ed]
    exact ⟨hx,hy⟩
  · unfold LocalPair.rep
    rw [he0,he1,hdd,hj0,ea',eb',ed]
    change (p:ℤ)^a∣0 ∧ (p:ℤ)^(b+d)∣indexD n-(A.count 2:ℤ)*0
    simp only [mul_zero,sub_zero]
    exact ⟨dvd_zero _,hd⟩

theorem class_val_drop_one {p n:ℕ} [Fact p.Prime] {ty:Multiset ℕ}
    (h:DerangementType n ty) (t r u:ℕ) (ht:1≤t) (hn:n=p*t+r) (hr:r<p)
    (hu:0<u) (hunit:¬p∣u) (hden:cycleDen ty=p^(t-1)*Nat.factorial (t-1)*u) :
    padicValNat p (classCount n ty)=1+padicValNat p t := by
  apply class_valuation_1 p t r _ u ht hr (classCount_pos h) hu hunit
  rw [←hn]
  have hh:=actual_class_factorial h
  rwa [hden] at hh

theorem class_val_no_drop {p n:ℕ} [Fact p.Prime] {ty:Multiset ℕ}
    (h:DerangementType n ty) (t r u:ℕ) (hn:n=p*t+r) (hr:r<p)
    (hu:0<u) (hunit:¬p∣u) (hden:cycleDen ty=p^t*Nat.factorial t*u) :
    padicValNat p (classCount n ty)=0 := by
  have hh:=class_valuation_actual h t r t t u hn hr hu hunit hden
  omega

theorem oddprime_two_unit (p:ℕ) [Fact p.Prime] (hp:3≤p) : ¬p∣2 :=
  fun h=>by have := Nat.le_of_dvd (by decide : 0<2) h; omega

theorem power_dvd_pt (p t:ℕ) [Fact p.Prime] :
    (p:ℤ)^(1+padicValNat p t)∣(p:ℤ)*t := by
  have hh:(p:ℤ)^(padicValNat p t)∣(t:ℤ) := by
    apply Int.natAbs_dvd_natAbs.mp
    simpa using (pow_padicValNat_dvd (p:=p) (n:=t))
  obtain ⟨k,hk⟩:=hh
  refine ⟨k,?_⟩
  rw [pow_add, pow_one]
  calc (p:ℤ)*(t:ℤ)=(p:ℤ)*((p:ℤ)^(padicValNat p t)*k):= congrArg ((p:ℤ)*·) hk
       _ = (p:ℤ)*(p:ℤ)^(padicValNat p t)*k := by ring

theorem indexD_dvd_factor (p e r:ℕ) [Fact p.Prime] (hp:3≤p) (hr:r≤3) (n:ℤ)
    (h:(p:ℤ)^e∣n-r) : (p:ℤ)^e∣indexD n := by
  apply indexD_of_two_dvd p e hp
  have hrs:r=0∨r=1∨r=2∨r=3:=by omega
  rcases hrs with h0|h1|h2|h3
  · subst r
    simp at h
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left h _) _) _
  · subst r
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right h n) _) _
  · subst r
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right h (n*(n-1))) _
  · subst r
    exact dvd_mul_of_dvd_right h _

theorem residual_dvd_odd (p e r:ℕ) [Fact p.Prime] (hp:3≤p) (hr:r≤3) (n:ℤ)
    (h:(p:ℤ)^e∣n-r) :
    (p:ℤ)^e∣(vStar n).2-(if r=2 then 1 else 0)*(vStar n).1 := by
  apply odd_power_cancel_two p e hp
  rw [vStar_residual_twice]
  have hrs:r=0∨r=1∨r=2∨r=3:=by omega
  rcases hrs with h0|h1|h2|h3
  · subst r
    simp at h
    simp only [Nat.reduceEqDiff,if_false,mul_zero,add_zero]
    exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_left h _) _
  · subst r
    simp only [Nat.reduceEqDiff,if_false,mul_zero,add_zero]
    exact dvd_mul_of_dvd_left (dvd_neg.mpr h) _
  · subst r
    change (p:ℤ)^e ∣ -(n-1)*(n*(n-3)+2)
    have he:-(n-1)*(n*(n-3)+2)=-(n-1)^2*(n-2):=by ring
    rw [he]
    exact dvd_mul_of_dvd_right h _
  · subst r
    simp only [Nat.reduceEqDiff,if_false,mul_zero,add_zero]
    exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right h _) _

theorem prime_unit_tail_two (p a b:ℕ) [Fact p.Prime] (hp:3≤p)
    (ha:0<a) (hb:0<b) (ha':¬p∣a) (hb':¬p∣b) :
    0<cycleDen (({a}:Multiset ℕ)+{b}) ∧ ¬p∣cycleDen (({a}:Multiset ℕ)+{b}) := by
  have hp' := Fact.out (p:=Nat.Prime p)
  by_cases he:a=b
  · subst b
    rw [cycleDen_two_same]
    refine ⟨by positivity,?_⟩
    intro hh
    rcases hp'.dvd_mul.mp hh with hh|hh
    · exact oddprime_two_unit p hp hh
    · exact ha' (hp'.dvd_of_dvd_pow hh)
  · rw [cycleDen_two_distinct _ _ he]
    exact ⟨Nat.mul_pos ha hb,fun hh=> (hp'.dvd_mul.mp hh).elim ha' hb'⟩

theorem class_type_prime_pair {p t r a b:ℕ} (hp:2≤p) (ha:2≤a) (hb:2≤b)
    (h:a+b=p+r) (ht:1≤t) :
    DerangementType (p*t+r) (Multiset.replicate (t-1) p+({a}+{b})) := by
  apply class_type_replicate_append hp
  · intro i hi
    simp at hi
    rcases hi with hi|hi <;> omega
  · simp only [Multiset.sum_add,Multiset.sum_singleton]
    rw [h, Nat.sub_mul, Nat.one_mul,Nat.mul_comm p t]
    have hle:=Nat.mul_le_mul_right p ht
    omega

theorem class_type_prime_single {p t r a:ℕ} (hp:2≤p) (ha:2≤a)
    (h:a=p+r) (ht:1≤t) :
    DerangementType (p*t+r) (Multiset.replicate (t-1) p+{a}) := by
  apply class_type_replicate_append hp
  · simp
    exact ha
  · rw [Multiset.sum_singleton,h,Nat.sub_mul,Nat.one_mul,Nat.mul_comm p t]
    have hle:=Nat.mul_le_mul_right p ht
    omega

theorem actual_pair_odd_remainder {p n t r:ℕ} [Fact p.Prime] (hp:3≤p)
    (hr:r≤3) (hn:n=p*t+r) {A B:Multiset ℕ}
    (hA:DerangementType n A) (hB:DerangementType n B)
    (ea:padicValNat p (classCount n A)=if r=1 then 1+padicValNat p t else 0)
    (eb:padicValNat p (classCount n B)=1+padicValNat p t)
    (ja:A.count 2=if r=2 then 1 else 0)
    (hj:(B.count 2:ℤ)≠A.count 2)
    (ed:padicValNat p ((B.count 2:ℤ)-A.count 2).natAbs=0) :
    ∃ F:LocalPair (momentLattice n) p,
      F.rep (vStar n) ∧ F.rep (axis (indexD n)) := by
  have hh:(p:ℤ)^(1+padicValNat p t)∣(n:ℤ)-r:=by
    rw [hn,Nat.cast_add,Nat.cast_mul,add_sub_cancel_right]
    exact power_dvd_pt p t
  apply actual_pair_from_dvd hA hB _ _ 0 ea eb (by split <;> omega) hj ed
  · split
    · rename_i he
      simpa [he] using hh
    · simp
  · rw [ja,Nat.add_zero]
    simpa only [Nat.cast_ite,Nat.cast_one,Nat.cast_zero] using residual_dvd_odd p _ r hp hr n hh
  · rw [Nat.add_zero]
    exact indexD_dvd_factor p _ r hp hr n hh

theorem odd_case_one (p t:ℕ) [Fact p.Prime] (hp:3≤p) (ht:1≤t) :
    ∃ F:LocalPair (momentLattice (p*t+1)) p,
      F.rep (vStar (p*t+1)) ∧ F.rep (axis (indexD (p*t+1))) := by
  let A:=Multiset.replicate (t-1) p+({p+1}:Multiset ℕ)
  let tail:Multiset ℕ:=({2}:Multiset ℕ)+{p-1}
  let B:=Multiset.replicate (t-1) p+tail
  have hA:DerangementType (p*t+1) A:=class_type_prime_single (by omega) (by omega) rfl ht
  have hB:DerangementType (p*t+1) B:=class_type_prime_pair (by omega) (by omega) (by omega) (by omega) ht
  have h0:p∉({p+1}:Multiset ℕ):=by simp
  have h1:p∉tail:=by simp [tail]; omega
  have hdenA:cycleDen A=p^(t-1)*Nat.factorial (t-1)*(p+1):=by
    change cycleDen (Multiset.replicate (t-1) p+{p+1})=_
    rw [cycleDen_append_prime h0,cycleDen_single]
  have hdenB:cycleDen B=p^(t-1)*Nat.factorial (t-1)*cycleDen tail:=by
    change cycleDen (Multiset.replicate (t-1) p+tail)=_
    exact cycleDen_append_prime h1
  have hp':Nat.Prime p:=Fact.out
  have hu0:¬p∣p+1:=fun h=>by
    have he:=Nat.dvd_sub h (dvd_refl p)
    have he':p+1-p=1:=by omega
    exact hp'.not_dvd_one (he' ▸ he)
  have hu1:¬p∣p-1:=fun h=>by have := Nat.le_of_dvd (by omega:0<p-1) h; omega
  have htu:=prime_unit_tail_two p 2 (p-1) hp (by omega) (by omega) (oddprime_two_unit p hp) hu1
  have valA:=class_val_drop_one hA t 1 (p+1) ht rfl (by omega) (by omega) hu0 hdenA
  have valB:=class_val_drop_one hB t 1 (cycleDen tail) ht rfl (by omega) htu.1 htu.2 hdenB
  have jA:A.count 2=0:=by simp [A,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega,show 2≠p+1 by omega]
  have jB:B.count 2=if p=3 then 2 else 1:=by
    simp [B,tail,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega,Multiset.count_singleton]
    split <;> split <;> omega
  have hj:(B.count 2:ℤ)≠A.count 2:=by rw [jA,jB]; split <;> omega
  have ed:padicValNat p ((B.count 2:ℤ)-A.count 2).natAbs=0:=by
    rw [jA,jB]
    simp only [Nat.cast_zero,sub_zero,Int.natAbs_natCast]
    split
    · exact padicValNat.eq_zero_of_not_dvd (oddprime_two_unit p hp)
    · exact padicValNat.eq_zero_of_not_dvd hp'.not_dvd_one
  exact actual_pair_odd_remainder hp (by decide : 1≤3) rfl hA hB
    (by simpa using valA) valB (by simpa using jA) hj ed

theorem odd_case_two (p t:ℕ) [Fact p.Prime] (hp:3≤p) (ht:1≤t) :
    ∃ F:LocalPair (momentLattice (p*t+2)) p,
      F.rep (vStar (p*t+2)) ∧ F.rep (axis (indexD (p*t+2))) := by
  let A:=Multiset.replicate t p+({2}:Multiset ℕ)
  let B:=Multiset.replicate (t-1) p+({p+2}:Multiset ℕ)
  have hA:DerangementType (p*t+2) A:=by
    apply class_type_replicate_append (by omega : 2≤p)
    · simp
    · simp [Nat.mul_comm p t]
  have hB:DerangementType (p*t+2) B:=class_type_prime_single (by omega) (by omega) rfl ht
  have h0:p∉({2}:Multiset ℕ):=by simp; omega
  have h1:p∉({p+2}:Multiset ℕ):=by simp
  have hdenA:cycleDen A=p^t*Nat.factorial t*2:=by
    change cycleDen (Multiset.replicate t p+{2})=_
    rw [cycleDen_append_prime h0,cycleDen_single]
  have hdenB:cycleDen B=p^(t-1)*Nat.factorial (t-1)*(p+2):=by
    change cycleDen (Multiset.replicate (t-1) p+{p+2})=_
    rw [cycleDen_append_prime h1,cycleDen_single]
  have hp':Nat.Prime p:=Fact.out
  have hu:¬p∣p+2:=fun hh=>by
    have he:=Nat.dvd_sub hh (dvd_refl p)
    have he':p+2-p=2:=by omega
    exact oddprime_two_unit p hp (he' ▸ he)
  have valA:=class_val_no_drop hA t 2 2 rfl (by omega) (by decide) (oddprime_two_unit p hp) hdenA
  have valB:=class_val_drop_one hB t 2 (p+2) ht rfl (by omega) (by omega) hu hdenB
  have jA:A.count 2=1:=by simp [A,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega]
  have jB:B.count 2=0:=by simp [B,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega,show p≠0 by omega]
  have hj:(B.count 2:ℤ)≠A.count 2:=by rw [jA,jB]; decide
  have ed:padicValNat p ((B.count 2:ℤ)-A.count 2).natAbs=0:=by
    rw [jA,jB]
    change padicValNat p 1=0
    exact padicValNat.eq_zero_of_not_dvd hp'.not_dvd_one
  exact actual_pair_odd_remainder hp (by decide : 2≤3) rfl hA hB
    (by simpa using valA) valB (by simpa using jA) hj ed

theorem odd_case_three (p t:ℕ) [Fact p.Prime] (hp:5≤p) (ht:1≤t) :
    ∃ F:LocalPair (momentLattice (p*t+3)) p,
      F.rep (vStar (p*t+3)) ∧ F.rep (axis (indexD (p*t+3))) := by
  let A:=Multiset.replicate t p+({3}:Multiset ℕ)
  let tail:Multiset ℕ:=({2}:Multiset ℕ)+{p+1}
  let B:=Multiset.replicate (t-1) p+tail
  have hA:DerangementType (p*t+3) A:=by
    apply class_type_replicate_append (by omega : 2≤p)
    · simp
    · simp [Nat.mul_comm p t]
  have hB:DerangementType (p*t+3) B:=class_type_prime_pair (by omega) (by omega) (by omega) (by omega) ht
  have h0:p∉({3}:Multiset ℕ):=by simp; omega
  have h1:p∉tail:=by simp [tail]; omega
  have hdenA:cycleDen A=p^t*Nat.factorial t*3:=by
    change cycleDen (Multiset.replicate t p+{3})=_
    rw [cycleDen_append_prime h0,cycleDen_single]
  have hdenB:cycleDen B=p^(t-1)*Nat.factorial (t-1)*cycleDen tail:=by
    change cycleDen (Multiset.replicate (t-1) p+tail)=_
    exact cycleDen_append_prime h1
  have hp':Nat.Prime p:=Fact.out
  have hu0:¬p∣3:=fun h=>by have := Nat.le_of_dvd (by decide:0<3) h; omega
  have hu1:¬p∣p+1:=fun h=>by
    have he:=Nat.dvd_sub h (dvd_refl p)
    have he':p+1-p=1:=by omega
    exact hp'.not_dvd_one (he' ▸ he)
  have htu:=prime_unit_tail_two p 2 (p+1) (by omega) (by omega) (by omega) (oddprime_two_unit p (by omega)) hu1
  have valA:=class_val_no_drop hA t 3 3 rfl (by omega) (by decide) hu0 hdenA
  have valB:=class_val_drop_one hB t 3 (cycleDen tail) ht rfl (by omega) htu.1 htu.2 hdenB
  have jA:A.count 2=0:=by simp [A,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega]
  have jB:B.count 2=1:=by
    simp [B,tail,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega, show 2≠p+1 by omega]
  have hj:(B.count 2:ℤ)≠A.count 2:=by rw [jA,jB]; decide
  have ed:padicValNat p ((B.count 2:ℤ)-A.count 2).natAbs=0:=by
    rw [jA,jB]
    change padicValNat p 1=0
    exact padicValNat.eq_zero_of_not_dvd hp'.not_dvd_one
  exact actual_pair_odd_remainder (by omega) (by decide : 3≤3) rfl hA hB
    (by simpa using valA) valB (by simpa using jA) hj ed

theorem odd_case_zero_large (p t:ℕ) [Fact p.Prime] (hp:5≤p) (ht:1≤t) :
    ∃ F:LocalPair (momentLattice (p*t)) p,
      F.rep (vStar (p*t)) ∧ F.rep (axis (indexD (p*t))) := by
  let A:=Multiset.replicate t p
  let tail:Multiset ℕ:=({2}:Multiset ℕ)+{p-2}
  let B:=Multiset.replicate (t-1) p+tail
  have hA:DerangementType (p*t) A:=by
    constructor
    · simp [A,Multiset.sum_replicate,Nat.mul_comm p t]
    · intro a ha
      have he: a=p:=(Multiset.mem_replicate.mp ha).2
      omega
  have hB:DerangementType (p*t) B:=by
    have hh:=class_type_prime_pair (p:=p) (t:=t) (r:=0) (a:=2) (b:=p-2) (by omega) (by omega) (by omega) (by omega) ht
    simpa [B,tail] using hh
  have h1:p∉tail:=by simp [tail]; omega
  have hdenA:cycleDen A=p^t*Nat.factorial t*1:=by simp [A,cycleDen_replicate]
  have hdenB:cycleDen B=p^(t-1)*Nat.factorial (t-1)*cycleDen tail:=by
    change cycleDen (Multiset.replicate (t-1) p+tail)=_
    exact cycleDen_append_prime h1
  have hp':Nat.Prime p:=Fact.out
  have hu1:¬p∣p-2:=fun h=>by have := Nat.le_of_dvd (by omega:0<p-2) h; omega
  have htu:=prime_unit_tail_two p 2 (p-2) (by omega) (by omega) (by omega) (oddprime_two_unit p (by omega)) hu1
  have valA:=class_val_no_drop hA t 0 1 (by omega) (by omega) (by decide) hp'.not_dvd_one hdenA
  have valB:=class_val_drop_one hB t 0 (cycleDen tail) ht (by omega) (by omega) htu.1 htu.2 hdenB
  have jA:A.count 2=0:=by simp [A,Multiset.count_replicate,show p≠2 by omega]
  have jB:B.count 2=1:=by
    simp [B,tail,Multiset.count_add,Multiset.count_replicate,show p≠2 by omega, show 2≠p-2 by omega]
  have hj:(B.count 2:ℤ)≠A.count 2:=by rw [jA,jB]; decide
  have ed:padicValNat p ((B.count 2:ℤ)-A.count 2).natAbs=0:=by
    rw [jA,jB]
    change padicValNat p 1=0
    exact padicValNat.eq_zero_of_not_dvd hp'.not_dvd_one
  exact actual_pair_odd_remainder (by omega) (by decide : 0≤3) (by omega) hA hB
    (by simpa using valA) valB (by simpa using jA) hj ed

theorem class_val_drop_two {p n:ℕ} [Fact p.Prime] {ty:Multiset ℕ}
    (h:DerangementType n ty) (t r u:ℕ) (ht:2≤t) (hn:n=p*t+r) (hr:r<p)
    (hu:0<u) (hunit:¬p∣u) (hden:cycleDen ty=p^(t-2)*Nat.factorial (t-2)*u) :
    padicValNat p (classCount n ty)=2+padicValNat p t+padicValNat p (t-1) := by
  apply class_valuation_2 p t r _ u ht hr (classCount_pos h) hu hunit
  rw [←hn]
  have hh:=actual_class_factorial h
  rwa [hden] at hh

theorem class_val_drop_two_factorial {p n:ℕ} [Fact p.Prime] {ty:Multiset ℕ}
    (h:DerangementType n ty) (t r u:ℕ) (ht:2≤t) (hn:n=p*t+r) (hr:r<p)
    (hu:0<u) (hunit:¬p∣u) (hden:cycleDen ty=p^t*Nat.factorial (t-2)*u) :
    padicValNat p (classCount n ty)=padicValNat p t+padicValNat p (t-1) := by
  apply class_valuation_factorial_drop2 p t r _ u ht hr (classCount_pos h) hu hunit
  rw [←hn]
  have hh:=actual_class_factorial h
  rwa [hden] at hh

theorem power_dvd_consecutive_pt (p t:ℕ) [Fact p.Prime] (ht:1≤t) :
    (p:ℤ)^(2+padicValNat p t+padicValNat p (t-1))∣((p:ℤ)*t)*((p:ℤ)*t-p) := by
  have h0:=power_dvd_pt p t
  have h1:=power_dvd_pt p (t-1)
  have h2:(p:ℤ)*(t-1:ℕ)=(p:ℤ)*t-p:=by
    rw [Nat.cast_sub ht]
    ring
  rw [h2] at h1
  have hh:=mul_dvd_mul h0 h1
  rw [←pow_add] at hh
  have he:2+padicValNat p t+padicValNat p (t-1)=
    (1+padicValNat p t)+(1+padicValNat p (t-1)):=by omega
  rwa [he]

theorem odd_case_zero_three (t:ℕ) (ht:2≤t) :
    ∃ F:LocalPair (momentLattice (3*t)) 3,
      F.rep (vStar (3*t)) ∧ F.rep (axis (indexD (3*t))) := by
  haveI : Fact (Nat.Prime 3):=⟨by decide⟩
  let A:=Multiset.replicate t 3
  let tail:Multiset ℕ:=({2}:Multiset ℕ)+{4}
  let B:=Multiset.replicate (t-2) 3+tail
  have hA:DerangementType (3*t) A:=by
    constructor
    · simp [A,Multiset.sum_replicate,Nat.mul_comm 3 t]
    · intro a ha
      have he:a=3:=(Multiset.mem_replicate.mp ha).2
      omega
  have hB:DerangementType (3*t) B:=by
    apply class_type_replicate_append (by decide : 2≤3)
    · intro a ha
      simp [tail] at ha
      rcases ha with ha|ha <;> omega
    · simp [tail,Nat.mul_comm 3 t]
      omega
  have h1:3∉tail:=by simp [tail]
  have hdenA:cycleDen A=3^t*Nat.factorial t*1:=by simp [A,cycleDen_replicate]
  have hdenB:cycleDen B=3^(t-2)*Nat.factorial (t-2)*8:=by
    change cycleDen (Multiset.replicate (t-2) 3+tail)=_
    rw [cycleDen_append_prime h1]
    congr 1
  have valA:=class_val_no_drop hA t 0 1 (by omega) (by decide) (by decide) (by decide) hdenA
  have valB:=class_val_drop_two hB t 0 8 ht (by omega) (by decide) (by decide) (by decide) hdenB
  have jA:A.count 2=0:=by simp [A,Multiset.count_replicate]
  have jB:B.count 2=1:=by simp [B,tail,Multiset.count_add,Multiset.count_replicate]
  have hj:(B.count 2:ℤ)≠A.count 2:=by rw [jA,jB]; decide
  have ed:padicValNat 3 ((B.count 2:ℤ)-A.count 2).natAbs=0:=by
    rw [jA,jB]
    change padicValNat 3 1=0
    exact padicValNat.eq_zero_of_not_dvd (by decide)
  let e:=2+padicValNat 3 t+padicValNat 3 (t-1)
  let n:ℤ:=3*t
  have hd:(3:ℤ)^e∣n*(n-3):=power_dvd_consecutive_pt 3 t (by omega)
  apply actual_pair_from_dvd hA hB 0 e 0 valA valB (by omega) hj ed (by simp)
  · rw [jA,add_zero,Nat.cast_zero,zero_mul,sub_zero]
    change (3:ℤ)^e∣(vStar n).2
    apply odd_power_cancel_two 3 e (by decide)
    have he:2*(vStar n).2=-(n-1)*(n*(n-3)):=by simpa using vStar_residual_twice n 0
    rw [he]
    exact dvd_mul_of_dvd_right hd _
  · rw [add_zero]
    apply indexD_of_two_dvd 3 e (by decide)
    change (3:ℤ)^e∣n*(n-1)*(n-2)*(n-3)
    have he:n*(n-1)*(n-2)*(n-3)=(n-1)*(n-2)*(n*(n-3)):=by ring
    rw [he]
    exact dvd_mul_of_dvd_right hd _

theorem two_case_even (t:ℕ) (ht:2≤t) :
    ∃ F:LocalPair (momentLattice (2*t)) 2,
      F.rep (vStar (2*t)) ∧ F.rep (axis (indexD (2*t))) := by
  haveI : Fact (Nat.Prime 2):=⟨by decide⟩
  let A:=Multiset.replicate t 2
  let B:=Multiset.replicate (t-2) 2+({4}:Multiset ℕ)
  have hA:DerangementType (2*t) A:=by
    constructor
    · simp [A,Multiset.sum_replicate,Nat.mul_comm 2 t]
    · intro a ha
      have h:(a:ℕ)=2:=(Multiset.mem_replicate.mp ha).2
      omega
  have hB:DerangementType (2*t) B:=by
    apply class_type_replicate_append (by decide : 2≤2)
    · simp
    · simp
      omega
  have hdenA:cycleDen A=2^t*Nat.factorial t*1:=by simp [A,cycleDen_replicate]
  have hdenB:cycleDen B=2^t*Nat.factorial (t-2)*1:=by
    change cycleDen (Multiset.replicate (t-2) 2+{4})=_
    rw [cycleDen_append_prime (by decide : 2∉({4}:Multiset ℕ)),cycleDen_single,mul_one]
    have he:2^t=2^(t-2)*4:=by
      nth_rw 1 [show t=(t-2)+2 by omega]
      rw [pow_add]
      rfl
    rw [he]
    ring
  have valA:=class_val_no_drop hA t 0 1 (by omega) (by decide) (by decide) (by decide) hdenA
  have valB:=class_val_drop_two_factorial hB t 0 1 ht (by omega) (by decide) (by decide) (by decide) hdenB
  have jA:A.count 2=t:=by simp [A]
  have jB:B.count 2=t-2:=by simp [B,Multiset.count_add]
  have hj:(B.count 2:ℤ)≠A.count 2:=by rw [jA,jB,Nat.cast_sub ht]; omega
  have ed:padicValNat 2 ((B.count 2:ℤ)-A.count 2).natAbs=1:=by
    rw [jA,jB,Nat.cast_sub ht]
    have he:((t:ℤ)-2-(t:ℤ)).natAbs=2:=by
      rw [show (t:ℤ)-2-(t:ℤ)=-2 by ring]; decide
    change padicValNat 2 ((t:ℤ)-2-(t:ℤ)).natAbs=1
    rw [he]
    simp
  let e:=padicValNat 2 t+padicValNat 2 (t-1)
  let n:ℤ:=2*t
  have hpt:(2:ℤ)^e∣(t:ℤ)*(t-1):=by
    have h0:=integer_power_dvd 2 (t:ℤ) (padicValNat 2 t) (by simp)
    have h1:=integer_power_dvd 2 ((t-1:ℕ):ℤ) (padicValNat 2 (t-1)) (by simp)
    rw [Nat.cast_sub (by omega:1≤t)] at h1
    have hh:=mul_dvd_mul h0 h1
    rwa [←pow_add] at hh
  obtain ⟨u,hu⟩:=hpt
  have h2:(2:ℤ)^(e+1)∣(t:ℤ)*(n-2):=by
    refine ⟨u,?_⟩
    change (t:ℤ)*(2*t-2)=_
    rw [pow_succ]
    linear_combination 2*hu
  have hhalf:halfPair n=(t:ℤ)*(n-1):=by
    have hh:=halfPair_twice n
    change 2*halfPair n=(2*t)*(n-1) at hh
    linarith
  apply actual_pair_from_dvd hA hB 0 e 1 valA valB (by omega) hj ed (by simp)
  · rw [jA]
    change (2:ℤ)^(e+1)∣(vStar n).2-(t:ℤ)*(vStar n).1
    have he:(vStar n).2-(t:ℤ)*(vStar n).1=-(n-1)*((t:ℤ)*(n-2)):=by
      change -(n-3)*halfPair n-(t:ℤ)*(n-1)=_
      rw [hhalf]
      ring
    rw [he]
    exact dvd_mul_of_dvd_right h2 _
  · change (2:ℤ)^(e+1)∣indexD n
    have he:n%2=0:=by dsimp [n]; omega
    rw [indexD,if_pos he,halfD,hhalf]
    have hh:(n-2)*(n-3)*((t:ℤ)*(n-1))=(n-3)*(n-1)*((t:ℤ)*(n-2)):=by ring
    rw [hh]
    exact dvd_mul_of_dvd_right h2 _

theorem two_case_odd (t:ℕ) (ht:2≤t) :
    ∃ F:LocalPair (momentLattice (2*t+1)) 2,
      F.rep (vStar (2*t+1)) ∧ F.rep (axis (indexD (2*t+1))) := by
  haveI : Fact (Nat.Prime 2):=⟨by decide⟩
  let A:=Multiset.replicate (t-1) 2+({3}:Multiset ℕ)
  let B:=Multiset.replicate (t-2) 2+({5}:Multiset ℕ)
  have hA:DerangementType (2*t+1) A:=class_type_prime_single (by decide) (by decide) (by decide) (by omega)
  have hB:DerangementType (2*t+1) B:=by
    apply class_type_replicate_append (by decide : 2≤2)
    · simp
    · simp
      omega
  have hdenA:cycleDen A=2^(t-1)*Nat.factorial (t-1)*3:=by
    change cycleDen (Multiset.replicate (t-1) 2+{3})=_
    rw [cycleDen_append_prime (by decide : 2∉({3}:Multiset ℕ)),cycleDen_single]
  have hdenB:cycleDen B=2^(t-2)*Nat.factorial (t-2)*5:=by
    change cycleDen (Multiset.replicate (t-2) 2+{5})=_
    rw [cycleDen_append_prime (by decide : 2∉({5}:Multiset ℕ)),cycleDen_single]
  have valA:=class_val_drop_one hA t 1 3 (by omega) rfl (by decide) (by decide) (by decide) hdenA
  have valB:=class_val_drop_two hB t 1 5 ht rfl (by decide) (by decide) (by decide) hdenB
  have jA:A.count 2=t-1:=by simp [A,Multiset.count_add]
  have jB:B.count 2=t-2:=by simp [B,Multiset.count_add]
  have ht1:1≤t:=by omega
  have hj:(B.count 2:ℤ)≠A.count 2:=by rw [jA,jB,Nat.cast_sub ht,Nat.cast_sub ht1]; omega
  have ed:padicValNat 2 ((B.count 2:ℤ)-A.count 2).natAbs=0:=by
    rw [jA,jB,Nat.cast_sub ht,Nat.cast_sub ht1]
    have he:((t:ℤ)-2-((t:ℤ)-1)).natAbs=1:=by
      rw [show (t:ℤ)-2-((t:ℤ)-1)=-1 by ring]; decide
    change padicValNat 2 ((t:ℤ)-2-((t:ℤ)-1)).natAbs=0
    rw [he]
    simp
  let e:=2+padicValNat 2 t+padicValNat 2 (t-1)
  let n:ℤ:=2*t+1
  have h0:(2:ℤ)^(1+padicValNat 2 t)∣n-1:=by
    change (2:ℤ)^(1+padicValNat 2 t)∣2*t+1-1
    rw [add_sub_cancel_right]
    exact power_dvd_pt 2 t
  have hd:(2:ℤ)^e∣(n-1)*(n-3):=by
    have hh:=power_dvd_consecutive_pt 2 t ht1
    have he:(n-1)*(n-3)=(2*(t:ℤ))*(2*t-2):=by dsimp [n]; ring
    rw [he]
    exact hh
  have hhalf:halfPair n=(t:ℤ)*n:=by
    have hh:=halfPair_twice n
    have he:n*(n-1)=2*((t:ℤ)*n):=by dsimp [n]; ring
    rw [he] at hh
    omega
  apply actual_pair_from_dvd hA hB _ e 0 valA valB (by omega) hj ed
  · exact h0
  · rw [jA,Nat.cast_sub ht1,add_zero]
    change (2:ℤ)^e∣(vStar n).2-((t:ℤ)-1)*(vStar n).1
    have he:(vStar n).2-((t:ℤ)-1)*(vStar n).1=
      -((t:ℤ)+1)*((n-1)*(n-3)):=by
      change -(n-3)*halfPair n-((t:ℤ)-1)*(n-1)=_
      rw [hhalf]
      dsimp [n]
      ring
    rw [he]
    exact dvd_mul_of_dvd_right hd _
  · rw [add_zero]
    change (2:ℤ)^e∣indexD n
    have he:n%2≠0:=by dsimp [n]; omega
    rw [indexD,if_neg he,halfD_twice]
    have hh:n*(n-1)*(n-2)*(n-3)=n*(n-2)*((n-1)*(n-3)):=by ring
    rw [hh]
    exact dvd_mul_of_dvd_right hd _

/-- The entire prime-local certificate table for every n≥4, including
    p=2 and p=3 exceptional types, is realized by actual derangement
    permutation classes. -/
theorem all_actual_local_certificates (n:ℕ) (hn:4≤n) (p:ℕ) (hp:Nat.Prime p) :
    ∃ F:LocalPair (momentLattice n) p,
      F.rep (vStar n) ∧ F.rep (axis (indexD n)) := by
  haveI:Fact p.Prime:=⟨hp⟩
  let t:=n/p
  let r:=n%p
  have he:n=p*t+r:=(Nat.div_add_mod n p).symm
  have hr:r<p:=Nat.mod_lt _ hp.pos
  have hp2:2≤p:=hp.two_le
  by_cases h2:p=2
  · subst p
    have hrt:r=0∨r=1:=by omega
    have ht:2≤t:=by omega
    rcases hrt with h0|h1
    · have he':n=2*t:=by omega
      rw [he']
      exact two_case_even t ht
    · have he':n=2*t+1:=by omega
      rw [he']
      exact two_case_odd t ht
  · have hp3:3≤p:=by omega
    by_cases hlarge:4≤r
    · rw [he]
      exact class_valuation_remainder_ge_four p t r hlarge hr
    · have ht:1≤t:=by
        apply Nat.pos_of_ne_zero
        intro h0
        rw [h0,mul_zero,zero_add] at he
        omega
      have hrange:r=0∨r=1∨r=2∨r=3:=by omega
      rcases hrange with h0|h1|h3|h4
      · by_cases h3:p=3
        · have ht2:2≤t:=by rw [h3,h0,add_zero] at he; omega
          have he':n=3*t:=by rw [h3,h0,add_zero] at he; exact he
          rw [h3,he']
          exact odd_case_zero_three t ht2
        · have hp5:5≤p:=by
            by_contra hh
            have heq:p=4:=by omega
            exact (by decide : ¬Nat.Prime 4) (heq ▸ hp)
          have he':n=p*t:=by rw [h0,add_zero] at he; exact he
          rw [he']
          exact odd_case_zero_large p t hp5 ht
      · have he':n=p*t+1:=by rw [h1] at he; exact he
        rw [he']
        exact odd_case_one p t hp3 ht
      · have he':n=p*t+2:=by rw [h3] at he; exact he
        rw [he']
        exact odd_case_two p t hp3 ht
      · have hp5:5≤p:=by
          by_contra hh
          have heq:p=4:=by omega
          exact (by decide : ¬Nat.Prime 4) (heq ▸ hp)
        have he':n=p*t+3:=by rw [h4] at he; exact he
        rw [he']
        exact odd_case_three p t hp5 ht

/-- Unconditional exact inclusion of the claimed lattice in the actual
    derangement moment lattice, yielding both original source targets. -/
theorem actual_moment_lattice_contains (n:ℕ) (hn:4≤n) :
    basisLattice (vStar n) (axis (indexD n)) ≤ momentLattice n := by
  apply basis_lattice_le
  · apply local_pairs_global
    intro p hp
    obtain ⟨F,hv,_⟩:=all_actual_local_certificates n hn p hp
    exact ⟨F,hv⟩
  · apply local_pairs_global
    intro p hp
    obtain ⟨F,_,hd⟩:=all_actual_local_certificates n hn p hp
    exact ⟨F,hd⟩

/-- Barth's literal v/w module memberships, for every n≥4, are unconditional
    statements about the subgroup generated by actual derangement classes. -/
theorem barth_vw_membership (n:ℕ) (hn:4≤n) :
    sourceV n∈momentLattice n ∧ sourceW n∈momentLattice n := by
  have hh:=actual_moment_lattice_contains n hn
  have hv : vStar n∈momentLattice n:=hh ⟨1,0,by simp⟩
  have hd : axis (indexD n)∈momentLattice n:=hh ⟨0,1,by simp⟩
  exact ⟨sourceV_mem_basis _ n hv hd,sourceW_mem_basis _ n hv hd⟩

end Remaining

end Barth

#print axioms Barth.vStar_residual_twice
#print axioms Barth.halfD_twice
#print axioms Barth.odd_power_cancel_two
#print axioms Barth.indexD_of_two_dvd
#print axioms Barth.actual_pair_from_dvd
#print axioms Barth.class_val_drop_one
#print axioms Barth.class_val_no_drop
#print axioms Barth.oddprime_two_unit
#print axioms Barth.power_dvd_pt
#print axioms Barth.indexD_dvd_factor
#print axioms Barth.residual_dvd_odd
#print axioms Barth.prime_unit_tail_two
#print axioms Barth.class_type_prime_pair
#print axioms Barth.class_type_prime_single
#print axioms Barth.actual_pair_odd_remainder
#print axioms Barth.odd_case_one
#print axioms Barth.odd_case_two
#print axioms Barth.odd_case_three
#print axioms Barth.odd_case_zero_large
#print axioms Barth.class_val_drop_two
#print axioms Barth.class_val_drop_two_factorial
#print axioms Barth.power_dvd_consecutive_pt
#print axioms Barth.odd_case_zero_three
#print axioms Barth.two_case_even
#print axioms Barth.two_case_odd
#print axioms Barth.all_actual_local_certificates
#print axioms Barth.actual_moment_lattice_contains
#print axioms Barth.barth_vw_membership
