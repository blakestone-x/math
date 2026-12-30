import YankLift

namespace YankovskiyNorm

open Yankovskiy YankovskiyGroup YankovskiyGroup.Raw YankovskiyCentral YankovskiyLift
open scoped BigOperators

noncomputable section

variable {p m : ℕ} [Fact p.Prime] [Fact (0 < m)]

local instance : NeZero (p*m) := ⟨Nat.ne_of_gt (Nat.mul_pos (Fact.out : p.Prime).pos (Fact.out : 0 < m))⟩

def pack (c : Fin m) (j : Fin p) : ZMod (p*m) := (c.val+m*j.val:ℕ)

omit [Fact (Nat.Prime p)] [Fact (0 < m)] in
theorem pack_lt (c : Fin m) (j : Fin p) : c.val+m*j.val < p*m := by
  have hh := Nat.mul_le_mul_left m (show j.val+1≤p by omega)
  rw [Nat.mul_add,mul_one,mul_comm m p] at hh
  have hc := c.isLt
  omega

omit [Fact (Nat.Prime p)] [Fact (0 < m)] in
theorem pack_val (c : Fin m) (j : Fin p) : (pack c j).val=c.val+m*j.val := by
  unfold pack
  rw [ZMod.val_natCast,Nat.mod_eq_of_lt (pack_lt c j)]

def pos (t : ZMod (p*m)) : Fin m :=
  ⟨t.val%m,Nat.mod_lt _ (Fact.out : 0 < m)⟩

def arr (t : ZMod (p*m)) : Fin p :=
  ⟨t.val/m,by
    apply (Nat.div_lt_iff_lt_mul (Fact.out : 0 < m)).mpr
    exact ZMod.val_lt t⟩

omit [Fact (Nat.Prime p)] in
theorem pos_pack (c : Fin m) (j : Fin p) : pos (pack c j)=c := by
  apply Fin.ext
  change (pack c j).val%m=c.val
  rw [pack_val,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt c.isLt]

theorem arr_pack (c : Fin m) (j : Fin p) : arr (pack c j)=j := by
  apply Fin.ext
  change (pack c j).val/m=j.val
  rw [pack_val,Nat.add_mul_div_left _ _ (Fact.out : 0 < m),Nat.div_eq_of_lt c.isLt,zero_add]

theorem pack_pos_arr (t : ZMod (p*m)) : pack (pos t) (arr t)=t := by
  unfold pack
  change ((t.val%m+m*(t.val/m):ℕ):ZMod (p*m))=t
  rw [Nat.mod_add_div,ZMod.natCast_zmod_val]

def packEquiv : Fin m×Fin p≃ZMod (p*m) where
  toFun x := pack x.1 x.2
  invFun t := (pos t,arr t)
  left_inv := by rintro ⟨c,j⟩; simp [pos_pack,arr_pack]
  right_inv := pack_pos_arr

def finShift (n : ℕ) : Fin p := ⟨n%p,Nat.mod_lt _ (Fact.out : p.Prime).pos⟩

omit [Fact (0 < m)] in
theorem pack_arrow_shift (c : Fin m) (j : Fin p) (n : ℕ) :
    pack c (j+finShift n)=pack c j+((m*n:ℕ):ZMod (p*m)) := by
  have hj : (j+finShift n).val=(j.val+n)%p := by
    rw [Fin.val_add]
    change (j.val+n%p)%p=(j.val+n)%p
    rw [add_comm j.val (n%p),Nat.mod_add_mod,add_comm]
  unfold pack
  rw [hj]
  push_cast
  have he := congrArg (fun n : ℕ => (n:ZMod (p*m))) (Nat.mod_add_div (j.val+n) p)
  push_cast at he
  have hz : (p:ZMod (p*m))*(m:ZMod (p*m))=0 := by rw [←Nat.cast_mul,ZMod.natCast_self]
  linear_combination (m:ZMod (p*m))*he - ((j.val+n)/p:ℕ)*hz

omit [Fact (Nat.Prime p)] [Fact (0 < m)] in
theorem pack_next_regular (c : Fin m) (j : Fin p) (hc : c.val+1 < m) :
    pack (finRotate m c) j=pack c j+1 := by
  unfold pack
  rw [rotate_val,Nat.mod_eq_of_lt hc]
  push_cast
  ring

omit [Fact (0 < m)] in
theorem pack_next_wrap (c : Fin m) (j : Fin p) (hc : c.val+1=m) :
    pack (finRotate m c) (finRotate p j)=pack c j+1 := by
  let d := finRotate m c
  have hd : d.val=0 := by rw [rotate_val,hc,Nat.mod_self]
  have hs : finShift (p:=p) 1=(1:Fin p) := by apply Fin.ext; rfl
  rw [finRotate_apply j,←hs]
  change pack d (j+finShift 1)=pack c j+1
  rw [pack_arrow_shift d j 1]
  unfold pack
  rw [hd,zero_add]
  push_cast
  have he : (c.val:ZMod (p*m))+1=m := by
    have hh := congrArg (fun n : ℕ => (n:ZMod (p*m))) hc
    simpa using hh
  linear_combination -he

section Flat
variable {A : Type*} [AddCommGroup A] [Fintype A]

def flat (i : Fin p) (x : V (A:=A) i m) (t : ZMod (p*m)) (b : A) : ZMod p :=
  Multiplicative.toAdd (ellP i (x (pos t))) b (arr t)

omit [AddCommGroup A] in
theorem flat_pack (i : Fin p) (x : V (A:=A) i m) (c : Fin m) (j : Fin p) (b : A) :
    flat i x (pack c j) b=Multiplicative.toAdd (ellP i (x c)) b j := by
  unfold flat
  rw [pos_pack,arr_pack]

def flatHom (i : Fin p) : V (A:=A) i m→*Multiplicative (ZMod (p*m)→A→ZMod p) where
  toFun x := Multiplicative.ofAdd (flat i x)
  map_one' := by
    change flat i (1:V (A:=A) i m)=0
    funext t b
    change Multiplicative.toAdd (ellP i 1) b (arr t)=0
    rw [map_one]
    rfl
  map_mul' x y := by
    change flat i (x*y)=flat i x+flat i y
    funext t b
    change Multiplicative.toAdd (ellP i (x (pos t)*y (pos t))) b (arr t)=
      Multiplicative.toAdd (ellP i (x (pos t))) b (arr t)+Multiplicative.toAdd (ellP i (y (pos t))) b (arr t)
    rw [map_mul]
    rfl

omit [AddCommGroup A] in
theorem flatHom_surj (i : Fin p) : Function.Surjective (flatHom (A:=A) (m:=m) i) := by
  intro v
  let a := Multiplicative.toAdd v
  let x : V (A:=A) i m := fun c => Classical.choose (ellP_surj i
    (Multiplicative.ofAdd (fun b j=>a (pack c j) b)))
  refine ⟨x,?_⟩
  change flat i x=a
  funext t b
  unfold flat
  have hh := Classical.choose_spec (ellP_surj i (Multiplicative.ofAdd (fun b j=>a (pack (pos t) j) b)))
  change ellP i (x (pos t))=Multiplicative.ofAdd (fun b j=>a (pack (pos t) j) b) at hh
  rw [hh]
  change a (pack (pos t) (arr t)) b=a t b
  rw [pack_pos_arr]

omit [AddCommGroup A] in
theorem sigmaP_inv_arrow (i : Fin p) (x : P (A:=A) i) (b : A) (j : Fin p) :
    Multiplicative.toAdd (ellP i ((sigmaP i)⁻¹ x)) b j=
      Multiplicative.toAdd (ellP i x) b (finRotate p j) := by
  have hh := sigmaP_arrow i ((sigmaP i)⁻¹ x) b (finRotate p j)
  rw [show sigmaP i ((sigmaP i)⁻¹ x)=x by exact (sigmaP i).apply_symm_apply x,(finRotate p).symm_apply_apply] at hh
  exact hh.symm

omit [AddCommGroup A] in
theorem tau_flat (i : Fin p) (x : V (A:=A) i m) (t : ZMod (p*m)) (b : A) :
    flat i (tau i m x) t b=flat i x (t+1) b := by
  let c := pos t
  let j := arr t
  have he : pack c j=t := pack_pos_arr t
  rw [←he,flat_pack]
  have ht := wrap_apply m (sigmaP (A:=A) i)⁻¹ (x : Fin m→P (A:=A) i) c
  change Multiplicative.toAdd (ellP i ((wrap m (sigmaP (A:=A) i)⁻¹) x c)) b j= _
  rw [ht]
  by_cases hc : c.val+1 < m
  · rw [Nat.div_eq_of_lt hc,pow_zero,MulAut.one_apply,←pack_next_regular c j hc,flat_pack]
  · have hc' : c.val+1=m := by have hh := c.isLt; omega
    rw [hc',Nat.div_self (Fact.out : 0 < m),pow_one,sigmaP_inv_arrow,←pack_next_wrap c j hc',flat_pack]

omit [AddCommGroup A] in
theorem tau_pow_flat (i : Fin p) (x : V (A:=A) i m) (t : ZMod (p*m)) (b : A) (n : ℕ) :
    flat i (((tau i m)^n) x) t b=flat i x (t+n) b := by
  induction n generalizing t with
  | zero => simp
  | succ n ih =>
    rw [pow_succ',MulAut.mul_apply,tau_flat,ih]
    push_cast
    congr 1
    ring

theorem transV_flat (i : Fin p) (a : A) (x : V (A:=A) i m) (t : ZMod (p*m)) (b : A) :
    flat i (transV i m (Multiplicative.ofAdd a) x) t b=flat i x t (b+a) := by
  unfold flat
  exact congrFun (transP_arrow i a (x (pos t)) b) (arr t)

theorem rho_flat (i : Fin p) (h : Multiplicative A×Multiplicative (ZMod (p*m))) (x : V (A:=A) i m)
    (t : ZMod (p*m)) (b : A) :
    flat i (rho i m (Fact.out : 0 < m) h x) t b=
      flat i x (t+Multiplicative.toAdd h.2) (b+Multiplicative.toAdd h.1) := by
  change flat i ((((transV (A:=A) i m h.1)*((tau (A:=A) i m)^(Multiplicative.toAdd h.2).val)) : MulAut (V (A:=A) i m)) x) t b=_
  rw [MulAut.mul_apply]
  have hh := transV_flat i (Multiplicative.toAdd h.1) (((tau i m)^(Multiplicative.toAdd h.2).val) x) t b
  change flat i (transV i m h.1 (((tau i m)^(Multiplicative.toAdd h.2).val) x)) t b=_ at hh
  rw [hh,tau_pow_flat,ZMod.natCast_zmod_val]

def normArray (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (t : ZMod (p*m)) (b : A) : ZMod p :=
  ∑ n∈Finset.range (p*m),u (t+n•j) (b+n•a)

theorem norm_flat (i : Fin p) (x : Semi (rho (A:=A) i m (Fact.out : 0 < m)))
    (t : ZMod (p*m)) (b : A) :
    flat i (Semi.norm x (p*m)) t b=
      normArray (flat i x.left) (Multiplicative.toAdd x.right.1) (Multiplicative.toAdd x.right.2) t b := by
  have hh := Semi.norm_arrow_sum (flatHom i) x (p*m)
  have h := congrFun (congrFun hh t) b
  change flat i (Semi.norm x (p*m)) t b = _ at h
  simp only [Finset.sum_apply] at h
  rw [h]
  unfold normArray
  apply Finset.sum_congr rfl
  intro n hn
  change flat i (rho i m (Fact.out : 0 < m) (x.right^n) x.left) t b=_
  rw [rho_flat]
  rfl

omit [Fact (0 < m)] [Fintype A] in
theorem norm_invariant (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (ha : (p*m)•a=0) (t : ZMod (p*m)) (b : A) :
    normArray u a j (t+j) (b+a)=normArray u a j t b := by
  let f := fun n : ℕ => u (t+n•j) (b+n•a)
  have hf : f (p*m)=f 0 := by simp [f,ha]
  have hs : (∑ n∈Finset.range (p*m),f (n+1))=∑ n∈Finset.range (p*m),f n := by
    have he := (Finset.sum_range_succ' f (p*m)).symm.trans (Finset.sum_range_succ f (p*m))
    rw [hf] at he
    exact add_right_cancel he
  change normArray u a j (t+j) (b+a)=∑ n∈Finset.range (p*m),f n
  rw [←hs]
  unfold normArray
  apply Finset.sum_congr rfl
  intro n hn
  unfold f
  rw [succ_nsmul,succ_nsmul]
  congr 1 <;> abel

omit [Fact (0 < m)] [Fintype A] in
theorem norm_invariant_steps (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (ha : (p*m)•a=0) (t : ZMod (p*m)) (b : A) (n : ℕ) :
    normArray u a j (t+n•j) (b+n•a)=normArray u a j t b := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [succ_nsmul,succ_nsmul,←add_assoc,←add_assoc,norm_invariant u a j ha,ih]

theorem norm_full_translation (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (ha : (p*m)•a=0) (hg : addOrderOf (m•a)=p) (c : Fin m) :
    ∑ b : A, ∏ q : Fin p, normArray u a j (pack c q) b=0 := by
  apply Yankovskiy.orbit_sum_zero (m•a) hg
  intro b
  calc
    (∏ q : Fin p,normArray u a j (pack c q) (b+m•a)) =
      ∏ q : Fin p,normArray u a j (pack c (q+finShift j.val)) (b+m•a) := by
        exact (Equiv.prod_comp (Equiv.addRight (finShift j.val)) (fun q : Fin p => normArray u a j (pack c q) (b+m•a))).symm
    _ = ∏ q : Fin p,normArray u a j (pack c q) b := by
      apply Finset.prod_congr rfl
      intro q hq
      rw [pack_arrow_shift]
      have hc : ((m*j.val:ℕ):ZMod (p*m))=m•j := by rw [Nat.cast_mul,ZMod.natCast_zmod_val,nsmul_eq_mul]
      rw [hc]
      exact norm_invariant_steps u a j ha (pack c q) b m

omit [Fintype A] in
theorem norm_low_translation_unit (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (ha : (p*m)•a=0) (hm : m•a=0) (hj : IsUnit j) (t : ZMod (p*m)) (b : A) :
    normArray u a j (t+m) b=normArray u a j t b := by
  obtain ⟨v,rfl⟩ := hj
  let n := m*((↑v⁻¹ : ZMod (p*m)).val)
  have hna : n•a=0 := by unfold n; rw [mul_nsmul,hm,nsmul_zero]
  have hnj : n•(v : ZMod (p*m))=m := by
    unfold n
    rw [nsmul_eq_mul,Nat.cast_mul,ZMod.natCast_zmod_val,mul_assoc,Units.inv_mul]
    simp
  have h := norm_invariant_steps u a (v : ZMod (p*m)) ha t b n
  rw [hna,hnj,add_zero] at h
  exact h

omit [Fintype A] in
theorem norm_low_translation_constant (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (ha : (p*m)•a=0) (hm : m•a=0) (hj : IsUnit j) (c : Fin m) (q : Fin p) (b : A) :
    normArray u a j (pack c q) b=normArray u a j (pack c 0) b := by
  have hc : pack c q=pack c 0+q.val•(m : ZMod (p*m)) := by
    unfold pack
    push_cast
    rw [nsmul_eq_mul]
    simp
    ring
  rw [hc]
  generalize q.val=n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [succ_nsmul,←add_assoc,norm_low_translation_unit u a j ha hm hj,ih]

omit [Fintype A] in
theorem norm_low_translation_product (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (ha : (p*m)•a=0) (hm : m•a=0) (hj : IsUnit j) (c : Fin m) (b : A) :
    ∏ q : Fin p,normArray u a j (pack c q) b=normArray u a j (pack c 0) b := by
  simp_rw [norm_low_translation_constant u a j ha hm hj c]
  rw [Finset.prod_const,Finset.card_univ,Fintype.card_fin]
  exact ZMod.pow_card _

def finZModEquiv : Fin (p*m) ≃ ZMod (p*m) where
  toFun n := n.val
  invFun t := ⟨t.val,ZMod.val_lt t⟩
  left_inv n := by apply Fin.ext; change (n.val : ZMod (p*m)).val=n.val; rw [ZMod.val_natCast,Nat.mod_eq_of_lt n.isLt]
  right_inv t := ZMod.natCast_zmod_val t

def affinePerm (t : ZMod (p*m)) (j : (ZMod (p*m))ˣ) : ZMod (p*m) ≃ ZMod (p*m) where
  toFun z := t+z*j
  invFun z := (z-t)*↑j⁻¹
  left_inv z := by
    change (t+z*↑j-t)*↑j⁻¹=z
    rw [add_comm t _,add_sub_cancel_right,mul_assoc,Units.mul_inv]
    simp
  right_inv z := by
    change t+(z-t)*↑j⁻¹*↑j=z
    rw [mul_assoc,Units.inv_mul,mul_one]
    abel

theorem norm_sum_unit (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (hj : IsUnit j) (t : ZMod (p*m)) :
    ∑ b : A,normArray u a j t b=∑ z : ZMod (p*m),∑ b : A,u z b := by
  obtain ⟨v,rfl⟩ := hj
  unfold normArray
  rw [Finset.sum_comm]
  calc
    (∑ n∈Finset.range (p*m),∑ b : A,u (t+n•(v : ZMod (p*m))) (b+n•a)) =
      ∑ n∈Finset.range (p*m),∑ b : A,u (t+n•(v : ZMod (p*m))) b := by
        apply Finset.sum_congr rfl
        intro n hn
        exact Equiv.sum_comp (Equiv.addRight (n•a)) (u (t+n•(v : ZMod (p*m))))
    _ = ∑ n : Fin (p*m),∑ b : A,u (t+n.val•(v : ZMod (p*m))) b := by
      rw [Finset.sum_fin_eq_sum_range]
      apply Finset.sum_congr rfl
      intro n hn
      rw [dif_pos (Finset.mem_range.mp hn)]
    _ = ∑ z : ZMod (p*m),∑ b : A,u z b := by
      have h := Equiv.sum_comp (finZModEquiv.trans (affinePerm t v)) (fun z => ∑ b : A,u z b)
      convert h using 1
      apply Finset.sum_congr rfl
      intro n hn
      dsimp [finZModEquiv,affinePerm]
      rw [nsmul_eq_mul]

theorem norm_low_translation_total (u : ZMod (p*m)→A→ZMod p) (a : A) (j : ZMod (p*m))
    (ha : (p*m)•a=0) (hm : m•a=0) (hj : IsUnit j) (c : Fin m) :
    ∑ b : A,∏ q : Fin p,normArray u a j (pack c q) b=∑ z : ZMod (p*m),∑ b : A,u z b := by
  simp_rw [norm_low_translation_product u a j ha hm hj c]
  exact norm_sum_unit u a j hj (pack c 0)

theorem norm_exponent_criterion (i : Fin p)
    (x : Semi (rho (A:=A) i m (Fact.out : 0 < m)))
    (hA : ∀ a : A,(p*m)•a=0) :
    x^((p*m)*p)=1 ↔ ∀ c : Fin m,∑ b : A,∏ q : Fin p,
      normArray (flat i x.left) (Multiplicative.toAdd x.right.1)
        (Multiplicative.toAdd x.right.2) (pack c q) b=0 := by
  classical
  have hright : (x^(p*m)).right=1 := by
    rw [Semi.right_pow]
    apply Prod.ext
    · exact hA _
    · change (p*m)•(Multiplicative.toAdd x.right.2)=0
      simp
  rw [pow_mul,Semi.left_incl_pow _ hright,Semi.left_pow]
  constructor
  · intro h c
    have hh := congrArg (fun z => z.left c) h
    change (Semi.norm x (p*m) c)^p=1 at hh
    rw [P_power_law i (0 : A)] at hh
    have hd := orderOf_dvd_iff_pow_eq_one.mpr hh
    rw [zP_order] at hd
    let v : ZMod p := ∑ b : A,∏ q : Fin p,Multiplicative.toAdd (ellP i (Semi.norm x (p*m) c)) b q
    change p ∣ v.val at hd
    have hv : v.val=0 := Nat.eq_zero_of_dvd_of_lt hd (ZMod.val_lt v)
    have hv0 : v=0 := by rw [←ZMod.natCast_zmod_val v,hv,Nat.cast_zero]
    change (∑ b : A,∏ q : Fin p,Multiplicative.toAdd (ellP i (Semi.norm x (p*m) c)) b q)=0 at hv0
    simp_rw [←flat_pack i (Semi.norm x (p*m)),norm_flat] at hv0
    exact hv0
  · intro h
    have he : (Semi.norm x (p*m))^p=1 := by
      funext c
      change (Semi.norm x (p*m) c)^p=1
      rw [P_power_law i (0 : A)]
      simp_rw [←flat_pack i (Semi.norm x (p*m)),norm_flat,h c,ZMod.val_zero,pow_zero]
    rw [he,map_one]

theorem high_translation_power (i : Fin p)
    (x : Semi (rho (A:=A) i m (Fact.out : 0 < m)))
    (hA : ∀ a : A,(p*m)•a=0)
    (hg : addOrderOf (m•Multiplicative.toAdd x.right.1)=p) :
    x^((p*m)*p)=1 := by
  apply (norm_exponent_criterion i x hA).mpr
  intro c
  exact norm_full_translation _ _ _ (hA _) hg c

theorem low_translation_unit_power (i : Fin p)
    (x : Semi (rho (A:=A) i m (Fact.out : 0 < m)))
    (hA : ∀ a : A,(p*m)•a=0)
    (hm : m•Multiplicative.toAdd x.right.1=0)
    (hj : IsUnit (Multiplicative.toAdd x.right.2)) :
    x^((p*m)*p)=1 ↔ ∑ z : ZMod (p*m),∑ b : A,flat i x.left z b=0 := by
  rw [norm_exponent_criterion i x hA]
  simp_rw [norm_low_translation_total _ _ _ (hA _) hm hj]
  exact ⟨fun h=>h ⟨0,Fact.out⟩,fun h _=>h⟩

theorem low_translation_low_clock_power (i : Fin p)
    (x : Semi (rho (A:=A) i m (Fact.out : 0 < m)))
    (hm : m•Multiplicative.toAdd x.right.1=0)
    (hj : m•Multiplicative.toAdd x.right.2=0) :
    x^((p*m)*p)=1 := by
  have hright : (x^m).right=1 := by
    rw [Semi.right_pow]
    exact Prod.ext hm hj
  have hp : (p*m)*p=m*p^2 := by ring
  rw [hp,pow_mul,Semi.left_incl_pow _ hright,V_p_squared,map_one]

end Flat

section Actual

omit [Fact (Nat.Prime p)] [Fact (0 < m)] in
theorem index_annihilation (r : ℕ) (a : Index p m r) : (p*m)•a=0 := by
  funext i
  change (p*m)•a i=0
  simp

theorem scalar_multiple_zero (j : ZMod (p*m)) : m•j=0 ↔ p∣j.val := by
  have he : m•j=(m*j.val:ℕ) := by rw [nsmul_eq_mul,Nat.cast_mul,ZMod.natCast_zmod_val]
  rw [he,ZMod.natCast_eq_zero_iff]
  let v := j.val
  change p*m∣m*v ↔ p∣v
  calc
    _ ↔ m*p∣m*v := by rw [Nat.mul_comm p m]
    _ ↔ _ := Nat.mul_dvd_mul_iff_left (Fact.out : 0<m)

theorem scalar_unit (s : ℕ) (hm : m=p^s) (j : ZMod (p*m)) :
    IsUnit j ↔ ¬p∣j.val := by
  rw [←ZMod.natCast_zmod_val j,ZMod.isUnit_iff_coprime,ZMod.natCast_zmod_val]
  let v := j.val
  change Nat.Coprime v (p*m) ↔ ¬p∣v
  have h : p*m=p^(s+1) := by rw [hm,pow_succ,mul_comm]
  rw [h,Nat.coprime_pow_right_iff (by omega : 0<s+1)]
  rw [Nat.coprime_comm]
  exact (Fact.out : p.Prime).coprime_iff_not_dvd

theorem actual_power_failure (i : Fin p) (s r : ℕ) (hm : m=p^s)
    (x : Semi (rho (A:=Index p m r) i m (Fact.out : 0<m))) :
    x^((p*m)*p)≠1 ↔
      (∀ u : Fin r,p∣(Multiplicative.toAdd x.right.1 u).val) ∧
      ¬p∣(Multiplicative.toAdd x.right.2).val ∧
      (∑ z : ZMod (p*m),∑ b : Index p m r,flat i x.left z b)≠0 := by
  have ha := index_annihilation (p:=p) (m:=m) r
  have hlow := multiple_zero_iff p m r (Fact.out : p.Prime).pos (Fact.out : 0<m) (Multiplicative.toAdd x.right.1)
  rw [←hlow,←scalar_unit s hm]
  by_cases h : m•Multiplicative.toAdd x.right.1=0
  · by_cases hj : IsUnit (Multiplicative.toAdd x.right.2)
    · change ¬(x^((p*m)*p)=1) ↔ _
      rw [low_translation_unit_power i x ha h hj]
      simp only [h,hj,true_and]
    · have hzero := (scalar_multiple_zero (Multiplicative.toAdd x.right.2)).mpr (by
        by_contra hh
        exact hj ((scalar_unit s hm _).mpr hh))
      simp only [h,hj,low_translation_low_clock_power i x h hzero,ne_self_iff_false,false_and,and_false]
  · have hd : addOrderOf (Multiplicative.toAdd x.right.1) ∣ p^(s+1) := by
      rw [←show p*m=p^(s+1) by rw [hm,pow_succ,mul_comm]]
      exact addOrderOf_dvd_iff_nsmul_eq_zero.mpr (ha _)
    have hfull : addOrderOf (Multiplicative.toAdd x.right.1)=p^(s+1) := by
      obtain ⟨k,hk,he⟩ := (Nat.dvd_prime_pow (Fact.out : p.Prime)).mp hd
      by_contra hn
      have hks : k≤s := by
        by_contra! hks
        have hke : k=s+1 := by omega
        exact hn (he.trans (by rw [hke]))
      exact h (hm.symm ▸ (prime_power_smaller_order s _ hd).mp (he ▸ Nat.pow_le_pow_right (Fact.out : p.Prime).pos hks))
    have hg : addOrderOf (m•Multiplicative.toAdd x.right.1)=p := by
      exact (congrArg (fun k : ℕ => addOrderOf (k•Multiplicative.toAdd x.right.1)) hm).trans (full_order_multiple s _ hfull)
    simp only [h,high_translation_power i x ha hg,ne_self_iff_false,false_and]

def totalHom (i : Fin p) (r : ℕ) : V (A:=Index p m r) i m→*Multiplicative (ZMod p) where
  toFun x := Multiplicative.ofAdd (∑ z : ZMod (p*m),∑ b : Index p m r,flat i x z b)
  map_one' := by
    change (∑ z : ZMod (p*m),∑ b : Index p m r,flat i 1 z b)=0
    have h := (flatHom (A:=Index p m r) (m:=m) i).map_one
    change flat i 1=0 at h
    simp [h]
  map_mul' x y := by
    change (∑ z : ZMod (p*m),∑ b : Index p m r,flat i (x*y) z b)=
      (∑ z : ZMod (p*m),∑ b : Index p m r,flat i x z b)+(∑ z : ZMod (p*m),∑ b : Index p m r,flat i y z b)
    have h := (flatHom (A:=Index p m r) (m:=m) i).map_mul x y
    change flat i (x*y)=flat i x+flat i y at h
    simp [h,Finset.sum_add_distrib]

theorem totalHom_surjective (i : Fin p) (r : ℕ) : Function.Surjective (totalHom (m:=m) i r) := by
  classical
  intro a
  let f : ZMod (p*m)→Index p m r→ZMod p := fun z b => if z=0 ∧ b=0 then Multiplicative.toAdd a else 0
  obtain ⟨x,hx⟩ := flatHom_surj (A:=Index p m r) (m:=m) i (Multiplicative.ofAdd f)
  change flat i x=f at hx
  use x
  change (∑ z : ZMod (p*m),∑ b : Index p m r,flat i x z b)=Multiplicative.toAdd a
  rw [hx]
  simp [f,ite_and]

def actualBadEquiv (i : Fin p) (s r : ℕ) (hm : m=p^s) :
    {x : Semi (rho (A:=Index p m r) i m (Fact.out : 0<m)) // x^((p*m)*p)≠1} ≃
      {a : Fin r→Fin (p*m) // ∀ u,p∣(a u).val} ×
      {j : Fin (p*m) // ¬p∣j.val} ×
      {v : V (A:=Index p m r) i m // totalHom i r v≠1} where
  toFun x := by
    have h := (actual_power_failure i s r hm x.val).mp x.property
    exact (⟨fun u=>finZModEquiv.symm (Multiplicative.toAdd x.val.right.1 u),h.1⟩,
      ⟨finZModEquiv.symm (Multiplicative.toAdd x.val.right.2),h.2.1⟩,⟨x.val.left,h.2.2⟩)
  invFun y := by
    let x : Semi (rho (A:=Index p m r) i m (Fact.out : 0<m)) :=
      ⟨y.2.2.val,(Multiplicative.ofAdd (fun u=>finZModEquiv (y.1.val u)),Multiplicative.ofAdd (finZModEquiv y.2.1.val))⟩
    refine ⟨x,(actual_power_failure i s r hm x).mpr ⟨?_,?_,y.2.2.property⟩⟩
    · intro u
      change p∣(finZModEquiv (y.1.val u)).val
      have he := congrArg Fin.val (finZModEquiv.symm_apply_apply (y.1.val u))
      change (finZModEquiv (y.1.val u)).val=(y.1.val u).val at he
      rw [he]
      exact y.1.property u
    · change ¬p∣(finZModEquiv y.2.1.val).val
      have he := congrArg Fin.val (finZModEquiv.symm_apply_apply y.2.1.val)
      change (finZModEquiv y.2.1.val).val=y.2.1.val.val at he
      rw [he]
      exact y.2.1.property
  left_inv x := by
    apply Subtype.ext
    apply Semi.ext'
    · rfl
    · apply Prod.ext
      · change (fun u=>finZModEquiv (finZModEquiv.symm (Multiplicative.toAdd x.val.right.1 u)))=Multiplicative.toAdd x.val.right.1
        funext u
        exact finZModEquiv.apply_symm_apply _
      · exact finZModEquiv.apply_symm_apply _
  right_inv y := by
    apply Prod.ext
    · apply Subtype.ext
      funext u
      exact finZModEquiv.symm_apply_apply _
    · apply Prod.ext
      · apply Subtype.ext
        exact finZModEquiv.symm_apply_apply _
      · apply Subtype.ext
        rfl

def actualTotalEquiv (i : Fin p) (r : ℕ) :
    Semi (rho (A:=Index p m r) i m (Fact.out : 0<m)) ≃
      (Fin r→Fin (p*m)) × Fin (p*m) × V (A:=Index p m r) i m where
  toFun x := (fun u=>finZModEquiv.symm (Multiplicative.toAdd x.right.1 u),
    finZModEquiv.symm (Multiplicative.toAdd x.right.2),x.left)
  invFun y := ⟨y.2.2,(Multiplicative.ofAdd (fun u=>finZModEquiv (y.1 u)),Multiplicative.ofAdd (finZModEquiv y.2.1))⟩
  left_inv x := by
    apply Semi.ext'
    · rfl
    · apply Prod.ext
      · change (fun u=>finZModEquiv (finZModEquiv.symm (Multiplicative.toAdd x.right.1 u)))=Multiplicative.toAdd x.right.1
        funext u
        exact finZModEquiv.apply_symm_apply _
      · exact finZModEquiv.apply_symm_apply _
  right_inv y := by
    apply Prod.ext
    · funext u
      exact finZModEquiv.symm_apply_apply _
    · apply Prod.ext
      · exact finZModEquiv.symm_apply_apply _
      · rfl

theorem actual_failure_probability (i : Fin p) (s r : ℕ) (hm : m=p^s) :
    (Nat.card {x : Semi (rho (A:=Index p m r) i m (Fact.out : 0<m)) // x^((p*m)*p)≠1}:ℚ) /
      (Nat.card (Semi (rho (A:=Index p m r) i m (Fact.out : 0<m))):ℚ)=
      (1/(p:ℚ))^r*(((p:ℚ)-1)/(p:ℚ))^2 := by
  classical
  letI : Finite (V (A:=Index p m r) i m) := V_finite i m
  letI : Fintype (V (A:=Index p m r) i m) := Fintype.ofFinite _
  rw [Nat.card_congr (actualBadEquiv i s r hm),Nat.card_congr (actualTotalEquiv i r)]
  simp only [Nat.card_prod]
  have h := failure_probability m r (Fact.out : 0<m) (totalHom (m:=m) i r) (totalHom_surjective (m:=m) i r)
  dsimp at h
  rw [Nat.card_eq_fintype_card (α:={a : Fin r→Fin (p*m) // ∀ u,p∣(a u).val}),
    Nat.card_eq_fintype_card (α:={j : Fin (p*m) // ¬p∣j.val}),
    Nat.card_eq_fintype_card (α:=Fin r→Fin (p*m)),Nat.card_eq_fintype_card (α:=Fin (p*m))]
  simpa [Nat.mul_assoc] using h

theorem actualG_failure_probability (i : Fin p) (s r : ℕ) :
    (Nat.card {x : ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos) // x^(p^(s+2))≠1}:ℚ) /
      (Nat.card (ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)):ℚ)=
      (1/(p:ℚ))^r*(((p:ℚ)-1)/(p:ℚ))^2 := by
  letI : Fact (0<p^s) := ⟨Nat.pow_pos (Fact.out : p.Prime).pos⟩
  have h := actual_failure_probability (m:=p^s) i s r rfl
  have he : (p*p^s)*p=p^(s+2) := by rw [←pow_succ',←pow_succ]
  rw [he] at h
  exact h

theorem actualG_construction (i : Fin p) (s r : ℕ) :
    Finite (ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)) ∧
    IsPGroup p (ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)) ∧
    derivedSeries (ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)) 3=⊥ ∧
    (Nat.card {x : ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos) // x^(p^(s+2))≠1}:ℚ) /
      (Nat.card (ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)):ℚ)=
      (1/(p:ℚ))^r*(((p:ℚ)-1)/(p:ℚ))^2 :=
  ⟨actualG_finite i _ _ _,actualG_p_group i s r,actualG_derived_three i _ _ _,actualG_failure_probability i s r⟩

end Actual

end
end YankovskiyNorm

#print axioms YankovskiyNorm.pack_lt
#print axioms YankovskiyNorm.pack_val
#print axioms YankovskiyNorm.pos_pack
#print axioms YankovskiyNorm.arr_pack
#print axioms YankovskiyNorm.pack_pos_arr
#print axioms YankovskiyNorm.pack_arrow_shift
#print axioms YankovskiyNorm.pack_next_regular
#print axioms YankovskiyNorm.pack_next_wrap
#print axioms YankovskiyNorm.flat_pack
#print axioms YankovskiyNorm.flatHom_surj
#print axioms YankovskiyNorm.sigmaP_inv_arrow
#print axioms YankovskiyNorm.tau_flat
#print axioms YankovskiyNorm.tau_pow_flat
#print axioms YankovskiyNorm.transV_flat
#print axioms YankovskiyNorm.rho_flat
#print axioms YankovskiyNorm.norm_flat
#print axioms YankovskiyNorm.norm_invariant
#print axioms YankovskiyNorm.norm_invariant_steps
#print axioms YankovskiyNorm.norm_full_translation
#print axioms YankovskiyNorm.norm_low_translation_unit
#print axioms YankovskiyNorm.norm_low_translation_constant
#print axioms YankovskiyNorm.norm_low_translation_product
#print axioms YankovskiyNorm.norm_sum_unit
#print axioms YankovskiyNorm.norm_low_translation_total
#print axioms YankovskiyNorm.norm_exponent_criterion
#print axioms YankovskiyNorm.high_translation_power
#print axioms YankovskiyNorm.low_translation_unit_power
#print axioms YankovskiyNorm.low_translation_low_clock_power
#print axioms YankovskiyNorm.index_annihilation
#print axioms YankovskiyNorm.scalar_multiple_zero
#print axioms YankovskiyNorm.scalar_unit
#print axioms YankovskiyNorm.actual_power_failure
#print axioms YankovskiyNorm.totalHom_surjective
#print axioms YankovskiyNorm.actual_failure_probability
#print axioms YankovskiyNorm.actualG_failure_probability
#print axioms YankovskiyNorm.actualG_construction
