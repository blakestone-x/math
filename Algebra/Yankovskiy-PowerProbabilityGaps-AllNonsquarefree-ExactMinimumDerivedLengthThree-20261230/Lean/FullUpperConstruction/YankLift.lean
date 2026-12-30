import YankCentral

namespace YankovskiyLift

open Yankovskiy YankovskiyGroup YankovskiyGroup.Raw YankovskiyCentral
open scoped BigOperators commutatorElement

noncomputable section

section Wrap
variable {G : Type*} [Group G]

def coordinatePerm {m : ℕ} (e : Equiv.Perm (Fin m)) : MulAut (Fin m→G) where
  toFun x c := x (e c)
  invFun x c := x (e.symm c)
  left_inv x := by funext c; simp
  right_inv x := by funext c; simp
  map_mul' _ _ := rfl

def pointwiseAuto {m : ℕ} (u : Fin m→MulAut G) : MulAut (Fin m→G) where
  toFun x c := u c (x c)
  invFun x c := (u c).symm (x c)
  left_inv x := by funext c; exact (u c).symm_apply_apply _
  right_inv x := by funext c; exact (u c).apply_symm_apply _
  map_mul' x y := by funext c; exact map_mul _ _ _

def wrap (m : ℕ) (s : MulAut G) : MulAut (Fin m→G) :=
  (pointwiseAuto (fun c : Fin m => s^((c.val+1)/m)))*(coordinatePerm (finRotate m))

theorem wrap_apply (m : ℕ) (s : MulAut G) (x : Fin m→G) (c : Fin m) :
    wrap m s x c=(s^((c.val+1)/m)) (x (finRotate m c)) := rfl

theorem rotate_val {m : ℕ} (c : Fin m) : (finRotate m c).val=(c.val+1)%m := by
  letI : NeZero m := ⟨c.pos.ne'⟩
  rw [finRotate_apply,Fin.val_add]
  change (c.val+1%m)%m=(c.val+1)%m
  rw [add_comm c.val (1%m),Nat.mod_add_mod,add_comm]

def posShift {m : ℕ} (c : Fin m) (n : ℕ) : Fin m := ⟨(c.val+n)%m,Nat.mod_lt _ c.pos⟩

theorem wrap_pow_apply {m : ℕ} (s : MulAut G) (x : Fin m→G) (c : Fin m) (n : ℕ) :
    (wrap m s^n) x c=(s^((c.val+n)/m)) (x (posShift c n)) := by
  induction n generalizing c with
  | zero =>
    rw [pow_zero,MulAut.one_apply]
    have he : (c.val+0)/m=0 := by simp [Nat.div_eq_of_lt c.isLt]
    rw [he,pow_zero,MulAut.one_apply]
    have hc : posShift c 0=c := Fin.ext (by simp [posShift,Nat.mod_eq_of_lt c.isLt])
    rw [hc]
  | succ n ih =>
    rw [pow_succ',MulAut.mul_apply,wrap_apply,ih]
    let d := finRotate m c
    have hmod : d.val=(c.val+1)%m := rotate_val c
    have hdiv : (c.val+1)/m+(d.val+n)/m=(c.val+(n+1))/m := by
      have he : d.val+n+m*((c.val+1)/m)=c.val+(n+1) := by
        rw [hmod]
        have hh := Nat.mod_add_div (c.val+1) m
        omega
      rw [←he,Nat.add_mul_div_left _ _ c.pos,add_comm]
    have hpos : posShift d n=posShift c (n+1) := by
      apply Fin.ext
      change (d.val+n)%m=(c.val+(n+1))%m
      rw [hmod,Nat.mod_add_mod]
      congr 1
      omega
    change (s^((c.val+1)/m)) ((s^((d.val+n)/m)) (x (posShift d n)))=_
    rw [←MulAut.mul_apply,←pow_add,hdiv,hpos]

theorem wrap_m_apply {m : ℕ} (s : MulAut G) (x : Fin m→G) (c : Fin m) :
    (wrap m s^m) x c=s (x c) := by
  rw [wrap_pow_apply]
  have he : (c.val+m)/m=1 := by
    rw [show c.val+m=c.val+m*1 by ring,Nat.add_mul_div_left _ _ c.pos,Nat.div_eq_of_lt c.isLt,zero_add]
  rw [he,pow_one]
  have hc : posShift c m=c := Fin.ext (by simp [posShift,Nat.mod_eq_of_lt c.isLt])
  rw [hc]

theorem wrap_period {m p : ℕ} (s : MulAut G) (hp : s^p=1) :
    wrap m s^(p*m)=1 := by
  ext x c
  rw [wrap_pow_apply]
  have he : (c.val+p*m)/m=p := by
    rw [Nat.add_mul_div_right _ _ c.pos,Nat.div_eq_of_lt c.isLt,zero_add]
  rw [he,hp,MulAut.one_apply]
  have hc : posShift c (p*m)=c := Fin.ext (by simp [posShift,Nat.mod_eq_of_lt c.isLt])
  rw [hc]
  rfl

theorem wrap_commute_pointwise {m : ℕ} (s t : MulAut G) (h : Commute s t) :
    Commute (wrap m s) (pointwiseAuto (fun _ : Fin m => t)) := by
  show wrap m s * pointwiseAuto (fun _ : Fin m=>t)=pointwiseAuto (fun _ : Fin m=>t)*wrap m s
  ext x c
  rw [MulAut.mul_apply,MulAut.mul_apply,wrap_apply]
  change (s^((c.val+1)/m)) (t (x (finRotate m c)))=t ((wrap m s) x c)
  rw [wrap_apply,←MulAut.mul_apply,←MulAut.mul_apply,(h.pow_left _).eq]

theorem wrap_order_dvd {m p n : ℕ} (hm : 0 < m) (s : MulAut G) (hp : orderOf s=p)
    (hx : ∃ x : G,x≠1) (h : wrap m s^n=1) : p*m∣n := by
  let c : Fin m := ⟨0,hm⟩
  have hmod : n%m=0 := by
    by_contra! hn
    let d := posShift c n
    have hdc : d≠c := by
      intro he
      have hh := congrArg Fin.val he
      change (0+n)%m=0 at hh
      exact hn (by simpa using hh)
    obtain ⟨g,hg⟩ := hx
    let v : Fin m→G := fun a => if a=d then g else 1
    have he := wrap_pow_apply s v c n
    rw [h,MulAut.one_apply] at he
    have hvc : v c=1 := by simp [v,Ne.symm hdc]
    have hvd : v (posShift c n)=g := by simp [v,d]
    rw [hvc,hvd] at he
    exact hg ((s^((c.val+n)/m)).injective (he.symm.trans (map_one _).symm))
  have hdiv : s^(n/m)=1 := by
    ext g
    have he := wrap_pow_apply s (fun _=>g) c n
    rw [h,MulAut.one_apply] at he
    simpa [c] using he.symm
  have hd : p∣n/m := by rw [←hp]; exact orderOf_dvd_iff_pow_eq_one.mpr hdiv
  obtain ⟨q,hq⟩ := hd
  have he := Nat.mod_add_div n m
  rw [hmod,zero_add,hq] at he
  exact ⟨q,by nlinarith⟩

theorem wrap_order {m p : ℕ} (hm : 0 < m) (s : MulAut G) (hp : orderOf s=p)
    (hx : ∃ x : G,x≠1) : orderOf (wrap m s)=p*m := by
  apply Nat.dvd_antisymm
  · apply orderOf_dvd_iff_pow_eq_one.mpr
    apply wrap_period
    rw [←hp,pow_orderOf_eq_one]
  · exact wrap_order_dvd hm s hp hx (pow_orderOf_eq_one _)

end Wrap

section Semi

variable {V O : Type*} [Group V] [Group O]

structure Semi (ρ : O→*MulAut V) where
  left : V
  right : O

namespace Semi
variable {ρ : O→*MulAut V}

@[ext] theorem ext' {x y : Semi ρ} (h1 : x.left=y.left) (h2 : x.right=y.right) :
    x=y := by cases x; cases y; simp_all

instance : Group (Semi ρ) where
  one := ⟨1,1⟩
  mul x y := ⟨x.left*ρ x.right y.left,x.right*y.right⟩
  inv x := ⟨ρ x.right⁻¹ x.left⁻¹,x.right⁻¹⟩
  mul_assoc x y z := by
    apply ext'
    · change (x.left*ρ x.right y.left)*ρ (x.right*y.right) z.left =
        x.left*ρ x.right (y.left*ρ y.right z.left)
      rw [map_mul,MulAut.mul_apply,map_mul,mul_assoc]
    · exact mul_assoc _ _ _
  one_mul x := by
    apply ext'
    · change 1*ρ 1 x.left=x.left
      rw [map_one,MulAut.one_apply,one_mul]
    · exact one_mul _
  mul_one x := by
    apply ext'
    · change x.left*ρ x.right 1=x.left
      rw [map_one,mul_one]
    · exact mul_one _
  inv_mul_cancel x := by
    apply ext'
    · change ρ x.right⁻¹ x.left⁻¹*ρ x.right⁻¹ x.left=1
      rw [←map_mul,inv_mul_cancel,map_one]
    · exact inv_mul_cancel _

@[simp] theorem left_one : (1: Semi ρ).left=1 := rfl
@[simp] theorem right_one : (1: Semi ρ).right=1 := rfl
@[simp] theorem left_mul (x y : Semi ρ) : (x*y).left=x.left*ρ x.right y.left := rfl
@[simp] theorem right_mul (x y : Semi ρ) : (x*y).right=x.right*y.right := rfl

def incl : V→*Semi ρ where
  toFun x := ⟨x,1⟩
  map_one' := rfl
  map_mul' x y := by
    apply ext'
    · change x*y=x*ρ 1 y
      rw [map_one,MulAut.one_apply]
    · simp

def proj : Semi ρ→*O where
  toFun x := x.right
  map_one' := rfl
  map_mul' _ _ := rfl

theorem right_pow (x : Semi ρ) (n : ℕ) : (x^n).right=x.right^n := map_pow proj x n

def norm (x : Semi ρ) : ℕ→V
  | 0 => 1
  | n+1 => norm x n*ρ (x.right^n) x.left

theorem left_pow (x : Semi ρ) (n : ℕ) : (x^n).left=norm x n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ,left_mul,right_pow,ih,norm]

theorem norm_arrow_sum {W : Type*} [AddCommGroup W] (α : V→*Multiplicative W)
    (x : Semi ρ) (n : ℕ) :
    Multiplicative.toAdd (α (norm x n))=∑ j∈Finset.range n,Multiplicative.toAdd (α (ρ (x.right^j) x.left)) := by
  induction n with
  | zero => simp [norm]
  | succ n ih =>
    rw [norm,map_mul,Finset.sum_range_succ]
    change Multiplicative.toAdd (α (norm x n))+_ = _
    rw [ih]

theorem left_incl_pow (x : Semi ρ) (hx : x.right=1) (n : ℕ) : x^n=incl (x.left^n) := by
  have he : x=incl x.left := by apply ext'; rfl; exact hx
  rw [he]
  exact (map_pow incl _ _).symm

theorem exponent_bound (L b : ℕ) (hO : ∀ x : O,x^L=1) (hV : ∀ x : V,x^b=1) (x : Semi ρ) :
    x^(L*b)=1 := by
  rw [pow_mul,left_incl_pow (x^L) (by rw [right_pow,hO]),hV,map_one]

theorem finite_semi [Finite V] [Finite O] : Finite (Semi ρ) :=
  Finite.of_injective (fun x : Semi ρ => (x.left,x.right))
    (by intro x y h; exact ext' (congrArg Prod.fst h) (congrArg Prod.snd h))

theorem derived_three [IsMulCommutative O] (hV : derivedSeries V 2=⊥) :
    derivedSeries (Semi ρ) 3=⊥ := by
  have hker : derivedSeries (Semi ρ) 1 ≤ (⊤ : Subgroup V).map incl := by
    rw [derivedSeries_succ,derivedSeries_zero]
    apply Subgroup.commutator_le.mpr
    intro x hx y hy
    have he : proj (⁅x,y⁆)=1 := by
      rw [map_commutatorElement,commutatorElement_eq_one_iff_mul_comm]
      exact (isMulCommutative_iff.mp (inferInstance : IsMulCommutative O)) _ _
    refine ⟨(⁅x,y⁆).left,Subgroup.mem_top _,?_⟩
    apply ext'
    · rfl
    · exact he.symm
  have h2 : derivedSeries (Semi ρ) 2 ≤ (derivedSeries V 1).map incl := by
    change ⁅derivedSeries (Semi ρ) 1,derivedSeries (Semi ρ) 1⁆≤Subgroup.map incl (⁅(⊤:Subgroup V),(⊤:Subgroup V)⁆ : Subgroup V)
    rw [Subgroup.map_commutator]
    exact Subgroup.commutator_mono hker hker
  have h3 : derivedSeries (Semi ρ) 3 ≤ (derivedSeries V 2).map incl := by
    change ⁅derivedSeries (Semi ρ) 2,derivedSeries (Semi ρ) 2⁆≤Subgroup.map incl (⁅derivedSeries V 1,derivedSeries V 1⁆ : Subgroup V)
    rw [Subgroup.map_commutator]
    exact Subgroup.commutator_mono h2 h2
  rw [hV,Subgroup.map_bot] at h3
  exact eq_bot_iff.mpr h3

end Semi
end Semi

section Actions

variable {p : ℕ} [Fact p.Prime] {A : Type*} [AddCommGroup A] [Fintype A]

def transPerm (a : A) : Equiv.Perm A where
  toFun x := x-a
  invFun x := x+a
  left_inv x := by change x-a+a=x; exact sub_add_cancel _ _
  right_inv x := by change x+a-a=x; exact add_sub_cancel_right _ _

omit [Fintype A] in
theorem transPerm_mul (a b : A) : transPerm (a+b)=transPerm a*transPerm b := by
  ext x
  change x-(a+b)=x-b-a
  abel

def transP (i : Fin p) : Multiplicative A→*MulAut (P (A:=A) i) where
  toFun a := actPAuto i (transPerm (Multiplicative.toAdd a)) 1
  map_one' := by
    change actP i (transPerm (0:A),1)=1
    have he : transPerm (0:A)=1 := by ext x; change x-0=x; simp
    rw [he]
    exact map_one (actP i)
  map_mul' a b := by
    change actP i (transPerm (Multiplicative.toAdd a+Multiplicative.toAdd b),1)=
      actP i (transPerm (Multiplicative.toAdd a),1)*actP i (transPerm (Multiplicative.toAdd b),1)
    rw [←map_mul,transPerm_mul]
    rfl

theorem transP_arrow (i : Fin p) (a : A) (x : P (A:=A) i) (b : A) :
    Multiplicative.toAdd (ellP i (transP i (Multiplicative.ofAdd a) x)) b=
      Multiplicative.toAdd (ellP i x) (b+a) :=
  permP_arrow i (transPerm a) x b

theorem transP_sigma_commute (i : Fin p) (a : Multiplicative A) :
    Commute (sigmaP (A:=A) i) (transP i a) := sigmaP_commutes i _

def V (i : Fin p) (m : ℕ) := Fin m→P (A:=A) i

instance V_group (i : Fin p) (m : ℕ) : Group (V (A:=A) i m) := inferInstanceAs (Group (Fin m→P (A:=A) i))

def transV (i : Fin p) (m : ℕ) : Multiplicative A→*MulAut (V (A:=A) i m) where
  toFun a := pointwiseAuto (fun _=>transP i a)
  map_one' := by ext x c; exact congrArg (fun e : MulAut (P (A:=A) i)=>e (x c)) (map_one (transP i))
  map_mul' a b := by ext x c; exact congrArg (fun e : MulAut (P (A:=A) i)=>e (x c)) (map_mul (transP i) a b)

def tau (i : Fin p) (m : ℕ) : MulAut (V (A:=A) i m) := wrap m (sigmaP (A:=A) i)⁻¹

omit [AddCommGroup A] in
theorem tau_m (i : Fin p) (m : ℕ) (v : V (A:=A) i m) (c : Fin m) :
    (tau i m^m) v c=(sigmaP i)⁻¹ (v c) := wrap_m_apply _ _ _

omit [AddCommGroup A] in
theorem tau_L (i : Fin p) (m : ℕ) : (tau (A:=A) i m)^(p*m)=1 := by
  apply wrap_period
  rw [inv_pow,sigmaP_pow_p,inv_one]

omit [AddCommGroup A] in
theorem tau_order [Nonempty A] [DecidableEq A] (i : Fin p) (m : ℕ) (hm : 0 < m) :
    orderOf (tau (A:=A) i m)=p*m := by
  let a : A := Classical.choice inferInstance
  apply wrap_order hm
  · rw [orderOf_inv,sigmaP_order]
  · exact ⟨zP i a,zP_ne_one i a⟩

theorem tau_commutes_transV (i : Fin p) (m : ℕ) (a : Multiplicative A) :
    Commute (tau i m) (transV i m a) :=
  wrap_commute_pointwise _ _ (transP_sigma_commute i a).inv_left

def cyclicHom {G : Type*} [Group G] (L : ℕ) (hL : 0 < L) (g : G) (hg : g^L=1) :
    Multiplicative (ZMod L)→*G where
  toFun a := g^(Multiplicative.toAdd a).val
  map_one' := by simp
  map_mul' a b := by
    letI : NeZero L := ⟨hL.ne'⟩
    change g^(Multiplicative.toAdd a+Multiplicative.toAdd b).val=
      g^(Multiplicative.toAdd a).val*g^(Multiplicative.toAdd b).val
    rw [ZMod.val_add,←pow_add]
    exact pow_eq_pow_of_modEq (Nat.mod_modEq _ _) hg

def tauAct (i : Fin p) (m : ℕ) (hm : 0 < m) : Multiplicative (ZMod (p*m))→*MulAut (V (A:=A) i m) :=
  cyclicHom (p*m) (Nat.mul_pos (Fact.out : p.Prime).pos hm) (tau i m) (tau_L i m)

theorem tauAct_commute (i : Fin p) (m : ℕ) (hm : 0 < m) (a : Multiplicative A)
    (j : Multiplicative (ZMod (p*m))) : Commute (tauAct i m hm j) (transV i m a) :=
  (tau_commutes_transV i m a).pow_left _

def rho (i : Fin p) (m : ℕ) (hm : 0 < m) :
    (Multiplicative A×Multiplicative (ZMod (p*m)))→*MulAut (V (A:=A) i m) where
  toFun h := transV i m h.1 * tauAct i m hm h.2
  map_one' := by simp
  map_mul' a b := by
    change transV i m (a.1*b.1)*tauAct i m hm (a.2*b.2)=_
    rw [map_mul,map_mul]
    have hc := (tauAct_commute i m hm b.1 a.2).eq
    calc
      _ = transV i m a.1*(transV i m b.1*tauAct i m hm a.2)*tauAct i m hm b.2 := by group
      _ = transV i m a.1*(tauAct i m hm a.2*transV i m b.1)*tauAct i m hm b.2 := by rw [hc]
      _ = _ := by group

omit [AddCommGroup A] in
theorem V_derived_two (i : Fin p) (m : ℕ) : derivedSeries (V (A:=A) i m) 2=⊥ := by
  apply eq_bot_iff.mpr
  intro x hx
  rw [Subgroup.mem_bot]
  funext c
  let f : V (A:=A) i m→*P (A:=A) i :=
    {toFun y:=y c,map_one':=rfl,map_mul':=fun _ _=>rfl}
  have he : Function.Surjective f := fun y=>⟨fun _=>y,rfl⟩
  have hh : f x∈(derivedSeries (V (A:=A) i m) 2).map f := ⟨x,hx,rfl⟩
  rw [map_derivedSeries_eq he,P_derived_two,Subgroup.mem_bot] at hh
  exact hh

omit [AddCommGroup A] in
theorem V_p_squared (i : Fin p) (m : ℕ) (x : V (A:=A) i m) : x^(p^2)=1 := by
  funext c
  exact P_p_squared i (x c)

omit [AddCommGroup A] in
theorem V_finite (i : Fin p) (m : ℕ) : Finite (V (A:=A) i m) := by
  letI : Finite (P (A:=A) i) := P_finite i
  exact inferInstanceAs (Finite (Fin m→P (A:=A) i))

theorem actual_semi_derived_three (i : Fin p) (m : ℕ) (hm : 0 < m) :
    derivedSeries (Semi (rho (A:=A) i m hm)) 3=⊥ := Semi.derived_three (V_derived_two i m)

end Actions

section Actual
variable {p : ℕ} [Fact p.Prime]

abbrev Index (p m r : ℕ) := Fin r→ZMod (p*m)

def ActualG (i : Fin p) (m r : ℕ) (hm : 0 < m) :=
  letI : NeZero (p*m) := ⟨Nat.ne_of_gt (Nat.mul_pos (Fact.out : p.Prime).pos hm)⟩
  Semi (rho (A:=Index p m r) i m hm)

instance ActualG_group (i : Fin p) (m r : ℕ) (hm : 0 < m) : Group (ActualG i m r hm) := by
  letI : NeZero (p*m) := ⟨Nat.ne_of_gt (Nat.mul_pos (Fact.out : p.Prime).pos hm)⟩
  exact inferInstanceAs (Group (Semi (rho (A:=Index p m r) i m hm)))

theorem actualG_finite (i : Fin p) (m r : ℕ) (hm : 0 < m) : Finite (ActualG i m r hm) := by
  letI : NeZero (p*m) := ⟨Nat.ne_of_gt (Nat.mul_pos (Fact.out : p.Prime).pos hm)⟩
  letI : Finite (V (A:=Index p m r) i m) := V_finite i m
  exact Semi.finite_semi

theorem actualG_derived_three (i : Fin p) (m r : ℕ) (hm : 0 < m) :
    derivedSeries (ActualG i m r hm) 3=⊥ := by
  letI : NeZero (p*m) := ⟨Nat.ne_of_gt (Nat.mul_pos (Fact.out : p.Prime).pos hm)⟩
  exact actual_semi_derived_three i m hm

theorem actualG_exponent_bound (i : Fin p) (m r : ℕ) (hm : 0 < m) (x : ActualG i m r hm) :
    x^((p*m)*p^2)=1 := by
  letI : NeZero (p*m) := ⟨Nat.ne_of_gt (Nat.mul_pos (Fact.out : p.Prime).pos hm)⟩
  apply Semi.exponent_bound (p*m) (p^2) _ (V_p_squared i m)
  intro x
  apply Prod.ext
  · change (p*m) • (Multiplicative.toAdd x.1)=0
    funext a
    simp [nsmul_eq_mul]
  · change (p*m) • Multiplicative.toAdd x.2=0
    simp [nsmul_eq_mul]

theorem actualG_p_group (i : Fin p) (s r : ℕ) :
    IsPGroup p (ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)) := by
  intro x
  refine ⟨s+3,?_⟩
  have h := actualG_exponent_bound i (p^s) r _ x
  have he : p*p^s*p^2=p^(s+3) := by rw [←pow_succ',←pow_add]
  rwa [he] at h

end Actual

end
end YankovskiyLift

#print axioms YankovskiyLift.wrap_apply
#print axioms YankovskiyLift.rotate_val
#print axioms YankovskiyLift.wrap_pow_apply
#print axioms YankovskiyLift.wrap_m_apply
#print axioms YankovskiyLift.wrap_period
#print axioms YankovskiyLift.wrap_commute_pointwise
#print axioms YankovskiyLift.wrap_order_dvd
#print axioms YankovskiyLift.wrap_order
#print axioms YankovskiyLift.Semi.ext'
#print axioms YankovskiyLift.Semi.left_one
#print axioms YankovskiyLift.Semi.right_one
#print axioms YankovskiyLift.Semi.left_mul
#print axioms YankovskiyLift.Semi.right_mul
#print axioms YankovskiyLift.Semi.right_pow
#print axioms YankovskiyLift.Semi.left_pow
#print axioms YankovskiyLift.Semi.norm_arrow_sum
#print axioms YankovskiyLift.Semi.left_incl_pow
#print axioms YankovskiyLift.Semi.exponent_bound
#print axioms YankovskiyLift.Semi.finite_semi
#print axioms YankovskiyLift.Semi.derived_three
#print axioms YankovskiyLift.transPerm_mul
#print axioms YankovskiyLift.transP_arrow
#print axioms YankovskiyLift.transP_sigma_commute
#print axioms YankovskiyLift.tau_m
#print axioms YankovskiyLift.tau_L
#print axioms YankovskiyLift.tau_order
#print axioms YankovskiyLift.tau_commutes_transV
#print axioms YankovskiyLift.tauAct_commute
#print axioms YankovskiyLift.V_derived_two
#print axioms YankovskiyLift.V_p_squared
#print axioms YankovskiyLift.V_finite
#print axioms YankovskiyLift.actual_semi_derived_three
#print axioms YankovskiyLift.actualG_finite
#print axioms YankovskiyLift.actualG_derived_three
#print axioms YankovskiyLift.actualG_exponent_bound
#print axioms YankovskiyLift.actualG_p_group
