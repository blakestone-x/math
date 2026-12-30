import Mathlib.Tactic
open scoped BigOperators
namespace DicksonOrbit
def gs (A:ℤ) (j:Nat) : ℤ := ∑i∈Finset.range j,A^i
theorem gs_zero (A:ℤ) : gs A 0=0 := by simp [gs]
theorem gs_succ (A:ℤ) (j:Nat) : gs A (j+1)=gs A j+A^j := by simp [gs,Finset.sum_range_succ]
theorem gs_add (A:ℤ) (i j:Nat) : gs A (i+j)=gs A i+A^i*gs A j := by
  induction j with
  | zero=>simp [gs_zero]
  | succ j ih=>
    rw [show i+(j+1)=i+j+1 by omega,gs_succ,ih,gs_succ,pow_add]
    ring
theorem gs_succ_left (A:ℤ) (j:Nat) : gs A (j+1)=1+A*gs A j := by
  rw [show j+1=1+j by omega,gs_add]
  simp [gs]
theorem gs_mul (A:ℤ) (m n:Nat) : gs A (m*n)=gs A m*gs (A^m) n := by
  induction n with
  | zero=>simp [gs_zero]
  | succ n ih=>
    rw [Nat.mul_succ,gs_add,ih,gs_succ,pow_mul]
    ring
theorem gs_pow_sub (A:ℤ) (j:Nat) : (A-1)*gs A j=A^j-1 := by
  induction j with
  | zero=>simp [gs_zero]
  | succ j ih=>rw [gs_succ,mul_add,ih,pow_succ]; ring
theorem pow_first_order (A:ℤ) (j:Nat) : (A-1)^2 ∣ A^j-1-(j:ℤ)*(A-1) := by
  induction j with
  | zero=>simp
  | succ j ih=>
    obtain ⟨q,hq⟩:=ih
    refine ⟨A*q+j,?_⟩
    push_cast
    rw [pow_succ]
    have h:A^j=1+(j:ℤ)*(A-1)+(A-1)^2*q := by linarith
    rw [h]
    ring
theorem gs_first_order (A:ℤ) (j:Nat) :
    (A-1)^2 ∣ gs A j-j-(A-1)*(∑i∈Finset.range j,(i:ℤ)) := by
  induction j with
  | zero=>simp [gs_zero]
  | succ j ih=>
    obtain ⟨q,hq⟩:=ih
    obtain ⟨r,hr⟩:=pow_first_order A j
    refine ⟨q+r,?_⟩
    rw [gs_succ,Finset.sum_range_succ]
    push_cast
    linarith
theorem gs_mod_one {p:Nat} {A:ℤ} (h:(p:ℤ)∣A-1) (j:Nat) :
    (p:ℤ)∣gs A j-j := by
  obtain ⟨k,hk⟩:=h
  induction j with
  | zero=>simp [gs_zero]
  | succ j ih=>
    obtain ⟨u,hu⟩:=ih
    obtain ⟨v,hv⟩:=pow_first_order A j
    refine ⟨u+(j:ℤ)*k+(p:ℤ)*k^2*v,?_⟩
    rw [gs_succ]
    push_cast
    have hh:A^j=1+(j:ℤ)*(A-1)+(A-1)^2*v := by linarith
    rw [hk] at hh
    have hgs:gs A j=(j:ℤ)+(p:ℤ)*u := by linarith
    rw [hh,hgs]
    ring
theorem gs_dvd_prime {p:Nat} {A:ℤ} (h:(p:ℤ)∣A-1) (j:Nat) :
    (p:ℤ)∣gs A j ↔ p∣j := by
  have hh:=gs_mod_one h j
  constructor
  · intro hd
    have h1: (p:ℤ)∣(j:ℤ) := by convert dvd_sub hd hh using 1; ring
    exact Int.natCast_dvd_natCast.mp h1
  · intro hd
    have h1:=dvd_add hh (Int.natCast_dvd_natCast.mpr hd)
    convert h1 using 1; ring
theorem odd_prime_sum {p:Nat} (hp:p.Prime) (h2:p≠2) : p∣∑i∈Finset.range p,i := by
  have h: p∣(∑i∈Finset.range p,i)*2 := by rw [Finset.sum_range_id_mul_two]; exact dvd_mul_right _ _
  rcases hp.dvd_mul.mp h with h|h
  · exact h
  · have hle:=Nat.le_of_dvd (by decide :0<2) h
    have hp2:=hp.two_le
    omega
theorem gs_prime_square {p:Nat} (hp:p.Prime) (h2:p≠2) {A:ℤ} (h:(p:ℤ)∣A-1) :
    (p:ℤ)^2∣gs A p-p := by
  obtain ⟨u,hu⟩:=gs_first_order A p
  obtain ⟨k,hk⟩:=h
  have hs:p∣∑i∈Finset.range p,i := odd_prime_sum hp h2
  obtain ⟨w,hw⟩:=hs
  refine ⟨k^2*u+k*w,?_⟩
  have hw':(∑i∈Finset.range p,(i:ℤ))=(p:ℤ)*w := by
    rw [←Nat.cast_sum,hw,Nat.cast_mul]
  rw [hw',hk] at hu
  linear_combination hu
theorem gs_two_square {A:ℤ} (h:(4:ℤ)∣A-1) : (2:ℤ)^2∣gs A 2-2 := by
  convert h using 1; simp [gs,Finset.sum_range_succ]; ring
def goodPrime (p:Nat) (A:ℤ) : Prop := (p:ℤ)∣A-1 ∧ (p=2→(4:ℤ)∣A-1)
theorem good_pow {p:Nat} {A:ℤ} (h:goodPrime p A) (j:Nat) : goodPrime p (A^j) := by
  constructor
  · rw [←gs_pow_sub]
    exact dvd_mul_of_dvd_left h.1 _
  · intro hp
    rw [←gs_pow_sub]
    exact dvd_mul_of_dvd_left (h.2 hp) _
theorem good_factor {p:Nat} (hp:p.Prime) {A:ℤ} (h:goodPrime p A) :
    ∃ u:ℤ,gs A p=(p:ℤ)*u ∧ ¬(p:ℤ)∣u := by
  have hh:(p:ℤ)^2∣gs A p-p := by
    by_cases hp2:p=2
    · subst p; exact gs_two_square (h.2 rfl)
    · exact gs_prime_square hp hp2 h.1
  obtain ⟨k,hk⟩:=hh
  refine ⟨1+(p:ℤ)*k,by nlinarith,?_⟩
  intro hd
  have h1:(p:ℤ)∣(1:ℤ) := by
    convert dvd_sub hd (dvd_mul_right (p:ℤ) k) using 1; ring
  have h2:p∣1 := Int.natCast_dvd_natCast.mp (by exact_mod_cast h1)
  exact hp.not_dvd_one h2
theorem prime_cancel_factor {p e:Nat} (hp:p.Prime) {u v:ℤ} (hu:¬(p:ℤ)∣u) :
    ((p^(e+1):Nat):ℤ)∣(p:ℤ)*u*v ↔ ((p^e:Nat):ℤ)∣v := by
  rw [Int.natCast_dvd,Int.natAbs_mul,Int.natAbs_mul,Int.natCast_dvd]
  simp only [Int.natAbs_natCast,pow_succ]
  have hcp:(p^e).Coprime u.natAbs := (hp.coprime_iff_not_dvd.mpr (by simpa [←Int.natCast_dvd] using hu)).pow_left _
  constructor
  · intro hd
    have h':p^e∣u.natAbs*v.natAbs := by
      have h'' : p*(p^e)∣p*(u.natAbs*v.natAbs) := by simpa [mul_assoc,mul_comm,mul_left_comm] using hd
      exact (Nat.dvd_of_mul_dvd_mul_left hp.pos h'')
    exact hcp.dvd_of_dvd_mul_left h'
  · intro hd
    have h':p^e∣u.natAbs*v.natAbs := dvd_mul_of_dvd_right hd _
    have h'' := Nat.mul_dvd_mul (dvd_refl p) h'
    simpa [mul_assoc,mul_comm,mul_left_comm] using h''
theorem gs_prime_power {p:Nat} (hp:p.Prime) {A:ℤ} (h:goodPrime p A) (e j:Nat) :
    ((p^e:Nat):ℤ)∣gs A j ↔ p^e∣j := by
  induction e generalizing A j with
  | zero=>simp
  | succ e ih=>
    by_cases hd:p∣j
    · obtain ⟨k,rfl⟩:=hd
      obtain ⟨u,hu,hnu⟩:=good_factor hp h
      rw [gs_mul,hu,prime_cancel_factor hp hnu,ih (good_pow h p)]
      rw [pow_succ, mul_comm (p^e) p]
      exact (Nat.mul_dvd_mul_iff_left hp.pos).symm
    · have hh:¬(p:ℤ)∣gs A j := fun hh=>hd ((gs_dvd_prime h.1 j).mp hh)
      constructor
      · intro hbad
        apply False.elim (hh _)
        exact (show (p:ℤ)∣((p^(e+1):Nat):ℤ) by exact_mod_cast (show p∣p^(e+1) by rw [pow_succ]; exact dvd_mul_left _ _)).trans hbad
      · intro hbad
        exact False.elim (hd ((show p∣p^(e+1) by rw [pow_succ]; exact dvd_mul_left _ _).trans hbad))
def admissible (n:Nat) (A:ℤ) : Prop :=
  (∀p:Nat,p.Prime→p∣n→(p:ℤ)∣A-1) ∧ (4∣n→(4:ℤ)∣A-1)
theorem admissible_prime_power {n p e:Nat} {A:ℤ} (ha:admissible n A) (hp:p.Prime)
    (he:p^e∣n) (j:Nat) : ((p^e:Nat):ℤ)∣gs A j ↔ p^e∣j := by
  by_cases h0:e=0
  · simp [h0]
  have hpdiv:p∣n := (show p∣p^e by
    have hh:1≤e := by omega
    simpa using Nat.pow_dvd_pow p hh).trans he
  have h1:=ha.1 p hp hpdiv
  by_cases h2:p=2
  · by_cases h4:4∣n
    · exact gs_prime_power hp ⟨h1,fun _=>ha.2 h4⟩ e j
    · have he1:e=1 := by
        by_contra! hbad
        have hq:2≤e := by omega
        have hh:4∣p^e := by subst p; exact Nat.pow_dvd_pow 2 hq
        exact h4 (hh.trans he)
      simpa [he1] using gs_dvd_prime h1 j
  · exact gs_prime_power hp ⟨h1,fun h=>False.elim (h2 h)⟩ e j
theorem admissible_divisor {n d:Nat} {A:ℤ} (ha:admissible n A) (hd:d∣n) (j:Nat) :
    (d:ℤ)∣gs A j ↔ d∣j := by
  rw [Int.natCast_dvd]
  constructor
  · intro h
    apply (Nat.dvd_iff_prime_pow_dvd_dvd j d).mpr
    intro p e hp he
    have hh:((p^e:Nat):ℤ)∣gs A j := Int.natCast_dvd.mpr (he.trans h)
    exact (admissible_prime_power ha hp (he.trans hd) j).mp hh
  · intro h
    apply (Nat.dvd_iff_prime_pow_dvd_dvd (gs A j).natAbs d).mpr
    intro p e hp he
    exact Int.natCast_dvd.mp ((admissible_prime_power ha hp (he.trans hd) j).mpr (he.trans h))
theorem admissible_gcd {n:Nat} {A:ℤ} (ha:admissible n A) (j:Nat) :
    n.gcd (gs A j).natAbs=n.gcd j := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    exact (admissible_divisor ha (Nat.gcd_dvd_left _ _) j).mp (Int.natCast_dvd.mpr (Nat.gcd_dvd_right _ _))
  · apply Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
    exact Int.natCast_dvd.mp ((admissible_divisor ha (Nat.gcd_dvd_left _ _) j).mpr (Nat.gcd_dvd_right _ _))
theorem admissible_gs_mod {n:Nat} {A:ℤ} (ha:admissible n A) (j:Nat) :
    (gs A j:ZMod n)=0 ↔ n∣j := by
  rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
  exact admissible_divisor ha (dvd_refl n) j
theorem admissible_pow_period {n:Nat} {A:ℤ} (ha:admissible n A) :
    (A:ZMod n)^n=1 := by
  have h: (gs A n:ZMod n)=0 := (admissible_gs_mod ha n).mpr (dvd_refl _)
  have hh:=congrArg (fun z:ℤ=>(z:ZMod n)) (gs_pow_sub A n)
  push_cast at hh
  rw [h,mul_zero] at hh
  exact sub_eq_zero.mp hh.symm
def trajectory (n:Nat) (A B:ℤ) (j:Nat) : ZMod n := (B:ZMod n)*(gs A j:ZMod n)
def affine (n:Nat) (A B:ℤ) (x:ZMod n) : ZMod n := (A:ZMod n)*x+B
theorem trajectory_iterate (n:Nat) (A B:ℤ) (j:Nat) :
    ((affine n A B)^[j]) 0=trajectory n A B j := by
  induction j with
  | zero=>simp [trajectory,gs_zero]
  | succ j ih=>
    rw [Function.iterate_succ_apply',ih]
    unfold affine trajectory
    rw [gs_succ_left]
    push_cast
    ring
theorem trajectory_add (n:Nat) (A B:ℤ) (i j:Nat) :
    trajectory n A B (i+j)=trajectory n A B i+(A:ZMod n)^i*trajectory n A B j := by
  unfold trajectory
  rw [gs_add]
  push_cast
  ring
theorem trajectory_period {n:Nat} {A B:ℤ} (ha:admissible n A) (hB:IsUnit (B:ZMod n)) (j:Nat) :
    trajectory n A B j=0 ↔ n∣j := by
  unfold trajectory
  constructor
  · intro h
    have he:(gs A j:ZMod n)=0 := hB.mul_left_cancel (by simpa using h)
    exact (admissible_gs_mod ha j).mp he
  · intro h
    rw [(admissible_gs_mod ha j).mpr h,mul_zero]
theorem admissible_unit {n:Nat} (hn:0<n) {A:ℤ} (ha:admissible n A) : IsUnit (A:ZMod n) :=
  IsUnit.of_pow_eq_one (admissible_pow_period ha) (Nat.ne_of_gt hn)
theorem trajectory_distinct {n:Nat} (hn:0<n) {A B:ℤ} (ha:admissible n A)
    (hB:IsUnit (B:ZMod n)) : Function.Injective (fun j:Fin n=>trajectory n A B j.val) := by
  intro i j he
  by_contra! h
  have hunit:=admissible_unit hn ha
  have hstep (x y:Fin n) (hxy:x<y) (hex:trajectory n A B x.val=trajectory n A B y.val) : False := by
    have hlt:x.val<y.val := hxy
    have hsum:=trajectory_add n A B x.val (y.val-x.val)
    have hh:x.val+(y.val-x.val)=y.val := by omega
    rw [hh,←hex] at hsum
    have he0:(A:ZMod n)^x.val*trajectory n A B (y.val-x.val)=0 := by
      have h1:=congrArg (fun z=>z-trajectory n A B x.val) hsum
      simpa using h1.symm
    have hz:trajectory n A B (y.val-x.val)=0 :=
      (hunit.pow _).mul_left_cancel (by simpa using he0)
    have hd: n∣y.val-x.val := (trajectory_period ha hB _).mp hz
    have hnn:=Nat.le_of_dvd (by omega :0<y.val-x.val) hd
    omega
  rcases lt_or_gt_of_ne h with hlt|hlt
  · exact hstep i j hlt he
  · exact hstep j i hlt he.symm
def fullCycle (n:Nat) (A B:ℤ) : Prop := Function.Bijective (fun j:Fin n=>trajectory n A B j.val)
theorem full_cycle_suff {n:Nat} [NeZero n] {A B:ℤ} (ha:admissible n A) (hB:IsUnit (B:ZMod n)) :
    fullCycle n A B := by
  unfold fullCycle
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  exact ⟨trajectory_distinct (Nat.pos_of_ne_zero (NeZero.ne n)) ha hB,by simp [ZMod.card]⟩
theorem full_cycle_unit_B {n:Nat} {A B:ℤ} (hf:fullCycle n A B) : IsUnit (B:ZMod n) := by
  obtain ⟨j,hj⟩:=hf.2 (1:ZMod n)
  exact IsUnit.of_mul_eq_one (gs A j.val:ZMod n) hj
theorem trajectory_projection {n d:Nat} (hd:d∣n) (A B:ℤ) (j:Nat) :
    ZMod.castHom hd (ZMod d) (trajectory n A B j)=trajectory d A B j := by
  unfold trajectory
  simp only [map_mul,map_intCast]
theorem projected_surj {n d:Nat} {A B:ℤ} (hd:d∣n) (hf:fullCycle n A B) :
    Function.Surjective (trajectory d A B) := by
  intro x
  obtain ⟨y,hy⟩:=ZMod.castHom_surjective hd x
  obtain ⟨j,hj⟩:=hf.2 y
  refine ⟨j.val,?_⟩
  change trajectory n A B j.val=y at hj
  rw [←trajectory_projection hd A B,hj]
  exact hy
theorem full_cycle_prime_congruence {n p:Nat} {A B:ℤ} (hp:p.Prime) (hd:p∣n)
    (hA:IsUnit (A:ZMod n)) (hf:fullCycle n A B) :
    (p:ℤ)∣A-1 := by
  letI : Fact p.Prime := ⟨hp⟩
  have hAu:IsUnit (A:ZMod p) := by simpa only [map_intCast] using hA.map (ZMod.castHom hd (ZMod p))
  have hBu:IsUnit (B:ZMod p) := by simpa only [map_intCast] using (full_cycle_unit_B hf).map (ZMod.castHom hd (ZMod p))
  have hs:=projected_surj hd hf
  by_contra hn
  have hne:(A:ZMod p)-1≠0 := by
    intro hc
    apply hn
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd (A-1) p).mp
    simpa using hc
  let x:ZMod p := -(B:ZMod p)/((A:ZMod p)-1)
  obtain ⟨j,hj⟩:=hs x
  have hx:((A:ZMod p)-1)*x=-(B:ZMod p) := by dsimp [x]; field_simp
  have hgs:=congrArg (fun z:ℤ=>(z:ZMod p)) (gs_pow_sub A j)
  push_cast at hgs
  unfold trajectory at hj
  have hw:((A:ZMod p)-1)*((B:ZMod p)*(gs A j:ZMod p))=-(B:ZMod p) := by rw [hj,hx]
  have hprod:(B:ZMod p)*(A:ZMod p)^j=0 := by linear_combination hw-(B:ZMod p)*hgs
  exact (mul_ne_zero hBu.ne_zero (pow_ne_zero _ hAu.ne_zero)) hprod
theorem mod4_units (x:ZMod 4) (hx:IsUnit x) : x=1∨x=-1 := by
  letI : Fact (1<4) := ⟨by decide⟩
  fin_cases x
  · change IsUnit (0:ZMod 4) at hx
    exact False.elim (hx.ne_zero rfl)
  · left; rfl
  · have h:¬IsUnit (2:ZMod 4) := by rw [show (2:ZMod 4)=(2:Nat) by rfl,ZMod.isUnit_iff_coprime]; decide
    change IsUnit (2:ZMod 4) at hx
    exact False.elim (h hx)
  · right; rfl
theorem negone_gs_mod4 {A:ℤ} (h:(A:ZMod 4)=-1) (j:Nat) :
    (gs A j:ZMod 4)=0∨(gs A j:ZMod 4)=1 := by
  induction j with
  | zero=>simp [gs_zero]
  | succ j ih=>
    rw [gs_succ_left]
    push_cast
    rw [h]
    rcases ih with ih|ih <;> rw [ih] <;> norm_num
theorem full_cycle_four_congruence {n:Nat} {A B:ℤ} (hd:4∣n)
    (hA:IsUnit (A:ZMod n)) (hf:fullCycle n A B) :
    (4:ℤ)∣A-1 := by
  have hAu:IsUnit (A:ZMod 4) := by simpa only [map_intCast] using hA.map (ZMod.castHom hd (ZMod 4))
  have hBu:IsUnit (B:ZMod 4) := by simpa only [map_intCast] using (full_cycle_unit_B hf).map (ZMod.castHom hd (ZMod 4))
  rcases mod4_units (A:ZMod 4) hAu with ha|ha
  · apply (ZMod.intCast_zmod_eq_zero_iff_dvd (A-1) 4).mp
    push_cast
    rw [ha,sub_self]
  · obtain ⟨j,hj⟩:=projected_surj hd hf (2:ZMod 4)
    unfold trajectory at hj
    rcases negone_gs_mod4 ha j with h|h
    · rw [h,mul_zero] at hj
      exact False.elim ((show (0:ZMod 4)≠2 by decide) hj)
    · rw [h,mul_one] at hj
      have hnot:¬IsUnit (2:ZMod 4) := by rw [show (2:ZMod 4)=(2:Nat) by rfl,ZMod.isUnit_iff_coprime]; decide
      exact False.elim (hnot (hj ▸ hBu))
theorem full_cycle_iff {n:Nat} [NeZero n] {A B:ℤ} (hA:IsUnit (A:ZMod n)) :
    fullCycle n A B ↔ admissible n A ∧ IsUnit (B:ZMod n) := by
  constructor
  · intro hf
    exact ⟨⟨fun p hp hd=>full_cycle_prime_congruence hp hd hA hf,fun hd=>full_cycle_four_congruence hd hA hf⟩,full_cycle_unit_B hf⟩
  · rintro ⟨ha,hB⟩
    exact full_cycle_suff ha hB
theorem int_unit_coprime (n:Nat) (A:ℤ) :
    IsUnit (A:ZMod n) ↔ A.natAbs.Coprime n := by
  have hh:IsUnit ((A.natAbs:Nat):ZMod n)↔A.natAbs.Coprime n := ZMod.isUnit_iff_coprime _ _
  rw [←hh]
  rcases Int.natAbs_eq A with he|he
  · have h:(A:ZMod n)=(A.natAbs:Nat) := by simpa only [Int.cast_natCast] using congrArg (fun z:ℤ=>(z:ZMod n)) he
    rw [h]
  · have h:(A:ZMod n)=-((A.natAbs:Nat):ZMod n) := by simpa only [Int.cast_natCast,Int.cast_neg] using congrArg (fun z:ℤ=>(z:ZMod n)) he
    rw [h]
    exact ⟨fun h=>by simpa using h.neg,fun h=>h.neg⟩
theorem hull_dobell {n:Nat} [NeZero n] {A B:ℤ} (hA:A.natAbs.Coprime n) :
    fullCycle n A B ↔ admissible n A ∧ B.natAbs.Coprime n := by
  rw [←int_unit_coprime]
  exact full_cycle_iff ((int_unit_coprime _ _).mpr hA)
theorem gs_residue_system {n:Nat} [NeZero n] {A:ℤ} (ha:admissible n A) :
    Function.Bijective (fun j:Fin n=>(gs A j.val:ZMod n)) := by
  have h:=full_cycle_suff (B:=1) ha (by simp)
  simpa [fullCycle,trajectory] using h
theorem sign_uniqueness {n:Nat} (hn:2<n) (A:ℤ) (ha:admissible n A) (hb:admissible n (-A)) : False := by
  have h4:¬4∣n := by
    intro h
    have h1:=dvd_add (ha.2 h) (hb.2 h)
    have h2:(4:ℤ)∣(-2:ℤ) := by convert h1 using 1; ring
    norm_num at h2
  have honly:∀p:Nat,p.Prime→p∣n→p=2 := by
    intro p hp hd
    have h1:=dvd_add (ha.1 p hp hd) (hb.1 p hp hd)
    have h2:(p:ℤ)∣(-2:ℤ) := by convert h1 using 1; ring
    have h3:p∣2 := by simpa using Int.natCast_dvd.mp h2
    have hle:=Nat.le_of_dvd (by decide :0<2) h3
    have hh:=hp.two_le
    omega
  have hd:n∣2 := by
    apply (Nat.dvd_iff_prime_pow_dvd_dvd 2 n).mpr
    intro p e hp he
    by_cases h0:e=0
    · simp [h0]
    have hpdiv:p∣n := (show p∣p^e by simpa using Nat.pow_dvd_pow p (show 1≤e by omega)).trans he
    have hh:=honly p hp hpdiv
    subst p
    have he1:e=1 := by
      by_contra! h
      have h2:4∣2^e := show 2^2∣2^e from Nat.pow_dvd_pow 2 (by omega)
      exact h4 (h2.trans he)
    simp [he1]
  have hle:=Nat.le_of_dvd (by decide :0<2) hd
  omega
end DicksonOrbit

#print axioms DicksonOrbit.gs_zero
#print axioms DicksonOrbit.gs_succ
#print axioms DicksonOrbit.gs_add
#print axioms DicksonOrbit.gs_succ_left
#print axioms DicksonOrbit.gs_mul
#print axioms DicksonOrbit.gs_pow_sub
#print axioms DicksonOrbit.pow_first_order
#print axioms DicksonOrbit.gs_first_order
#print axioms DicksonOrbit.gs_mod_one
#print axioms DicksonOrbit.gs_dvd_prime
#print axioms DicksonOrbit.odd_prime_sum
#print axioms DicksonOrbit.gs_prime_square
#print axioms DicksonOrbit.gs_two_square
#print axioms DicksonOrbit.good_pow
#print axioms DicksonOrbit.good_factor
#print axioms DicksonOrbit.prime_cancel_factor
#print axioms DicksonOrbit.gs_prime_power
#print axioms DicksonOrbit.admissible_prime_power
#print axioms DicksonOrbit.admissible_divisor
#print axioms DicksonOrbit.admissible_gcd
#print axioms DicksonOrbit.admissible_gs_mod
#print axioms DicksonOrbit.admissible_pow_period
#print axioms DicksonOrbit.trajectory_iterate
#print axioms DicksonOrbit.trajectory_add
#print axioms DicksonOrbit.trajectory_period
#print axioms DicksonOrbit.admissible_unit
#print axioms DicksonOrbit.trajectory_distinct
#print axioms DicksonOrbit.full_cycle_suff
#print axioms DicksonOrbit.full_cycle_unit_B
#print axioms DicksonOrbit.trajectory_projection
#print axioms DicksonOrbit.projected_surj
#print axioms DicksonOrbit.full_cycle_prime_congruence
#print axioms DicksonOrbit.mod4_units
#print axioms DicksonOrbit.negone_gs_mod4
#print axioms DicksonOrbit.full_cycle_four_congruence
#print axioms DicksonOrbit.full_cycle_iff
#print axioms DicksonOrbit.int_unit_coprime
#print axioms DicksonOrbit.hull_dobell
#print axioms DicksonOrbit.gs_residue_system
#print axioms DicksonOrbit.sign_uniqueness
