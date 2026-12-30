import Mathlib.Tactic
open scoped BigOperators
namespace CyclicCarry
noncomputable section
def mass {d:Nat} (a:Fin d→Nat) : Nat := ∑i,a i
def value (q:Nat) {d:Nat} (a:Fin d→Nat) : Nat := ∑i,a i*q^i.val
def rel (q:Nat) {d:Nat} (a b t:Fin d→Nat) : Prop :=
    ∀i,a i+t ((finRotate d).symm i)=b i+q*t i
def unitAt {d:Nat} (i:Fin d) (k:Nat) (j:Fin d) : Nat := if j=i then k else 0
theorem unitAt_sum {d:Nat} (i:Fin d) (k:Nat) : mass (unitAt i k)=k := by
  simp [mass,unitAt]
theorem mass_rel {d q:Nat} {a b t:Fin d→Nat} (h:rel q a b t) :
    mass a+mass t=mass b+q*mass t := by
  have hh:(∑i:Fin d,(a i+t ((finRotate d).symm i)))=(∑i:Fin d,(b i+q*t i)) := Finset.sum_congr rfl (fun i _=>h i)
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,Equiv.sum_comp,←Finset.mul_sum] at hh
  exact hh
theorem rel_comp {d q:Nat} {a b c u t:Fin d→Nat} (h₁:rel q a b u) (h₂:rel q b c t) :
    rel q a c (fun i=>u i+t i) := by
  intro i
  have h1:=h₁ i
  have h2:=h₂ i
  simp only
  rw [Nat.mul_add]
  omega
theorem rotate_ne_self {d:Nat} (hd:2≤d) (i:Fin d) : finRotate d i≠i := by
  cases d with
  | zero=>omega
  | succ d=>
    cases d with
    | zero=>omega
    | succ k=>
      intro h
      rw [finRotate_apply] at h
      have he:=congrArg Fin.val h
      simp only [Fin.add_def,Fin.val_one] at he
      have hi:=i.isLt
      by_cases hlt:i.val+1<k+2
      · rw [Nat.mod_eq_of_lt hlt] at he
        omega
      · have hh:i.val+1=k+2:=by omega
        rw [hh,Nat.mod_self] at he
        omega
def carry (q:Nat) {d:Nat} (a:Fin d→Nat) (i:Fin d) (j:Fin d) : Nat :=
  if j=i then a j-q else if j=finRotate d i then a j+1 else a j
theorem carry_rel {d q:Nat} (hd:2≤d) (a:Fin d→Nat) (i:Fin d) (hi:q≤a i) :
    rel q a (carry q a i) (unitAt i 1) := by
  intro j
  have hneq:=rotate_ne_self hd i
  have he : (finRotate d).symm j=i ↔ j=finRotate d i := by
    exact ⟨fun h=>by rw [←h,Equiv.apply_symm_apply],fun h=>by rw [h,Equiv.symm_apply_apply]⟩
  unfold carry unitAt
  by_cases hj:j=i
  · subst j
    have hh:i≠finRotate d i := Ne.symm hneq
    simp only [he,hh,if_false,if_true,mul_one,add_zero]
    omega
  · by_cases hh:j=finRotate d i
    · subst j
      simp only [Equiv.symm_apply_apply,hneq,if_true,if_false,mul_zero,add_zero]
    · simp only [hj,hh,he,if_false,mul_zero,add_zero]
theorem carry_mass_drop {d q:Nat} (hd:2≤d) (hq:2≤q) (a:Fin d→Nat) (i:Fin d) (hi:q≤a i) :
    mass (carry q a i)<mass a := by
  have h:=mass_rel (carry_rel hd a i hi)
  rw [unitAt_sum] at h
  omega
theorem normalize {d q:Nat} (hd:2≤d) (hq:2≤q) (a:Fin d→Nat) :
    ∃b t:Fin d→Nat,(∀i,b i<q)∧rel q a b t := by
  let m:=mass a
  have h:mass a≤m := le_rfl
  clear_value m
  induction m generalizing a with
  | zero=>
    refine ⟨a,fun _=>0,?_,by simp [rel]⟩
    intro i
    have hi:=Finset.single_le_sum (f:=a) (fun _ _=>Nat.zero_le _) (Finset.mem_univ i)
    unfold mass at h
    omega
  | succ m ih=>
    by_cases hterminal:∀i,a i<q
    · exact ⟨a,fun _=>0,hterminal,by simp [rel]⟩
    · push Not at hterminal
      obtain ⟨i,hi⟩:=hterminal
      let a':=carry q a i
      have hdec:mass a'<mass a := carry_mass_drop hd hq a i hi
      obtain ⟨b,t,hb,hrel⟩:=ih a' (by omega)
      exact ⟨b,fun j=>unitAt i 1 j+t j,hb,rel_comp (carry_rel hd a i hi) hrel⟩
theorem radix_period {d q:Nat} (_hd:2≤d) (hq:2≤q) :
    (q:ZMod (q^d-1))^d=1 := by
  have hpow:0<q^d := by positivity
  have he:(q^d-1)+1=q^d := by omega
  have hh:=congrArg (fun n:Nat=>(n:ZMod (q^d-1))) he
  push_cast at hh
  rw [ZMod.natCast_self,zero_add] at hh
  exact hh.symm
theorem rotate_weight {d q:Nat} (hd:2≤d) (hq:2≤q) (i:Fin d) :
    (q:ZMod (q^d-1))^((finRotate d) i).val=(q:ZMod (q^d-1))^(i.val+1) := by
  cases d with
  | zero=>omega
  | succ d=>
    cases d with
    | zero=>omega
    | succ k=>
      have hi:=i.isLt
      rw [finRotate_apply,Fin.add_def]
      simp only [Fin.val_one]
      by_cases hlt:i.val+1<k+2
      · rw [Nat.mod_eq_of_lt hlt]
      · have hh:i.val+1=k+2:=by omega
        rw [hh,Nat.mod_self,pow_zero,radix_period hd hq]
theorem residue_rel {d q:Nat} (hd:2≤d) (hq:2≤q) {a b t:Fin d→Nat} (h:rel q a b t) :
    (value q a:ZMod (q^d-1))=(value q b:ZMod (q^d-1)) := by
  let R:=ZMod (q^d-1)
  have he:∀i:Fin d,(a i:R)+(t ((finRotate d).symm i):R)=(b i:R)+(q:R)*(t i:R) := by
    intro i
    have hh := congrArg (fun n:Nat=>(n:R)) (h i)
    push_cast at hh
    rw [←Nat.cast_mul]
    exact hh
  have hh:(∑i:Fin d,((a i:R)+(t ((finRotate d).symm i):R))*(q:R)^i.val)=
      ∑i:Fin d,((b i:R)+(q:R)*(t i:R))*(q:R)^i.val :=
    Finset.sum_congr rfl (fun i _=>congrArg (fun z:R=>z*(q:R)^i.val) (he i))
  simp only [add_mul,Finset.sum_add_distrib, mul_assoc] at hh
  rw [←Finset.mul_sum] at hh
  have hshift:(∑i:Fin d,(t ((finRotate d).symm i):R)*(q:R)^i.val)=
      (q:R)*(∑i:Fin d,(t i:R)*(q:R)^i.val) := by
    rw [←Equiv.sum_comp (finRotate d) (fun i=>(t ((finRotate d).symm i):R)*(q:R)^i.val)]
    simp only [Equiv.symm_apply_apply,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [rotate_weight hd hq,pow_succ]
    ring
  rw [hshift] at hh
  have hc:=add_right_cancel hh
  unfold value
  push_cast
  exact hc
theorem digit_value_lt {d q:Nat} (_hq:1≤q) {a:Fin d→Nat} (ha:∀i,a i<q) :
    value q a<q^d := by
  induction d with
  | zero=>simp [value]
  | succ d ih=>
    unfold value
    rw [Fin.sum_univ_succ]
    simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ]
    have htail: (∑i:Fin d,a i.succ*q^i.val)<q^d := ih (a:=fun i=>a i.succ) (fun i=>ha i.succ)
    have he:(∑i:Fin d,a i.succ*(q^i.val*q))=(∑i:Fin d,a i.succ*q^i.val)*q := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he]
    have h00:=ha 0
    nlinarith
theorem digit_value_inj {d q:Nat} (hq:1≤q) {a b:Fin d→Nat}
    (ha:∀i,a i<q) (hb:∀i,b i<q) (he:value q a=value q b) : a=b := by
  induction d with
  | zero=>funext i; exact Fin.elim0 i
  | succ d ih=>
    unfold value at he
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ] at he
    simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ] at he
    have hmul (c:Fin (d+1)→Nat) : (∑i:Fin d,c i.succ*(q^i.val*q))=(∑i:Fin d,c i.succ*q^i.val)*q := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [hmul,hmul] at he
    have h0:a 0=b 0 := by
      have h:=congrArg (fun n:Nat=>n%q) he
      simp [Nat.add_mod,Nat.mod_eq_of_lt (ha 0),Nat.mod_eq_of_lt (hb 0)] at h
      exact h
    rw [h0] at he
    have ht: (∑i:Fin d,a i.succ*q^i.val)=(∑i:Fin d,b i.succ*q^i.val) := by
      have h1:=Nat.add_left_cancel he
      exact Nat.eq_of_mul_eq_mul_right (by omega) h1
    have hh:=ih (a:=fun i=>a i.succ) (b:=fun i=>b i.succ) (fun i=>ha i.succ) (fun i=>hb i.succ) ht
    funext i
    exact Fin.cases h0 (fun j=>congrFun hh j) i
theorem normalize_to_digits {d q:Nat} (hd:2≤d) (hq:2≤q) (a b:Fin d→Nat)
    (hb:∀i,b i<q) (hlo:0<value q b) (hhi:value q b<q^d-1)
    (hres:(value q a:ZMod (q^d-1))=(value q b:ZMod (q^d-1))) :
    ∃t:Fin d→Nat,rel q a b t := by
  obtain ⟨b',t,hb',htt⟩:=normalize hd hq a
  have hres':(value q b':ZMod (q^d-1))=(value q b:ZMod (q^d-1)) :=
    (residue_rel hd hq htt).symm.trans hres
  have hbound:=digit_value_lt (by omega :1≤q) hb'
  have hh:value q b'<q^d-1 := by
    by_contra! h
    have he:value q b'=q^d-1 := by omega
    rw [he,ZMod.natCast_self] at hres'
    have hmod:= (ZMod.natCast_eq_zero_iff (value q b) (q^d-1)).mp hres'.symm
    have hh:=Nat.le_of_dvd hlo hmod
    omega
  have he:=Nat.ModEq.eq_of_lt_of_lt ((ZMod.natCast_eq_natCast_iff (value q b') (value q b) (q^d-1)).mp hres') hh hhi
  have hbEq:=digit_value_inj (by omega :1≤q) hb' hb he
  exact ⟨t,hbEq ▸ htt⟩
theorem mass_single {d:Nat} (t:Fin d→Nat) {i:Fin d} : t i≤mass t :=
  Finset.single_le_sum (fun _ _=>Nat.zero_le _) (Finset.mem_univ _)
theorem mass_pos_exists {d:Nat} (t:Fin d→Nat) (h:0<mass t) :
    ∃i,t i>0 := by
  by_contra! hh
  have he:mass t=0 := Finset.sum_eq_zero (fun i _=>by have hi:=hh i; omega)
  omega
theorem concentrated {d:Nat} (t:Fin d→Nat) (i:Fin d) (h:t i=mass t) :
    t=unitAt i (mass t) := by
  have hh:=Finset.sum_erase_add (Finset.univ:Finset (Fin d)) t (Finset.mem_univ i)
  have h0:(∑j∈(Finset.univ:Finset (Fin d)).erase i,t j)=0 := by
    change _+t i=mass t at hh
    omega
  have h1:∀j∈(Finset.univ:Finset (Fin d)).erase i,t j=0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun _ _=>Nat.zero_le _)).mp h0
  funext j
  by_cases hj:j=i
  · subst j; simp [unitAt,h]
  · simp [unitAt,hj,h1 j (by simp [hj])]
theorem mass_one {d:Nat} (t:Fin d→Nat) (h:mass t=1) :
    ∃i,t=unitAt i 1 := by
  obtain ⟨i,hi⟩:=mass_pos_exists t (by omega)
  have hl:=mass_single t (i:=i)
  have he:t i=mass t:=by omega
  exact ⟨i,by simpa [h] using concentrated t i he⟩
theorem mass_two {d:Nat} (t:Fin d→Nat) (h:mass t=2) :
    (∃i,t=unitAt i 2) ∨ ∃i j,i≠j ∧ t=(fun k=>unitAt i 1 k+unitAt j 1 k) := by
  by_cases h2:∃i,t i=2
  · obtain ⟨i,hi⟩:=h2
    exact Or.inl ⟨i,by simpa [h] using concentrated t i (hi.trans h.symm)⟩
  · obtain ⟨i,hi⟩:=mass_pos_exists t (by omega)
    have ht:=mass_single t (i:=i)
    have hne:t i≠2 := fun he=>h2 ⟨i,he⟩
    have hi1:t i=1 := by omega
    let u:Fin d→Nat:=fun j=>if j=i then 0 else t j
    have hEq:∀j,t j=unitAt i 1 j+u j := by intro j; by_cases hj:j=i <;> simp [unitAt,u,hj,hi1]
    have hm:mass t=1+mass u := by
      unfold mass
      conv_lhs => arg 2; ext j; rw [hEq j]
      rw [Finset.sum_add_distrib]
      change mass (unitAt i 1)+mass u=_
      rw [unitAt_sum]
      rfl
    have hm1:mass u=1 := by omega
    obtain ⟨j,hj⟩:=mass_one u hm1
    have hneq:i≠j := by
      intro he
      subst j
      have hh:=congrFun hj i
      simp [u,unitAt] at hh
    exact Or.inr ⟨i,j,hneq,funext (fun k=>by rw [hEq k,hj])⟩
theorem rel_next_nonneg {d q:Nat} {a b t:Fin d→Nat} (h:rel q a b t) (i:Fin d) :
    t i≤b (finRotate d i)+q*t (finRotate d i) := by
  have hh:=h (finRotate d i)
  rw [Equiv.symm_apply_apply] at hh
  omega
theorem rotate_twice_ne {d:Nat} (hd:3≤d) (i:Fin d) :
    finRotate d (finRotate d i)≠i := by
  cases d with
  | zero=>omega
  | succ d=>
    cases d with
    | zero=>omega
    | succ k=>
      intro h
      simp only [finRotate_apply,Fin.add_def,Fin.val_one] at h
      have he:=congrArg Fin.val h
      change (((i.val+1)%(k+2))+1)%(k+2)=i.val at he
      rw [Nat.mod_add_mod] at he
      have hi:=i.isLt
      by_cases hlt:i.val+2<k+2
      · rw [Nat.mod_eq_of_lt hlt] at he
        omega
      · have hh:i.val+1+1-(k+2)<k+2 := by omega
        rw [Nat.mod_eq_sub_mod (show (k+2:Nat) ≤ i.val+1+1 by omega),Nat.mod_eq_of_lt hh] at he
        omega
def twoDigits {d:Nat} (u:Fin d) (s c:Nat) : Fin d→Nat :=
  fun j=>unitAt u s j+unitAt (finRotate d u) c j
theorem one_carry_class {d q:Nat} (hd:2≤d) (u:Fin d) (s:Nat) {a t:Fin d→Nat}
    (h:rel q a (twoDigits u s 1) t) (hm:mass t=1) :
    t=unitAt u 1 ∨ t=unitAt ((finRotate d).symm u) 1 := by
  obtain ⟨i,hi⟩:=mass_one t hm
  have hh:=rel_next_nonneg h i
  rw [hi] at hh
  simp only [unitAt,if_true,rotate_ne_self hd i,if_false,mul_zero,add_zero] at hh
  have hn:finRotate d i=u∨finRotate d i=finRotate d u := by
    by_contra! hn
    simp only [twoDigits,unitAt,hn.1,hn.2,if_false,add_zero] at hh
    omega
  rcases hn with hn|hn
  · right
    have he:i=(finRotate d).symm u := by rw [←hn,Equiv.symm_apply_apply]
    rwa [he] at hi
  · left
    have he:= (finRotate d).injective hn
    rwa [he] at hi
theorem pair_swap {d:Nat} (i j:Fin d) :
    (fun k=>unitAt i 1 k+unitAt j 1 k)=(fun k=>unitAt j 1 k+unitAt i 1 k) := by funext k; omega
theorem two_carry_class {d q:Nat} (hd:4≤d) (u:Fin d) {a t:Fin d→Nat}
    (h:rel q a (twoDigits u 1 2) t) (hm:mass t=2) :
    t=unitAt u 2 ∨
    t=(fun k=>unitAt u 1 k+unitAt ((finRotate d).symm u) 1 k) ∨
    t=(fun k=>unitAt ((finRotate d).symm ((finRotate d).symm u)) 1 k+unitAt ((finRotate d).symm u) 1 k) := by
  let e:=finRotate d
  have hne (x:Fin d):e x≠x := rotate_ne_self (by omega) x
  have hne2 (x:Fin d):e (e x)≠x := rotate_twice_ne (by omega) x
  rcases mass_two t hm with ⟨i,hi⟩|⟨i,j,hij,he⟩
  · have hh:=rel_next_nonneg h i
    rw [hi] at hh
    change unitAt i 2 i≤twoDigits u 1 2 (e i)+q*unitAt i 2 (e i) at hh
    simp only [unitAt,if_true,hne i,if_false,mul_zero,add_zero] at hh
    have hv:e i=e u := by
      by_contra hn
      by_cases hu:e i=u
      · have hneq:u≠e u := Ne.symm (hne u)
        simp [twoDigits,unitAt,show finRotate d u=e u from rfl,hu,hneq] at hh
      · simp [twoDigits,unitAt,show finRotate d u=e u from rfl,hu,hn] at hh
    left
    rwa [e.injective hv] at hi
  · have hnext (x y:Fin d) (hxy:x≠y) (ht:t=(fun k=>unitAt x 1 k+unitAt y 1 k)) :
        e x=u∨e x=e u∨e x=y := by
      have hh:=rel_next_nonneg h x
      rw [ht] at hh
      change unitAt x 1 x+unitAt y 1 x≤twoDigits u 1 2 (e x)+q*(unitAt x 1 (e x)+unitAt y 1 (e x)) at hh
      by_contra! hn
      simp [unitAt,twoDigits,show finRotate d u=e u from rfl,hxy,hne x,hn.1,hn.2.1,hn.2.2] at hh
    have hi:=hnext i j hij he
    have hj:=hnext j i (Ne.symm hij) (he.trans (pair_swap i j))
    have hp {x:Fin d} (h:e x=u) : x=e.symm u := by rw [←h,e.symm_apply_apply]
    have hp2 {x y:Fin d} (h1:e x=y) (h2:y=e.symm u) : x=e.symm (e.symm u) := by rw [←h2,←h1,e.symm_apply_apply]
    have hmatch1 (x y:Fin d) (hx:x=u) (hy:y=e.symm u) (ht:t=(fun k=>unitAt x 1 k+unitAt y 1 k)) :
        t=(fun k=>unitAt u 1 k+unitAt (e.symm u) 1 k) := by simpa [hx,hy] using ht
    have hmatch2 (x y:Fin d) (hx:x=e.symm (e.symm u)) (hy:y=e.symm u) (ht:t=(fun k=>unitAt x 1 k+unitAt y 1 k)) :
        t=(fun k=>unitAt (e.symm (e.symm u)) 1 k+unitAt (e.symm u) 1 k) := by simpa [hx,hy] using ht
    right
    rcases hi with hi|hi|hi <;> rcases hj with hj|hj|hj
    · exact False.elim (hij (e.injective (hi.trans hj.symm)))
    · exact Or.inl (hmatch1 j i (e.injective hj) (hp hi) (he.trans (pair_swap i j)))
    · exact Or.inr (hmatch2 j i (hp2 hj (hp hi)) (hp hi) (he.trans (pair_swap i j)))
    · exact Or.inl (hmatch1 i j (e.injective hi) (hp hj) he)
    · exact False.elim (hij (e.injective (hi.trans hj.symm)))
    · have hji:j=e.symm u := by rw [e.injective hi] at hj; exact hp hj
      exact Or.inl (hmatch1 i j (e.injective hi) hji he)
    · exact Or.inr (hmatch2 i j (hp2 hi (hp hj)) (hp hj) he)
    · have hij':i=e.symm u := by rw [e.injective hj] at hi; exact hp hi
      exact Or.inl (hmatch1 j i (e.injective hj) hij' (he.trans (pair_swap i j)))
    · exact False.elim (hne2 i (by rw [hi,hj]))
theorem rel_recover {d q:Nat} {a b t:Fin d→Nat} (h:rel q a b t) :
    a=(fun i=>b i+q*t i-t ((finRotate d).symm i)) := by
  funext i
  have hh:=h i
  omega
theorem value_unitAt {d:Nat} (q:Nat) (i:Fin d) (k:Nat) :
    value q (unitAt i k)=k*q^i.val := by
  unfold value unitAt
  rw [Finset.sum_eq_single i]
  · simp
  · intro j hj hne; simp [hne]
  · simp
theorem twoDigits_value_zero (q s c k:Nat) :
    value q (twoDigits (0:Fin (k+2)) s c)=s+c*q := by
  unfold twoDigits value
  simp only [add_mul,Finset.sum_add_distrib]
  change value q (unitAt (0:Fin (k+2)) s)+value q (unitAt (finRotate (k+2) 0) c)=_
  rw [value_unitAt,value_unitAt,finRotate_apply]
  simp only [Fin.val_zero,pow_zero,mul_one]
  have he:(0:Fin (k+2))+1=1 := by rfl
  rw [he,Fin.val_one,pow_one]
theorem twoDigits_mass {d:Nat} (u:Fin d) (s c:Nat) : mass (twoDigits u s c)=s+c := by
  unfold twoDigits mass
  rw [Finset.sum_add_distrib]
  change mass (unitAt u s)+mass (unitAt (finRotate d u) c)=_
  rw [unitAt_sum,unitAt_sum]
theorem twoDigits_small {d q:Nat} (hd:2≤d) (u:Fin d) {s c:Nat} (hs:s<q) (hc:c<q) :
    ∀j:Fin d,twoDigits u s c j<q := by
  intro j
  have hh:=rotate_ne_self hd u
  unfold twoDigits unitAt
  by_cases h1:j=u
  · subst j; simp only [if_true,Ne.symm hh,if_false,add_zero]; exact hs
  · by_cases h2:j=finRotate d u
    · subst j; simp only [hh,if_true,if_false,zero_add]; exact hc
    · simp only [h1,h2,if_false,zero_add]; omega
theorem one_carry_complete {q s:Nat} (hq:3≤q) (hs:1≤s) (hsq:s<q) (k:Nat)
    (a:Fin (k+3)→Nat) (hm:mass a=q+s)
    (hres:(value q a:ZMod (q^(k+3)-1))=(q+s:Nat)) :
    ∃t:Fin (k+3)→Nat,rel q a (twoDigits 0 s 1) t ∧
      (t=unitAt 0 1∨t=unitAt ((finRotate (k+3)).symm 0) 1) := by
  let b:Fin (k+3)→Nat:=twoDigits 0 s 1
  have hb:∀i,b i<q := twoDigits_small (by omega) 0 hsq (by omega)
  have hv:value q b=q+s := by
    change value q (twoDigits (0:Fin ((k+1)+2)) s 1)=q+s
    rw [twoDigits_value_zero,one_mul,add_comm]
  have hlo:0<value q b := by rw [hv]; omega
  have hhi:value q b<q^(k+3)-1 := by
    rw [hv]
    have hh:q^3≤q^(k+3) := Nat.pow_le_pow_right (by omega) (by omega)
    have hq3:2*q+2<q^3 := by nlinarith [Nat.mul_le_mul_left (q^2) hq,Nat.mul_le_mul_left q hq]
    omega
  obtain ⟨t,ht⟩:=normalize_to_digits (by omega :2≤k+3) (by omega :2≤q) a b hb hlo hhi (by rw [hv]; exact hres)
  have hsum:=mass_rel ht
  change mass a+mass t=mass (twoDigits 0 s 1)+q*mass t at hsum
  rw [hm,twoDigits_mass] at hsum
  have hu:(q-1)*mass t=q-1 := by
    rw [Nat.sub_mul]
    have he:q*mass t=mass t+(q-1) := by omega
    omega
  have ht1:mass t=1 := by
    apply Nat.eq_of_mul_eq_mul_left (by omega :0<q-1)
    simpa using hu
  exact ⟨t,ht,one_carry_class (by omega) 0 s ht ht1⟩
theorem two_carry_complete {q:Nat} (hq:3≤q) (k:Nat)
    (a:Fin (k+4)→Nat) (hm:mass a=2*q+1)
    (hres:(value q a:ZMod (q^(k+4)-1))=(2*q+1:Nat)) :
    ∃t:Fin (k+4)→Nat,rel q a (twoDigits 0 1 2) t∧
      (t=unitAt 0 2 ∨
      t=(fun i=>unitAt 0 1 i+unitAt ((finRotate (k+4)).symm 0) 1 i) ∨
      t=(fun i=>unitAt ((finRotate (k+4)).symm ((finRotate (k+4)).symm 0)) 1 i+unitAt ((finRotate (k+4)).symm 0) 1 i)) := by
  let b:Fin (k+4)→Nat:=twoDigits 0 1 2
  have hb:∀i,b i<q := twoDigits_small (by omega) 0 (by omega) (by omega)
  have hv:value q b=2*q+1 := by
    change value q (twoDigits (0:Fin ((k+2)+2)) 1 2)=2*q+1
    rw [twoDigits_value_zero,add_comm]
  have hlo:0<value q b := by rw [hv]; omega
  have hhi:value q b<q^(k+4)-1 := by
    rw [hv]
    have hh:q^4≤q^(k+4) := Nat.pow_le_pow_right (by omega) (by omega)
    have hh2:q^3≤q^4 := Nat.pow_le_pow_right (by omega) (by omega)
    have hq3:2*q+2<q^3 := by nlinarith [Nat.mul_le_mul_left (q^2) hq,Nat.mul_le_mul_left q hq]
    omega
  obtain ⟨t,ht⟩:=normalize_to_digits (by omega :2≤k+4) (by omega :2≤q) a b hb hlo hhi (by rw [hv]; exact hres)
  have hsum:=mass_rel ht
  change mass a+mass t=mass (twoDigits 0 1 2)+q*mass t at hsum
  rw [hm,twoDigits_mass] at hsum
  have hu:(q-1)*mass t=(q-1)*2 := by
    rw [Nat.sub_mul,Nat.sub_mul]
    omega
  have ht2:mass t=2 := Nat.eq_of_mul_eq_mul_left (by omega :0<q-1) hu
  exact ⟨t,ht,two_carry_class (by omega) 0 ht ht2⟩
section CoefficientArithmetic
variable {K:Type*} [Field K]
def rootSum (n:Nat) (α:K) (v:Nat) : K := ∑j∈Finset.range n,α^(j*v)
theorem root_sum_telescope (n:Nat) (x:K) :
    (x-1)*(∑j∈Finset.range n,x^j)=x^n-1 := by
  induction n with
  | zero=>simp
  | succ n ih=>rw [Finset.sum_range_succ,mul_add,ih,pow_succ]; ring
theorem root_sum_exact (n:Nat) (α:K) (h:∀v:Nat,α^v=1↔n∣v) (v:Nat) :
    rootSum n α v=(if n∣v then (n:K) else 0) := by
  have h1:α^n=1 := (h n).mpr (dvd_refl _)
  unfold rootSum
  simp only [mul_comm _ v,pow_mul]
  by_cases hv:n∣v
  · simp [(h v).mpr hv,hv]
  · rw [if_neg hv]
    have hprod:=root_sum_telescope n (α^v)
    rw [←pow_mul,mul_comm v n,pow_mul,h1,one_pow,sub_self] at hprod
    exact (mul_eq_zero.mp hprod).resolve_left (sub_ne_zero.mpr (fun hh=>hv ((h v).mp hh)))
theorem one_V_arithmetic (n q:Nat) (α β:K) (hq:Odd q) (h:α^q*β=1) :
    (∑j∈Finset.range n,β^j*(-(α^j))^q)=-(n:K) := by
  have hneg:(-1:K)^q=-1 := by
    obtain ⟨m,hm⟩:=hq
    rw [hm,pow_add,pow_mul]
    norm_num
  calc (∑j∈Finset.range n,β^j*(-(α^j))^q)=∑_j∈Finset.range n,(-1:K) := by
        apply Finset.sum_congr rfl
        intro j hj
        rw [←neg_one_mul (α^j),mul_pow,hneg,←pow_mul,mul_comm j q,pow_mul]
        rw [show β^j*(-1*(α^q)^j)= -((α^q)^j*β^j) by ring,←mul_pow,h,one_pow]
      _=-(n:K) := by simp
theorem two_V_no_index {q n b r:Nat} (hq:Odd q) (hn:n=2*q+1) (hbr:n∣2*b+q) (hr:r≤q) :
    ¬n∣b+r := by
  intro h
  obtain ⟨k,hk⟩:=hbr
  obtain ⟨l,hl⟩:=h
  have hEq:n*k+2*r=n*(2*l)+q := by nlinarith
  have hkl:k=2*l := by
    by_contra! hh
    rcases lt_or_gt_of_ne hh with hh|hh
    · have h1:n*(k+1)≤n*(2*l) := Nat.mul_le_mul_left n (by omega)
      rw [Nat.mul_add,Nat.mul_one] at h1
      omega
    · have h1:n*(2*l+1)≤n*k := Nat.mul_le_mul_left n (by omega)
      rw [Nat.mul_add,Nat.mul_one] at h1
      omega
  rw [hkl] at hEq
  obtain ⟨u,hu⟩:=hq
  omega
theorem two_V_arithmetic [NeZero (2:K)] (n q b:Nat) (α:K)
    (hα:∀v:Nat,α^v=1↔n∣v) (hq:Odd q) (hn:n=2*q+1) (hb:n∣2*b+q) :
    (-1:K)^q/2*(∑r∈Finset.range (q+1),(rootSum n α (b+r)*rootSum n α (b+q-r)-rootSum n α (2*b+q))) =
      (n:K)*(q+1)/2 := by
  have hneg:(-1:K)^q=-1 := by
    obtain ⟨m,hm⟩:=hq
    rw [hm,pow_add,pow_mul]
    norm_num
  rw [hneg]
  have he: (∑r∈Finset.range (q+1),(rootSum n α (b+r)*rootSum n α (b+q-r)-rootSum n α (2*b+q))) =
      ∑_r∈Finset.range (q+1),-(n:K) := by
    apply Finset.sum_congr rfl
    intro r hr
    have hh:=two_V_no_index hq hn hb (show r≤q from Nat.lt_succ_iff.mp (Finset.mem_range.mp hr))
    rw [root_sum_exact n α hα (b+r),if_neg hh,root_sum_exact n α hα (2*b+q),if_pos hb,zero_mul,zero_sub]
  rw [he,Finset.sum_const,Finset.card_range,nsmul_eq_mul]
  push_cast
  ring
theorem two_V_nonzero_total [NeZero (2:K)] (n q:Nat) (hn:n=2*q+1) (hq:(q:K)=0) :
    (1:K)-(n:K)+(n:K)*(q+1)/2≠0 := by
  have hneq:(2:K)≠0 := NeZero.ne _
  have hn':(n:K)=1 := by rw [hn]; push_cast; rw [hq]; ring
  rw [hn',hq]
  field_simp
  norm_num
  exact hneq
end CoefficientArithmetic
theorem degree_three_exclusion (q:Nat) (hq:3≤q) (ho:Odd q) :
    ¬(2*q+1)∣q^3-1 := by
  intro hd
  have h1:(2*q+1)∣8*(q^3-1) := dvd_mul_of_dvd_right hd _
  have h2:(2*q+1)∣8*q^3+1 := ⟨4*q^2-2*q+1,by
    have hh:2*q≤4*q^2 := by nlinarith
    rw [Nat.mul_add,Nat.mul_one,Nat.mul_sub]
    have hh':(2*q+1)*(2*q)≤(2*q+1)*(4*q^2) := Nat.mul_le_mul_left _ hh
    have hs:=Nat.sub_add_cancel hh'
    nlinarith⟩
  have hn:0<q^3 := by positivity
  have h9:(2*q+1)∣9 := by
    have hh:=Nat.dvd_sub h2 h1
    have he:8*q^3+1-8*(q^3-1)=9 := by
      rw [Nat.mul_sub,Nat.mul_one]
      have hp:8≤8*q^3 := by nlinarith
      omega
    rwa [he] at hh
  have hle:=Nat.le_of_dvd (by decide :0<9) h9
  have hqle:q≤4 := by omega
  obtain ⟨i,hi⟩:=ho
  have hq3:q=3 := by omega
  rw [hq3] at h9
  norm_num at h9

end
end CyclicCarry

#print axioms CyclicCarry.unitAt_sum
#print axioms CyclicCarry.mass_rel
#print axioms CyclicCarry.rel_comp
#print axioms CyclicCarry.rotate_ne_self
#print axioms CyclicCarry.carry_rel
#print axioms CyclicCarry.carry_mass_drop
#print axioms CyclicCarry.normalize
#print axioms CyclicCarry.radix_period
#print axioms CyclicCarry.rotate_weight
#print axioms CyclicCarry.residue_rel
#print axioms CyclicCarry.digit_value_lt
#print axioms CyclicCarry.digit_value_inj
#print axioms CyclicCarry.normalize_to_digits
#print axioms CyclicCarry.mass_single
#print axioms CyclicCarry.mass_pos_exists
#print axioms CyclicCarry.concentrated
#print axioms CyclicCarry.mass_one
#print axioms CyclicCarry.mass_two
#print axioms CyclicCarry.rel_next_nonneg
#print axioms CyclicCarry.rotate_twice_ne
#print axioms CyclicCarry.one_carry_class
#print axioms CyclicCarry.pair_swap
#print axioms CyclicCarry.two_carry_class
#print axioms CyclicCarry.rel_recover
#print axioms CyclicCarry.value_unitAt
#print axioms CyclicCarry.twoDigits_value_zero
#print axioms CyclicCarry.twoDigits_mass
#print axioms CyclicCarry.twoDigits_small
#print axioms CyclicCarry.one_carry_complete
#print axioms CyclicCarry.two_carry_complete
#print axioms CyclicCarry.root_sum_telescope
#print axioms CyclicCarry.root_sum_exact
#print axioms CyclicCarry.one_V_arithmetic
#print axioms CyclicCarry.two_V_no_index
#print axioms CyclicCarry.two_V_arithmetic
#print axioms CyclicCarry.two_V_nonzero_total
#print axioms CyclicCarry.degree_three_exclusion
