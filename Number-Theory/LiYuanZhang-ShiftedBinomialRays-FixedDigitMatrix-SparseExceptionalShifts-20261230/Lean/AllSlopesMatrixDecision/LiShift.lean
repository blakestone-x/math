import LiAutomaton

namespace LiShift
open SignedRayFormal SignedRayShiftFormal LiAutomaton
noncomputable section

theorem choose_cf_all (p : ℕ) [Fact p.Prime] (K L : ℕ)
    (h : ((K+L).choose K:ZMod p)≠0) : CarryFree p K L := by
  have hp := (Fact.out : p.Prime).pos
  have hp2 := (Fact.out : p.Prime).two_le
  generalize hsum : K+L=n
  induction n using Nat.strong_induction_on generalizing K L with
  | h n ih =>
    by_cases hz : n=0
    · have hK : K=0 := by omega
      have hL : L=0 := by omega
      subst K; subst L; exact CarryFree.zero
    · let i := K%p
      let j := L%p
      let k := K/p
      let l := L/p
      have hi : i<p := Nat.mod_lt _ hp
      have hj : j<p := Nat.mod_lt _ hp
      have hK : K=i+p*k := (Nat.mod_add_div K p).symm
      have hL : L=j+p*l := (Nat.mod_add_div L p).symm
      have hEq : K+L=i+j+p*(k+l) := by rw [hK,hL]; ring
      have he := (ZMod.intCast_eq_intCast_iff _ _ p).mpr
        (Choose.choose_modEq_choose_mod_mul_choose_div (p:=p) (n:=K+L) (k:=K))
      push_cast at he
      have hmod : (K+L)%p=(i+j)%p := by rw [hEq,Nat.add_mul_mod_self_left]
      have hij : i+j<p := by
        by_contra! hbad
        have hlow : (i+j)%p=i+j-p := by
          rw [Nat.mod_eq_sub_mod hbad,Nat.mod_eq_of_lt (by omega)]
        have hlt : (i+j)%p < i := by omega
        have hz : (((K+L)%p).choose (K%p):ZMod p)=0 := by
          rw [hmod]
          change (((i+j)%p).choose i:ZMod p)=0
          rw [Nat.choose_eq_zero_of_lt hlt,Nat.cast_zero]
        rw [hz,zero_mul] at he
        exact h he
      have hhigh : (K+L)/p=k+l := by rw [hEq,Nat.add_mul_div_left _ _ hp,Nat.div_eq_of_lt hij,zero_add]
      have hlow : (K+L)%p=i+j := hmod.trans (Nat.mod_eq_of_lt hij)
      have hmodK : K%p=i := rfl
      have hdivK : K/p=k := rfl
      rw [hhigh,hlow,hmodK,hdivK] at he
      have hprod : ((i+j).choose i:ZMod p)*((k+l).choose k:ZMod p)≠0 := by rwa [←he]
      have hsmall : k+l<n := by
        by_cases hKpos : 0<K
        · have hk : k<K := Nat.div_lt_self hKpos hp2
          have hl : l≤L := Nat.div_le_self _ _
          omega
        · have hLpos : 0<L := by omega
          have hl : l<L := Nat.div_lt_self hLpos hp2
          have hk : k≤K := Nat.div_le_self _ _
          omega
      have hc := ih (k+l) hsmall k l (right_ne_zero_of_mul hprod) rfl
      rw [hK,hL]
      exact CarryFree.step i j hij hc

theorem choose_cf_all_iff (p : ℕ) [Fact p.Prime] (K L : ℕ) :
    ((K+L).choose K:ZMod p)≠0 ↔ CarryFree p K L :=
  ⟨choose_cf_all p K L,carryfree_choose_nonzero p⟩

theorem full_digits_carryfree (p : ℕ) (hp : 2≤p) (m : ℕ) (K L : ℕ)
    (he : K+L=p^m-1) : CarryFree p K L := by
  induction m generalizing K L with
  | zero =>
    simp at he
    have hK : K=0 := by omega
    have hL : L=0 := by omega
    subst K;subst L;exact CarryFree.zero
  | succ m ih =>
    let i := K%p
    let j := L%p
    let k := K/p
    let l := L/p
    have hp0 : 0<p := by omega
    have hi : i<p := Nat.mod_lt _ hp0
    have hj : j<p := Nat.mod_lt _ hp0
    have hK : K=i+p*k := (Nat.mod_add_div K p).symm
    have hL : L=j+p*l := (Nat.mod_add_div L p).symm
    have hEq : K+L=i+j+p*(k+l) := by rw [hK,hL]; ring
    have hP : 0<p^m := by positivity
    have hfull : p^(m+1)-1=(p-1)+p*(p^m-1) := by
      rw [pow_succ',Nat.mul_sub_left_distrib,Nat.mul_one]
      have hle : p≤p*p^m := by simpa using Nat.mul_le_mul_left p (show 1≤p^m by omega)
      omega
    have hmod := congrArg (fun a=>a%p) (he.trans hfull)
    rw [hEq] at hmod
    change (i+j+p*(k+l))%p=(p-1+p*(p^m-1))%p at hmod
    rw [Nat.add_mul_mod_self_left,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (show p-1<p by omega)] at hmod
    have hij : i+j = p-1 := by
      by_cases h : i+j<p
      · rwa [Nat.mod_eq_of_lt h] at hmod
      · have hh : (i+j)%p = i+j-p := by
          rw [Nat.mod_eq_sub_mod (by omega : p ≤ i+j),Nat.mod_eq_of_lt (by omega)]
        omega
    have htail : k+l=p^m-1 := by
      have hh := he.trans hfull
      rw [hEq,hij] at hh
      have hmul : p*(k+l)=p*(p^m-1) := by omega
      exact Nat.eq_of_mul_eq_mul_left hp0 hmul
    rw [hK,hL]
    exact CarryFree.step i j (by omega) (ih k l htail)

theorem unshifted_block (p A b : ℕ) [Fact p.Prime] (hA : 0<A) (hb : 0<b)
    (hpab : ¬p∣A+b) :
    ∃ u : ℕ, 0<u ∧ CarryFree p (b*u) (A*u) := by
  let a := A+b
  have ha : 0<a := by dsimp [a]; omega
  letI : NeZero a := ⟨ha.ne'⟩
  have hcop : p.Coprime a := (Fact.out : p.Prime).coprime_iff_not_dvd.mpr hpab
  let v : (ZMod a)ˣ := ZMod.unitOfCoprime p hcop
  let m := orderOf v
  have hm : 0<m := orderOf_pos v
  have hpow : (p:ZMod a)^m=1 := by
    have h := congrArg (fun u : (ZMod a)ˣ=>(u:ZMod a)) (pow_orderOf_eq_one v)
    change ((v^m : (ZMod a)ˣ):ZMod a)=((1:(ZMod a)ˣ):ZMod a) at h
    change (v:ZMod a)^m=1 at h
    have hv : (v:ZMod a)=(p:ZMod a) := ZMod.coe_unitOfCoprime p hcop
    rwa [hv] at h
  have hp2 := (Fact.out : p.Prime).two_le
  have hP : 1<p^m := by
    have hh : p^1≤p^m := Nat.pow_le_pow_right (by omega : 0<p) hm
    rw [pow_one] at hh
    exact (show 1<p by omega).trans_le hh
  have hz : ((p^m-1:ℕ):ZMod a)=0 := by
    rw [Nat.cast_sub hP.le,Nat.cast_pow,Nat.cast_one,hpow,sub_self]
  have hdiv : a∣p^m-1 := (ZMod.natCast_eq_zero_iff _ _).mp hz
  let u := (p^m-1)/a
  have hu : u*a=p^m-1 := Nat.div_mul_cancel hdiv
  have hu' : 0<u := by
    by_contra! h
    have hz' : u=0 := Nat.le_zero.mp h
    rw [hz',zero_mul] at hu
    omega
  refine ⟨u,hu',full_digits_carryfree p hp2 m (b*u) (A*u) ?_⟩
  rw [←Nat.add_mul,Nat.add_comm,Nat.mul_comm]
  exact hu

theorem shift_from_congruence (A b : ℕ) (hA : 0<A) (c d : ℤ) (U V : ℕ)
    (he : (A:ℤ)*U-(b:ℤ)*V=((A+b:ℕ):ℤ)*d-(b:ℤ)*c)
    (hcong : (V:ZMod A)=((c-d:ℤ):ZMod A)) :
    ∃ n : ℤ, (U:ℤ)=(b:ℤ)*n+d ∧ (V:ℤ)=(A:ℤ)*n+c-d := by
  have hh : (((V:ℕ):ℤ):ZMod A)=((c-d:ℤ):ZMod A) := by simpa using hcong
  have hm := (ZMod.intCast_eq_intCast_iff _ _ A).mp hh.symm
  obtain ⟨n,hn⟩ := (Int.modEq_iff_dvd.mp hm)
  have hV : (V:ℤ)=(A:ℤ)*n+c-d := by linarith
  refine ⟨n,?_,hV⟩
  rw [hV] at he
  push_cast at he
  have hz : (A:ℤ)*((U:ℤ)-(b:ℤ)*n-d)=0 := by linear_combination he
  have hAz : (A:ℤ)≠0 := by omega
  have hh := (mul_eq_zero.mp hz).resolve_left hAz
  linarith

def ProperValue (A b : ℕ) (c d n : ℤ) (U T : ℕ) :=
  U≤T ∧ (U:ℤ)=(b:ℤ)*n+d ∧ (T:ℤ)=((A+b:ℕ):ℤ)*n+c

def EventuallyZero (p A b : ℕ) (c d : ℤ) :=
  ∃ N : ℕ,∀ n : ℤ,(N:ℤ)≤n→∀ U T : ℕ,ProperValue A b c d n U T→(T.choose U:ZMod p)=0

theorem any_nonzero_rep (p A b : ℕ) [Fact p.Prime] (c d n : ℤ) (U T : ℕ)
    (hp : ProperValue A b c d n U T) (hn : (T.choose U:ZMod p)≠0) :
    ∃ K L : ℕ,CarryFree p K L ∧ (A:ℤ)*K-(b:ℤ)*L=((A+b:ℕ):ℤ)*d-(b:ℤ)*c ∧
      (L:ZMod A)=((c-d:ℤ):ZMod A) := by
  let L := T-U
  have hT : T=U+L := by dsimp [L]; have h:=hp.1; omega
  have hcf : CarryFree p U L := choose_cf_all p U L (by rwa [←hT])
  have hL : (L:ℤ)=(T:ℤ)-U := by dsimp [L]; exact Int.ofNat_sub hp.1
  have hLv : (L:ℤ)=(A:ℤ)*n+c-d := by rw [hL,hp.2.1,hp.2.2]; push_cast; ring
  refine ⟨U,L,hcf,?_,?_⟩
  · rw [hp.2.1,hLv]
    push_cast
    ring
  · have hh := congrArg (fun x : ℤ=>(x:ZMod A)) hLv
    push_cast at hh
    simpa using hh

theorem representation_iff_not_eventual (p A b : ℕ) [Fact p.Prime] (hA : 0<A) (hb : 0<b)
    (hpab : ¬p∣A+b) (c d : ℤ) :
    ¬EventuallyZero p A b c d ↔
      ∃ U V : ℕ,CarryFree p U V ∧
        (A:ℤ)*U-(b:ℤ)*V=((A+b:ℕ):ℤ)*d-(b:ℤ)*c ∧ (V:ZMod A)=((c-d:ℤ):ZMod A) := by
  constructor
  · intro hn
    by_contra h
    apply hn
    refine ⟨0,?_⟩
    intro n _ U T hp
    by_contra hNZ
    exact h (any_nonzero_rep p A b c d n U T hp hNZ)
  · rintro ⟨U,V,hcf,he,hw⟩ ⟨N,hN⟩
    obtain ⟨n,hU,hV⟩ := shift_from_congruence A b hA c d U V he hw
    obtain ⟨u,hu,huCF⟩ := unshifted_block p A b hA hb hpab
    obtain ⟨M,hM⟩ := carry_append p (Fact.out : p.Prime).pos hcf huCF
    let m := M+((N:ℤ)-n).toNat+1
    have hm : M≤m := by dsimp [m]; omega
    have hpow : (m:ℤ)+1≤(p:ℤ)^m := by exact_mod_cast pow_lower p (Fact.out : p.Prime).two_le m
    have hm2 : (N:ℤ)-n≤(m:ℤ) := by dsimp [m]; omega
    have hun : (1:ℤ)≤u := by exact_mod_cast hu
    have hpu : ((p:ℤ)^m)≤(u:ℤ)*(p:ℤ)^m := by nlinarith [mul_nonneg (sub_nonneg.mpr hun) (show 0≤(p:ℤ)^m by positivity)]
    let n' := n+(u:ℤ)*(p:ℤ)^m
    have hnn : (N:ℤ)≤n' := by dsimp [n']; linarith
    let U' := U+p^m*(b*u)
    let V' := V+p^m*(A*u)
    have hcf' : CarryFree p U' V' := hM m hm
    have hproper : ProperValue A b c d n' U' (U'+V') := by
      refine ⟨by omega,?_,?_⟩
      · dsimp [n',U']
        linear_combination hU
      · dsimp [n',U',V']
        linear_combination hU+hV
    exact (carryfree_choose_nonzero p hcf') (hN n' hnn U' (U'+V') hproper)

theorem nonnegative_digit_criterion (p A b : ℕ) [Fact p.Prime] [NeZero A]
    (hA : 0<A) (hb : 0<b) (hpab : ¬p∣A+b) (c d : ℤ) (es : List (Fin p))
    (he : (value p es:ℤ)=((A+b:ℕ):ℤ)*d-(b:ℤ)*c) :
    ¬EventuallyZero p A b c d ↔ accepts p A b (Fact.out : p.Prime).pos ((c-d:ℤ):ZMod A) es := by
  rw [representation_iff_not_eventual p A b hA hb hpab c d,matrix_criterion,he]

theorem complementary_proper {A b : ℕ} {c d n : ℤ} {U T : ℕ}
    (h : ProperValue A b c d n U T) : ProperValue b A c (c-d) n (T-U) T := by
  refine ⟨Nat.sub_le _ _,?_,?_⟩
  · rw [Int.ofNat_sub h.1,h.2.1,h.2.2]
    push_cast
    ring
  · rw [Nat.add_comm]
    exact h.2.2

theorem eventual_symmetry (p A b : ℕ) (c d : ℤ) :
    EventuallyZero p A b c d ↔ EventuallyZero p b A c (c-d) := by
  have one_direction (A b : ℕ) (c d : ℤ) (h : EventuallyZero p A b c d) :
      EventuallyZero p b A c (c-d) := by
    obtain ⟨N,hN⟩ := h
    refine ⟨N,?_⟩
    intro n hn U T hp
    have h := complementary_proper hp
    rw [show c-(c-d)=d by ring] at h
    have hz := hN n hn (T-U) T h
    rw [Nat.choose_symm hp.1] at hz
    exact hz
  exact ⟨one_direction A b c d,fun h=>by simpa [show c-(c-d)=d by ring] using one_direction b A c (c-d) h⟩

theorem negative_digit_criterion (p A b : ℕ) [Fact p.Prime] [NeZero b]
    (hA : 0<A) (hb : 0<b) (hpab : ¬p∣A+b) (c d : ℤ) (es : List (Fin p))
    (he : (value p es:ℤ)=-(((A+b:ℕ):ℤ)*d-(b:ℤ)*c)) :
    ¬EventuallyZero p A b c d ↔ accepts p b A (Fact.out : p.Prime).pos (d:ZMod b) es := by
  rw [eventual_symmetry]
  have h' : (value p es:ℤ)=((b+A:ℕ):ℤ)*(c-d)-(A:ℤ)*c := by
    rw [he]
    push_cast
    ring
  have hpba : ¬p∣b+A := by rwa [Nat.add_comm]
  simpa [show c-(c-d)=d by ring] using nonnegative_digit_criterion p b A hb hA hpba c (c-d) es h'

/-- Exact fixed finite digit-matrix criterion for every slope, including
noncoprime a,b. The sign selects the original or complementary slope. -/
theorem signed_digit_criterion (p A b : ℕ) [Fact p.Prime] [NeZero A] [NeZero b]
    (hA : 0<A) (hb : 0<b) (hpab : ¬p∣A+b) (c d : ℤ) (es : List (Fin p))
    (he : (value p es:ℤ)=|((A+b:ℕ):ℤ)*d-(b:ℤ)*c|) :
    ¬EventuallyZero p A b c d ↔
      (if 0≤((A+b:ℕ):ℤ)*d-(b:ℤ)*c then
        accepts p A b (Fact.out : p.Prime).pos ((c-d:ℤ):ZMod A) es
      else accepts p b A (Fact.out : p.Prime).pos (d:ZMod b) es) := by
  split
  · rename_i h
    rw [abs_of_nonneg h] at he
    exact nonnegative_digit_criterion p A b hA hb hpab c d es he
  · rename_i h
    rw [abs_of_neg (lt_of_not_ge h)] at he
    exact negative_digit_criterion p A b hA hb hpab c d es he

theorem step_finite_digits (p A b : ℕ) (e : Fin p) (s s' : State A b) :
    Step p A b e s s' ↔ ∃ i j : Fin p, i.val+j.val<p ∧
      t s+(A:ℤ)*i.val-(b:ℤ)*j.val-e.val=(p:ℤ)*t s' ∧
      w s'=w s+z s*(j.val:ZMod A) ∧ z s'=(p:ZMod A)*z s := by
  constructor
  · rintro ⟨i,j,hij,ht,hw,hz⟩
    exact ⟨⟨i,by omega⟩,⟨j,by omega⟩,hij,ht,hw,hz⟩
  · rintro ⟨i,j,hij,ht,hw,hz⟩
    exact ⟨i.val,j.val,hij,ht,hw,hz⟩

theorem accepts_padding (p A b : ℕ) (hp : 0<p) (h : ZMod A) [NeZero A]
    (es : List (Fin p)) (m : ℕ) :
    accepts p A b hp h (es++List.replicate m ⟨0,hp⟩) ↔ accepts p A b hp h es := by
  rw [matrix_criterion,matrix_criterion,value_append_zeros]

theorem all_shifts_matrix_decision (p A b : ℕ) [Fact p.Prime] [NeZero A] [NeZero b]
    (hA : 0<A) (hb : 0<b) (hpab : ¬p∣A+b) (c d : ℤ) :
    ∃ es : List (Fin p), (value p es:ℤ)=|((A+b:ℕ):ℤ)*d-(b:ℤ)*c| ∧
      (¬EventuallyZero p A b c d ↔
        if 0≤((A+b:ℕ):ℤ)*d-(b:ℤ)*c then
          accepts p A b (Fact.out : p.Prime).pos ((c-d:ℤ):ZMod A) es
        else accepts p b A (Fact.out : p.Prime).pos (d:ZMod b) es) := by
  let δ := ((A+b:ℕ):ℤ)*d-(b:ℤ)*c
  obtain ⟨es,he⟩ := exists_digit_word p (Fact.out : p.Prime).two_le δ.natAbs
  have hδ : (value p es:ℤ)=|δ| := by rw [he,Int.natCast_natAbs]
  exact ⟨es,hδ,signed_digit_criterion p A b hA hb hpab c d es hδ⟩

theorem nonzero_arbitrarily_large (p A b : ℕ) (c d : ℤ) :
    ¬EventuallyZero p A b c d ↔
      ∀ N : ℕ,∃ n : ℤ, (N:ℤ)≤n ∧ ∃ U T : ℕ, ProperValue A b c d n U T ∧ (T.choose U:ZMod p)≠0 := by
  constructor
  · intro hn N
    by_contra! h
    apply hn
    exact ⟨N,fun n hn U T hp=>h n hn U T hp⟩
  · rintro h ⟨N,hN⟩
    obtain ⟨n,hn,U,T,hp,hNZ⟩ := h N
    exact hNZ (hN n hn U T hp)

theorem one_nonzero_iff_not_eventual (p A b : ℕ) [Fact p.Prime] (hA : 0<A) (hb : 0<b)
    (hpab : ¬p∣A+b) (c d : ℤ) :
    (∃ n : ℤ,∃ U T : ℕ,ProperValue A b c d n U T ∧ (T.choose U:ZMod p)≠0) ↔
      ¬EventuallyZero p A b c d := by
  constructor
  · rintro ⟨n,U,T,hp,hNZ⟩
    exact (representation_iff_not_eventual p A b hA hb hpab c d).mpr (any_nonzero_rep p A b c d n U T hp hNZ)
  · intro hn
    obtain ⟨n,_,U,T,hp,hNZ⟩ := (nonzero_arbitrarily_large p A b c d).mp hn 0
    exact ⟨n,U,T,hp,hNZ⟩

theorem all_large_proper (A b : ℕ) (hA : 0<A) (hb : 0<b) (c d : ℤ) :
    ∃ N : ℕ,∀ n : ℤ,(N:ℤ)≤n→∃ U T : ℕ,ProperValue A b c d n U T := by
  let N := c.natAbs + d.natAbs + 1
  refine ⟨N,?_⟩
  intro n hn
  have hn0 : 0≤n := by dsimp [N] at hn; omega
  have hA' : (1:ℤ)≤A := by omega
  have hb' : (1:ℤ)≤b := by omega
  have h1 : n≤(b:ℤ)*n := by nlinarith [mul_nonneg (sub_nonneg.mpr hb') hn0]
  have h2 : n≤(A:ℤ)*n := by nlinarith [mul_nonneg (sub_nonneg.mpr hA') hn0]
  have hU : 0≤(b:ℤ)*n+d := by dsimp [N] at hn; omega
  have hV : 0≤(A:ℤ)*n+c-d := by dsimp [N] at hn; omega
  let U := ((b:ℤ)*n+d).toNat
  let V := ((A:ℤ)*n+c-d).toNat
  have hu : (U:ℤ)=(b:ℤ)*n+d := Int.toNat_of_nonneg hU
  have hv : (V:ℤ)=(A:ℤ)*n+c-d := Int.toNat_of_nonneg hV
  refine ⟨U,U+V,by omega,hu,?_⟩
  push_cast
  rw [hu,hv]
  ring

end
end LiShift
#print axioms LiShift.choose_cf_all
#print axioms LiShift.choose_cf_all_iff
#print axioms LiShift.full_digits_carryfree
#print axioms LiShift.unshifted_block
#print axioms LiShift.shift_from_congruence
#print axioms LiShift.any_nonzero_rep
#print axioms LiShift.representation_iff_not_eventual
#print axioms LiShift.nonnegative_digit_criterion
#print axioms LiShift.complementary_proper
#print axioms LiShift.eventual_symmetry
#print axioms LiShift.negative_digit_criterion
#print axioms LiShift.signed_digit_criterion
#print axioms LiShift.step_finite_digits
#print axioms LiShift.accepts_padding
#print axioms LiShift.all_shifts_matrix_decision
#print axioms LiShift.nonzero_arbitrarily_large
#print axioms LiShift.one_nonzero_iff_not_eventual
#print axioms LiShift.all_large_proper
