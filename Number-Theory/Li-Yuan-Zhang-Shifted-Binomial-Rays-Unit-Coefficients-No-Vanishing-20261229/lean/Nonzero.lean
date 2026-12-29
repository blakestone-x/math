import Full
import Mathlib.Data.Nat.Choose.Lucas

namespace SignedRayShiftFormal

open SignedRayFormal

theorem coprime_height {a b h : ℕ} (hab : a=b+h) (hc : a.Coprime b) : h.Coprime a := by
  rw [hab] at hc ⊢
  apply Nat.coprime_add_self_right.mpr
  apply Nat.Coprime.symm
  apply Nat.coprime_add_self_right.mp
  simpa [Nat.add_comm,Nat.coprime_comm] using hc

theorem bit_nonzero_eq_one : ∀ x : ZMod 2, x≠0→x=1 := by decide

theorem bit_one_add_one : (1:ZMod 2)+1=0 := by decide

theorem p_three (p a b h : ℕ) [Fact p.Prime] (hab : a=b+h)
    (ha : (a:ZMod p)≠0) (hb : (b:ZMod p)≠0) (hh : (h:ZMod p)≠0) :
    3≤p := by
  have hp := (Fact.out : p.Prime).two_le
  by_contra hn
  have he : p=2 := by omega
  subst p
  have hcast : (a:ZMod 2)=(b:ZMod 2)+(h:ZMod 2) := by
    simpa only [Nat.cast_add] using congrArg (fun n : ℕ => (n:ZMod 2)) hab
  rw [bit_nonzero_eq_one _ hb,bit_nonzero_eq_one _ hh,bit_one_add_one] at hcast
  exact ha hcast

theorem integer_shift_from_solution (a b h K L : ℕ) (hab : a=b+h) (ha : 0<a)
    (hc : a.Coprime b) (c d : ℤ)
    (he : (h:ℤ)*K-(b:ℤ)*L=(a:ℤ)*d-(b:ℤ)*c) :
    ∃ n : ℤ, (K:ℤ)=(b:ℤ)*n+d ∧ (L:ℤ)=(h:ℤ)*n+c-d ∧
      (K:ℤ)+(L:ℤ)=(a:ℤ)*n+c := by
  have hab' : (a:ℤ)=(b:ℤ)+(h:ℤ) := by exact_mod_cast hab
  have hEq : (a:ℤ)*((K:ℤ)-d)=(b:ℤ)*((K:ℤ)+(L:ℤ)-c) := by
    linear_combination he+((K:ℤ))*hab'
  have hdvd : (a:ℤ)∣(b:ℤ)*((K:ℤ)+(L:ℤ)-c) := ⟨(K:ℤ)-d,hEq.symm⟩
  have hc' : IsCoprime (a:ℤ) (b:ℤ) := hc.isCoprime
  obtain ⟨n,hn⟩ := hc'.dvd_of_dvd_mul_left hdvd
  have ha' : 0<(a:ℤ) := by exact_mod_cast ha
  have hK : (K:ℤ)=(b:ℤ)*n+d := by
    rw [hn,mul_left_comm] at hEq
    have hzero : (a:ℤ)*((K:ℤ)-d-(b:ℤ)*n)=0 := by linarith
    have hh := (mul_eq_zero.mp hzero).resolve_left (ne_of_gt ha')
    linarith
  refine ⟨n,hK,?_,?_⟩
  · nlinarith [congrArg (fun z:ℤ => n*z) hab']
  · linarith

theorem all_shifted_carryfree (p a b h : ℕ) [Fact p.Prime] (hab : a=b+h)
    (hb : 0<b) (hh : 0<h) (hc : a.Coprime b)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0) (c d : ℤ) :
    ∃ n : ℤ, ∃ K L : ℕ, CarryFree p K L ∧
      (K:ℤ)=(b:ℤ)*n+d ∧ (L:ℤ)=(h:ℤ)*n+c-d ∧
      (K:ℤ)+(L:ℤ)=(a:ℤ)*n+c := by
  obtain ⟨K,L,hcf,he⟩ := all_carryfree p a b h hab hb hh
    (coprime_height hab hc) (p_three p a b h hab ha hbp hhp) ha hbp hhp ((a:ℤ)*d-(b:ℤ)*c)
  obtain ⟨n,hK,hL,hN⟩ := integer_shift_from_solution a b h K L hab (by omega) hc c d he
  exact ⟨n,K,L,hcf,hK,hL,hN⟩


theorem carry_shift (p K L : ℕ) (hp : 0<p) (hc : CarryFree p K L) :
    ∀ M : ℕ, CarryFree p (p^M*K) (p^M*L) := by
  intro M
  induction M with
  | zero => simpa using hc
  | succ M ih =>
    have hh := CarryFree.step (p:=p) 0 0 (by omega) ih
    simpa [pow_succ',mul_assoc] using hh

theorem carry_append (p : ℕ) (hp : 0<p) {K L : ℕ} (hc : CarryFree p K L)
    {K' L' : ℕ} (hc' : CarryFree p K' L') :
    ∃ M : ℕ, ∀ m≥M, CarryFree p (K+p^m*K') (L+p^m*L') := by
  induction hc with
  | zero =>
    exact ⟨0,fun m _ => by simpa using carry_shift p K' L' hp hc' m⟩
  | @step K L i j hij hc ih =>
    obtain ⟨M,hM⟩ := ih
    refine ⟨M+1,?_⟩
    intro m hm
    cases m with
    | zero => omega
    | succ m =>
      have hh := CarryFree.step i j hij (hM m (by omega))
      convert hh using 1 <;> simp only [pow_succ',Nat.mul_add,mul_assoc] <;> omega

theorem pow_lower (p : ℕ) (hp : 2≤p) : ∀ m : ℕ, m+1≤p^m := by
  intro m
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ]
    nlinarith

theorem high_digit_enlargement (p a b h : ℕ) [Fact p.Prime]
    (hab : a=b+h) (hb : 0<b) (hh : 0<h) (hc : a.Coprime b)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0)
    (u : ℕ) (hu : 0<u) (huCF : CarryFree p (b*u) (h*u)) (c d : ℤ) (N : ℕ) :
    ∃ n : ℤ, (N:ℤ)≤n ∧ ∃ K L : ℕ, CarryFree p K L ∧
      (K:ℤ)=(b:ℤ)*n+d ∧ (L:ℤ)=(h:ℤ)*n+c-d ∧
      (K:ℤ)+(L:ℤ)=(a:ℤ)*n+c := by
  obtain ⟨n,K,L,hcf,hK,hL,hN⟩ := all_shifted_carryfree p a b h hab hb hh hc ha hbp hhp c d
  have hp : 0<p := (Fact.out : p.Prime).pos
  have hp2 : 2≤p := (Fact.out : p.Prime).two_le
  obtain ⟨M,hM⟩ := carry_append p hp hcf huCF
  let m := M+((N:ℤ)-n).toNat
  have hm : M≤m := Nat.le_add_right _ _
  have hm' : (m:ℤ)≤(p:ℤ)^m := by
    exact_mod_cast (Nat.le_trans (Nat.le_succ m) (pow_lower p hp2 m))
  have hbound : (N:ℤ)≤n+(u:ℤ)*(p:ℤ)^m := by
    have h1 : (1:ℤ)≤u := by omega
    have h2 : (0:ℤ)≤(p:ℤ)^m := by positivity
    have h3 : (p:ℤ)^m≤(u:ℤ)*(p:ℤ)^m := by nlinarith
    by_cases hn : (N:ℤ)≤n
    · linarith
    · have h4 : (m:ℤ)≥(N:ℤ)-n := by
        dsimp [m]
        have h := Int.toNat_of_nonneg (show 0≤(N:ℤ)-n by omega)
        omega
      linarith
  refine ⟨n+(u:ℤ)*(p:ℤ)^m,hbound,K+p^m*(b*u),L+p^m*(h*u),hM m hm,?_,?_,?_⟩
  · push_cast
    rw [hK]
    ring
  · push_cast
    rw [hL]
    ring
  · push_cast
    have hab' : (a:ℤ)=(b:ℤ)+(h:ℤ) := by exact_mod_cast hab
    rw [hab'] at hN ⊢
    nlinarith [congrArg (fun z:ℤ => z) hN]


theorem factorial_nonzero (p : ℕ) [Fact p.Prime] (n : ℕ) (hn : n<p) :
    (n.factorial:ZMod p)≠0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.factorial_succ,Nat.cast_mul]
    apply mul_ne_zero
    · intro he
      have hd := (ZMod.natCast_eq_zero_iff _ p).mp he
      exact (not_le_of_gt hn) (Nat.le_of_dvd (by omega) hd)
    · exact ih (by omega)

theorem small_choose_nonzero (p i j : ℕ) [Fact p.Prime] (hij : i+j<p) :
    ((i+j).choose i:ZMod p)≠0 := by
  intro h
  have he := congrArg (fun n : ℕ => (n:ZMod p)) (Nat.add_choose_mul_factorial_mul_factorial j i)
  push_cast at he
  rw [Nat.add_comm j i,h,zero_mul,zero_mul] at he
  exact factorial_nonzero p (i+j) hij he.symm

theorem carryfree_choose_nonzero (p : ℕ) [Fact p.Prime] {K L : ℕ}
    (hcf : CarryFree p K L) : ((K+L).choose K:ZMod p)≠0 := by
  have hp := (Fact.out : p.Prime).pos
  induction hcf with
  | zero => simp
  | @step K L i j hij hcf ih =>
    have hEq : i+p*K+(j+p*L)=i+j+p*(K+L) := by ring
    rw [hEq]
    have he := (ZMod.intCast_eq_intCast_iff _ _ p).mpr
      (Choose.choose_modEq_choose_mod_mul_choose_div (p:=p) (n:=i+j+p*(K+L)) (k:=i+p*K))
    push_cast at he
    rw [Nat.add_mul_mod_self_left,Nat.add_mul_mod_self_left,
      Nat.mod_eq_of_lt hij,Nat.mod_eq_of_lt (show i<p by omega),
      Nat.add_mul_div_left _ _ hp,Nat.add_mul_div_left _ _ hp,
      Nat.div_eq_of_lt hij,Nat.div_eq_of_lt (show i<p by omega)] at he
    simp only [zero_add] at he
    rw [he]
    exact mul_ne_zero (small_choose_nonzero p i j hij) ih

theorem shifted_binomial_nonzero_arbitrarily_large (p a b h : ℕ) [Fact p.Prime]
    (hab : a=b+h) (hb : 0<b) (hh : 0<h) (hc : a.Coprime b)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0)
    (u : ℕ) (hu : 0<u) (huCF : CarryFree p (b*u) (h*u)) (c d : ℤ) (N : ℕ) :
    ∃ n : ℤ, (N:ℤ)≤n ∧ ∃ K Ntop : ℕ, K≤Ntop ∧
      (K:ℤ)=(b:ℤ)*n+d ∧ (Ntop:ℤ)=(a:ℤ)*n+c ∧
      (Ntop.choose K:ZMod p)≠0 := by
  obtain ⟨n,hn,K,L,hcf,hK,hL,hN⟩ := high_digit_enlargement p a b h hab hb hh hc ha hbp hhp
    u hu huCF c d N
  exact ⟨n,hn,K,K+L,by omega,hK,by exact_mod_cast hN,carryfree_choose_nonzero p hcf⟩


theorem positive_unshifted_carryfree (p a b h : ℕ) [Fact p.Prime] (hab : a=b+h)
    (hb : 0<b) (hh : 0<h) (hc : a.Coprime b)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0) :
    ∃ u : ℕ, 0<u ∧ CarryFree p (b*u) (h*u) := by
  let j := ((h:ZMod p)/(b:ZMod p)).val
  have hj : j<p := ZMod.val_lt _
  have hjc : (j:ZMod p)=(h:ZMod p)/(b:ZMod p) := ZMod.natCast_zmod_val _
  have hjlegal : 1+j<p := by
    by_contra hn
    have he : j+1=p := by omega
    have he' : (j:ZMod p)+1=0 := by
      simpa only [Nat.cast_add,Nat.cast_one,ZMod.natCast_self] using
        congrArg (fun n : ℕ => (n:ZMod p)) he
    have hab' : (a:ZMod p)=(b:ZMod p)+(h:ZMod p) := by
      simpa only [Nat.cast_add] using congrArg (fun n : ℕ => (n:ZMod p)) hab
    have hm := (div_eq_iff hbp).mp hjc.symm
    apply ha
    linear_combination hab'+hm+(b:ZMod p)*he'
  have hcast : ((-(h:ℤ)+(b:ℤ)*j:ℤ):ZMod p)=0 := by
    push_cast
    rw [hjc]
    field_simp
    ring
  let w : ℤ := (-(h:ℤ)+(b:ℤ)*j)/(p:ℤ)
  have hw : (p:ℤ)*w=-(h:ℤ)+(b:ℤ)*j :=
    Int.mul_ediv_cancel' (int_divisible_of_cast_zero p _ hcast)
  obtain ⟨K,L,hCF,hRep⟩ := all_carryfree p a b h hab hb hh (coprime_height hab hc)
    (p_three p a b h hab ha hbp hhp) ha hbp hhp w
  let K' := 1+p*K
  let L' := j+p*L
  have hCF' : CarryFree p K' L' := CarryFree.step 1 j hjlegal hCF
  have he : (h:ℤ)*K'-(b:ℤ)*L'=(a:ℤ)*0-(b:ℤ)*0 := by
    dsimp [K',L']
    nlinarith [congrArg (fun z:ℤ => (p:ℤ)*z) hRep]
  obtain ⟨n,hK,hL,hN⟩ := integer_shift_from_solution a b h K' L' hab (by omega) hc 0 0 he
  have hkpos : (0:ℤ)<K' := by dsimp [K']; positivity
  have hnp : 0<n := by
    have hb' : (0:ℤ)≤b := by omega
    by_contra hn
    have hm := mul_nonpos_of_nonneg_of_nonpos hb' (le_of_not_gt hn)
    linarith
  let u := n.toNat
  have hu : 0<u := by dsimp [u]; omega
  have hun : (u:ℤ)=n := Int.toNat_of_nonneg hnp.le
  have hKe : K'=b*u := by
    have he' : (K':ℤ)=(b:ℤ)*(u:ℤ) := by rw [hun]; linarith
    exact_mod_cast he'
  have hLe : L'=h*u := by
    have he' : (L':ℤ)=(h:ℤ)*(u:ℤ) := by rw [hun]; linarith
    exact_mod_cast he'
  exact ⟨u,hu,by simpa only [←hKe,←hLe] using hCF'⟩

theorem every_shift_nonzero (p a b h : ℕ) [Fact p.Prime]
    (hab : a=b+h) (hb : 0<b) (hh : 0<h) (hc : a.Coprime b)
    (ha : (a:ZMod p)≠0) (hbp : (b:ZMod p)≠0) (hhp : (h:ZMod p)≠0)
    (c d : ℤ) (N : ℕ) :
    ∃ n : ℤ, (N:ℤ)≤n ∧ ∃ K Ntop : ℕ, K≤Ntop ∧
      (K:ℤ)=(b:ℤ)*n+d ∧ (Ntop:ℤ)=(a:ℤ)*n+c ∧
      (Ntop.choose K:ZMod p)≠0 := by
  obtain ⟨u,hu,huCF⟩ := positive_unshifted_carryfree p a b h hab hb hh hc ha hbp hhp
  exact shifted_binomial_nonzero_arbitrarily_large p a b h hab hb hh hc ha hbp hhp u hu huCF c d N

#print axioms positive_unshifted_carryfree
#print axioms every_shift_nonzero
#print axioms factorial_nonzero
#print axioms small_choose_nonzero
#print axioms carryfree_choose_nonzero
#print axioms shifted_binomial_nonzero_arbitrarily_large
#print axioms carry_shift
#print axioms carry_append
#print axioms pow_lower
#print axioms high_digit_enlargement
#print axioms coprime_height
#print axioms p_three
#print axioms integer_shift_from_solution
#print axioms all_shifted_carryfree
end SignedRayShiftFormal
