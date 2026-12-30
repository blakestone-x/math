import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.RingTheory.Ideal.Operations
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.MvPolynomial.Coeff
import Mathlib.Algebra.MvPolynomial.Rename

namespace Yankovskiy

open scoped BigOperators

theorem norm_char {p : ℕ} [Fact p.Prime] {R : Type*} [CommRing R] [CharP R p] (t : R) :
    (∑ i ∈ Finset.range p, t^i)=(t-1)^(p-1) := by
  let X : Polynomial (ZMod p) := Polynomial.X
  have hne : X-1≠0 := by simpa [X] using (Polynomial.X_sub_C_ne_zero (1:ZMod p))
  have hp : 0 < p := (Fact.out : p.Prime).pos
  have he : (∑ i ∈ Finset.range p, X^i)=(X-1)^(p-1) := by
    apply mul_right_cancel₀ hne
    rw [geom_sum_mul,←pow_succ,Nat.sub_add_cancel hp]
    simp [sub_pow_char]
  let f := Polynomial.eval₂RingHom (ZMod.castHom (dvd_refl p) R) t
  have hh := congrArg f he
  simp only [map_sum,map_pow,map_sub,map_one] at hh
  have hf : f X=t := by simp [f,X]
  simpa only [hf] using hh

section IdealCore

variable {R : Type*} [CommRing R]

theorem ideal_sq_le (I : Ideal R) : I^2 ≤ I := by
  simpa using (Ideal.pow_le_pow_right (I:=I) (show 1 ≤ 2 by decide))

theorem first_order_power (I : Ideal R) (x y : R) (hx : x∈I) (hy : y∈I^2) (n : ℕ) :
    (x+y)^n-x^n∈I^(n+1) := by
  have hxy : x+y∈I := I.add_mem hx (ideal_sq_le I hy)
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := Ideal.mul_mem_mul ih hx
    have h2 := Ideal.mul_mem_mul (Ideal.pow_mem_pow hxy n) hy
    rw [←pow_succ] at h1
    rw [←pow_add] at h2
    have he : (x+y)^(n+1)-x^(n+1) = ((x+y)^n-x^n)*x + (x+y)^n*y := by simp [pow_succ]; ring
    rw [he]
    exact (I^(n+2)).add_mem h1 h2

theorem one_add_power_linear (I : Ideal R) (x : R) (hx : x∈I) (n : ℕ) :
    (1+x)^n-1-(n:R)*x∈I^2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := (I^2).mul_mem_left (1+x) ih
    have h2 : (n:R)*x*x∈I^2 := by
      have h := Ideal.mul_mem_mul (I.mul_mem_left (n:R) hx) hx
      simpa [pow_two] using h
    have he : (1+x)^(n+1)-1-((n+1:ℕ):R)*x=(1+x)*((1+x)^n-1-(n:R)*x)+(n:R)*x*x := by
      push_cast; rw [pow_succ]; ring
    rw [he]
    exact (I^2).add_mem h1 h2

theorem product_linear {σ : Type*} (I : Ideal R) (u x : σ→R) (S : Finset σ)
    (hx : ∀ i∈S, x i∈I) (hu : ∀ i∈S, u i-1-x i∈I^2) :
    (∏ i∈S, u i)-1-(∑ i∈S, x i)∈I^2 := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert i S hi ih =>
    have hx' : ∀ j∈S, x j∈I := fun j hj => hx j (Finset.mem_insert_of_mem hj)
    have hu' : ∀ j∈S, u j-1-x j∈I^2 := fun j hj => hu j (Finset.mem_insert_of_mem hj)
    have hh := ih hx' hu'
    have hs : (∑ j∈S, x j)∈I := I.sum_mem hx'
    have hprod : (∏ j∈S, u j)-1∈I := by
      have h := I.add_mem (ideal_sq_le I hh) hs
      simpa [sub_add_cancel] using h
    have hiU := hu i (Finset.mem_insert_self _ _)
    have hiX := hx i (Finset.mem_insert_self _ _)
    have ha := (I^2).mul_mem_left (∏ j∈S, u j) hiU
    have hb := Ideal.mul_mem_mul hiX hprod
    rw [←pow_two] at hb
    rw [Finset.prod_insert hi,Finset.sum_insert hi]
    have he : u i*(∏ j∈S,u j)-1-(x i+∑ j∈S,x j)=
       (∏ j∈S,u j)*(u i-1-x i)+((∏ j∈S,u j)-1-(∑ j∈S,x j))+x i*((∏ j∈S,u j)-1) := by ring
    rw [he]
    exact (I^2).add_mem ((I^2).add_mem ha hh) hb

theorem trunc_pow_equal {p : ℕ} (hp : 1 ≤ p) (I : Ideal R) (hI : I^p=⊥)
    (u x : R) (hx : x∈I) (hu : u-1-x∈I^2) :
    (u-1)^(p-1)=x^(p-1) := by
  have h := first_order_power I x (u-1-x) hx hu (p-1)
  rw [show x+(u-1-x)=u-1 by ring,Nat.sub_add_cancel hp,hI] at h
  exact sub_eq_zero.mp (Ideal.mem_bot.mp h)

theorem trunc_multiply_constant {p : ℕ} (hp : 1 ≤ p) (I : Ideal R) (hI : I^p=⊥)
    (x m a : R) (hx : x∈I) (hm : m-a∈I) :
    x^(p-1)*m=x^(p-1)*a := by
  have h := Ideal.mul_mem_mul (Ideal.pow_mem_pow hx (p-1)) hm
  rw [←pow_succ,Nat.sub_add_cancel hp,hI] at h
  have hz := Ideal.mem_bot.mp h
  rw [mul_sub] at hz
  exact sub_eq_zero.mp hz

end IdealCore

structure Affine (R σ : Type*) where
  scale : R
  shift : σ→R

namespace Affine

variable {R σ : Type*} [CommRing R]

omit [CommRing R] in
@[ext] theorem ext' {x y : Affine R σ} (hs : x.scale=y.scale) (hm : ∀ i, x.shift i=y.shift i) : x=y := by
  cases x; cases y; simp_all [funext_iff]

instance : Monoid (Affine R σ) where
  one := ⟨1,fun _ => 0⟩
  mul x y := ⟨x.scale*y.scale,fun i => x.shift i+x.scale*y.shift i⟩
  mul_assoc x y z := by
    apply ext'
    · change x.scale*y.scale*z.scale=x.scale*(y.scale*z.scale)
      ring
    · intro i
      change x.shift i+x.scale*y.shift i+(x.scale*y.scale)*z.shift i=x.shift i+x.scale*(y.shift i+y.scale*z.shift i)
      ring
  one_mul x := by
    apply ext'
    · change 1*x.scale=x.scale; ring
    · intro i; change 0+1*x.shift i=x.shift i; ring
  mul_one x := by
    apply ext'
    · change x.scale*1=x.scale; ring
    · intro i; change x.shift i+x.scale*0=x.shift i; ring

@[simp] theorem one_scale : (1:Affine R σ).scale=1 := rfl
@[simp] theorem one_shift (i : σ) : (1:Affine R σ).shift i=0 := rfl
@[simp] theorem mul_scale (x y : Affine R σ) : (x*y).scale=x.scale*y.scale := rfl
@[simp] theorem mul_shift (x y : Affine R σ) (i : σ) :
    (x*y).shift i=x.shift i+x.scale*y.shift i := rfl

theorem pow_scale (x : Affine R σ) (n : ℕ) : (x^n).scale=x.scale^n := by
  induction n with
  | zero => simp
  | succ n ih => simp [pow_succ,ih]

theorem pow_shift (x : Affine R σ) (n : ℕ) (i : σ) :
    (x^n).shift i=∑ j∈Finset.range n,x.scale^j*x.shift i := by
  induction n with
  | zero => simp
  | succ n ih => simp [pow_succ,ih,pow_scale,Finset.sum_range_succ]

theorem p_power_formula {p : ℕ} [Fact p.Prime] [CharP R p] (I : Ideal R) (hI : I^p=⊥)
    (x : Affine R σ) (l : R) (a : σ→R) (hl : l∈I) (hu : x.scale-1-l∈I^2)
    (hm : ∀ i,x.shift i-a i∈I) :
    (x^p).scale=1 ∧ ∀ i,(x^p).shift i=l^(p-1)*a i := by
  have hp : 1 ≤ p := (Fact.out : p.Prime).pos
  have hU : x.scale-1∈I := by
    have hh := I.add_mem (ideal_sq_le I hu) hl
    simpa using hh
  have hzero : (x.scale-1)^p=0 := by
    have hh := Ideal.pow_mem_pow hU p
    rw [hI] at hh
    exact Ideal.mem_bot.mp hh
  constructor
  · rw [pow_scale]
    rw [sub_pow_char] at hzero
    exact sub_eq_zero.mp (by simpa using hzero)
  · intro i
    rw [pow_shift,← Finset.sum_mul,norm_char,trunc_pow_equal hp I hI _ _ hl hu]
    exact trunc_multiply_constant hp I hI l _ _ hl (hm i)

end Affine

section ExplicitProduct
variable {p : ℕ} [Fact p.Prime] {R σ : Type*} [CommRing R] [CharP R p] [Fintype σ]

def unitScalar (X : σ→R) (a : σ→ZMod p) : R :=
  ∏ i, (1+X i)^(a i).val

def linearScalar (X : σ→R) (a : σ→ZMod p) : R :=
  ∑ i, (ZMod.castHom (dvd_refl p) R (a i))*X i

theorem scalar_linear_mod (I : Ideal R) (X : σ→R) (a : σ→ZMod p) (hX : ∀ i,X i∈I) :
    unitScalar X a-1-linearScalar X a∈I^2 := by
  unfold unitScalar linearScalar
  apply product_linear
  · intro i hi
    exact I.mul_mem_left _ (hX i)
  · intro i hi
    have h := one_add_power_linear I (X i) (hX i) (a i).val
    have he : (ZMod.castHom (dvd_refl p) R (a i))=((a i).val:R) := by
      calc
        _ = ZMod.castHom (dvd_refl p) R ((a i).val:ZMod p) :=
          congrArg (ZMod.castHom (dvd_refl p) R) (ZMod.natCast_zmod_val (a i)).symm
        _ = _ := map_natCast _ _
    simpa [he] using h

omit [Fact (Nat.Prime p)] [CharP R p] in
theorem power_mod_period {n : ℕ} (u : R) (hu : u^p=1) :
    u^(n%p)=u^n := by
  conv_rhs => rw [←Nat.mod_add_div n p,pow_add,pow_mul,hu,one_pow,mul_one]

theorem unitScalar_add (I : Ideal R) (hI : I^p=⊥) (X : σ→R)
    (hX : ∀ i,X i∈I) (a b : σ→ZMod p) :
    unitScalar X (a+b)=unitScalar X a*unitScalar X b := by
  unfold unitScalar
  rw [←Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro i hi
  rw [Pi.add_apply,ZMod.val_add]
  have hzero := Ideal.pow_mem_pow (hX i) p
  rw [hI] at hzero
  have hu : (1+X i)^p=1 := by rw [add_pow_char,Ideal.mem_bot.mp hzero,one_pow,add_zero]
  rw [power_mod_period _ hu,pow_add]

omit [Fact (Nat.Prime p)] [CharP R p] in
theorem unitScalar_zero (X : σ→R) : unitScalar X (0 : σ→ZMod p)=1 := by
  simp [unitScalar]

theorem explicit_block_power (I : Ideal R) (hI : I^p=⊥) (X : σ→R)
    (a : σ→ZMod p) (m : σ→R) (hX : ∀ i,X i∈I)
    (hm : ∀ i,m i-ZMod.castHom (dvd_refl p) R (a i)∈I) :
    let g : Affine R σ := ⟨unitScalar X a,m⟩
    (g^p).scale=1 ∧ ∀ i,(g^p).shift i=(linearScalar X a)^(p-1)*ZMod.castHom (dvd_refl p) R (a i) := by
  apply Affine.p_power_formula I hI
  · exact I.sum_mem (fun i hi => I.mul_mem_left _ (hX i))
  · exact scalar_linear_mod I X a hX
  · exact hm

end ExplicitProduct

section Orbits

variable {A B : Type*} [AddCommGroup A]

theorem invariant_zsmul (g : A) (f : A→B) (h : ∀ a,f (a+g)=f a) (a : A) (n : ℤ) :
    f (a+n • g)=f a := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [add_zsmul,one_zsmul,←add_assoc,h,ih]
  | pred n ih =>
    rw [sub_zsmul,one_zsmul,←add_assoc]
    rw [←sub_eq_add_neg]
    have hh := h (a+(-(n:ℤ)) • g-g)
    rw [sub_add_cancel,ih] at hh
    exact hh.symm

theorem orbit_sum_zero {p : ℕ} [Fact p.Prime] [Fintype A]
    (g : A) (hg : addOrderOf g=p) (f : A→ZMod p) (h : ∀ a,f (a+g)=f a) :
    ∑ a,f a=0 := by
  classical
  let H := AddSubgroup.zmultiples g
  let Q := A ⧸ H
  letI : Fintype Q := Fintype.ofFinite Q
  letI : Fintype H := Fintype.ofFinite H
  let q : A→Q := QuotientAddGroup.mk
  have hsurj : Function.Surjective q := QuotientAddGroup.mk_surjective
  let rep : Q→A := fun x => Classical.choose (hsurj x)
  have hrep (x : Q) : q (rep x)=x := Classical.choose_spec (hsurj x)
  let F : Q×H→A := fun z => rep z.1+z.2.val
  have hqF (z : Q×H) : q (F z)=z.1 := by
    rw [←hrep z.1]
    apply QuotientAddGroup.eq_iff_sub_mem.mpr
    change rep z.1+z.2.val-rep z.1∈H
    simp [add_comm (rep z.1) z.2.val]
  have hFi : Function.Injective F := by
    rintro ⟨x,a⟩ ⟨y,b⟩ h
    have he : x=y := (hqF (x,a)).symm.trans ((congrArg q h).trans (hqF (y,b)))
    subst y
    have ha : a=b := by
      apply Subtype.ext
      exact add_left_cancel h
    subst b
    rfl
  have hFs : Function.Surjective F := by
    intro a
    have hm : a-rep (q a)∈H := QuotientAddGroup.eq_iff_sub_mem.mp (hrep (q a)).symm
    exact ⟨⟨q a,⟨a-rep (q a),hm⟩⟩,by simp [F,add_comm]⟩
  let e := Equiv.ofBijective F ⟨hFi,hFs⟩
  have hh : ∑ z : Q×H,f (F z)=∑ a,f a := e.sum_comp f
  rw [←hh,Fintype.sum_prod_type]
  have hcard : Fintype.card H=p := by rw [←Nat.card_eq_fintype_card]; exact (Nat.card_zmultiples g).trans hg
  apply Finset.sum_eq_zero
  intro x hx
  have hconst (a : H) : f (F (x,a))=f (rep x) := by
    obtain ⟨k,hk⟩ := AddSubgroup.mem_zmultiples_iff.mp a.prop
    change f (rep x+a.val)=f (rep x)
    rw [←hk]
    exact invariant_zsmul g f h _ _
  simp_rw [hconst]
  simp [hcard]

end Orbits

section ArrowNorm

variable {p : ℕ} [Fact p.Prime] {C A : Type*} [Fintype C] [Fintype A]

def Q (v : ZMod p→ZMod p) : ZMod p := ∏ i,v i

theorem Q_perm (v : ZMod p→ZMod p) (e : Equiv.Perm (ZMod p)) :
    Q (fun i => v (e i))=Q v := Equiv.prod_comp e v

theorem Q_constant (a : ZMod p) : Q (fun _ => a)=a := by
  unfold Q
  rw [Finset.prod_const,Finset.card_univ,ZMod.card,ZMod.pow_card]

def affineIndex (i j : ZMod p) (hj : j≠0) : ZMod p≃ZMod p where
  toFun t := i+j*t
  invFun t := (t-i)/j
  left_inv t := by field_simp [hj]; ring
  right_inv t := by field_simp [hj]; ring

theorem cyclic_sum (v : ZMod p→ZMod p) (i j : ZMod p) (hj : j≠0) :
    ∑ t : ZMod p,v (i+j*t)=∑ t : ZMod p,v t := (affineIndex i j hj).sum_comp v

omit [Fintype C] in
theorem full_translation_cancellation [AddCommGroup A] (g : A) (hg : addOrderOf g=p)
    (w : C→A→ZMod p→ZMod p) (e : Equiv.Perm (ZMod p))
    (hw : ∀ c b i, w c (b+g) i=w c b (e i)) :
    ∀ c, ∑ b,Q (w c b)=0 := by
  intro c
  apply orbit_sum_zero g hg
  intro b
  have he : w c (b+g)=(fun i => w c b (e i)) := funext (hw c b)
  rw [he,Q_perm]

def splitNorm (u : C→A→ZMod p→ZMod p) (ρ : C→Equiv.Perm C) (η : C→Equiv.Perm A)
    (rot : C→ZMod p→Equiv.Perm (ZMod p)) (c : C) (b : A) (i : ZMod p) : ZMod p :=
  ∑ l, ∑ t,u (ρ c l) (η l b) (rot l i t)

def totalArrow (u : C→A→ZMod p→ZMod p) : ZMod p := ∑ c,∑ b,∑ i,u c b i

omit [Fintype A] in
theorem splitNorm_constant (u : C→A→ZMod p→ZMod p) (ρ : C→Equiv.Perm C)
    (η : C→Equiv.Perm A) (rot : C→ZMod p→Equiv.Perm (ZMod p)) (c : C) (b : A) (i : ZMod p) :
    splitNorm u ρ η rot c b i=∑ l,∑ t,u (ρ c l) (η l b) t := by
  unfold splitNorm
  apply Finset.sum_congr rfl
  intro l hl
  exact Equiv.sum_comp (rot l i) (fun t => u (ρ c l) (η l b) t)

theorem low_translation_norm (u : C→A→ZMod p→ZMod p) (ρ : C→Equiv.Perm C)
    (η : C→Equiv.Perm A) (rot : C→ZMod p→Equiv.Perm (ZMod p)) (c : C) :
    ∑ b,Q (splitNorm u ρ η rot c b)=totalArrow u := by
  have he (b : A) : splitNorm u ρ η rot c b=(fun _ => ∑ l,∑ t,u (ρ c l) (η l b) t) :=
    funext (splitNorm_constant u ρ η rot c b)
  simp_rw [he,Q_constant]
  rw [Finset.sum_comm]
  unfold totalArrow
  calc
    _ = ∑ l,∑ b,∑ t,u (ρ c l) b t := by
      apply Finset.sum_congr rfl
      intro l hl
      exact Equiv.sum_comp (η l) (fun b => ∑ t,u (ρ c l) b t)
    _ = _ := Equiv.sum_comp (ρ c) (fun l => ∑ b,∑ t,u l b t)

end ArrowNorm

noncomputable section Coefficients

variable {p : ℕ} [Fact p.Prime]
open MvPolynomial

def missingOne (i : Fin p) : Fin p→₀ ℕ :=
  Finsupp.indicator (Finset.univ.erase i) (fun _ _ => 1)

omit [Fact (Nat.Prime p)] in
theorem missingOne_apply (i j : Fin p) : missingOne i j=if j=i then 0 else 1 := by
  simp [missingOne,Finsupp.indicator_apply]

omit [Fact (Nat.Prime p)] in
theorem missingOne_support (i : Fin p) : (missingOne i).support=Finset.univ.erase i := by
  ext j
  simp [Finsupp.mem_support_iff,missingOne_apply]

omit [Fact (Nat.Prime p)] in
theorem missingOne_sum (i : Fin p) : (missingOne i).sum (fun _ m => m)=p-1 := by
  unfold Finsupp.sum
  rw [missingOne_support]
  have he : ∀ j∈Finset.univ.erase i, missingOne i j=1 := by
    intro j hj
    rw [missingOne_apply,if_neg (Finset.mem_erase.mp hj).1]
  rw [Finset.sum_congr rfl he]
  simp

omit [Fact (Nat.Prime p)] in
theorem missingOne_multinomial (i : Fin p) : (missingOne i).multinomial=(p-1).factorial := by
  unfold Finsupp.multinomial
  change ((missingOne i).sum (fun _ n => n)).factorial / _ = _
  rw [missingOne_sum]
  have he : (missingOne i).prod (fun _ n => n.factorial)=1 := by
    unfold Finsupp.prod
    rw [missingOne_support]
    apply Finset.prod_eq_one
    intro j hj
    rw [missingOne_apply,if_neg (Finset.mem_erase.mp hj).1]
    simp
  rw [he,Nat.div_one]

theorem missingOne_prod (a : Fin p→ZMod p) (i : Fin p) :
    (missingOne i).prod (fun j m => a j^m)=∏ j∈Finset.univ.erase i,a j := by
  unfold Finsupp.prod
  rw [missingOne_support]
  apply Finset.prod_congr rfl
  intro j hj
  rw [missingOne_apply,if_neg (Finset.mem_erase.mp hj).1]
  simp

def linearPoly (a : Fin p→ZMod p) : MvPolynomial (Fin p) (ZMod p) := ∑ i, a i • X i

def powerPoly (a : Fin p→ZMod p) : Fin p→MvPolynomial (Fin p) (ZMod p) :=
  fun i => C (a i)*(linearPoly a)^(p-1)

def coeffMissing (i : Fin p) (v : Fin p→MvPolynomial (Fin p) (ZMod p)) : ZMod p :=
  coeff (missingOne i) (v i)

theorem coefficient_product (a : Fin p→ZMod p) (i : Fin p) :
    coeffMissing i (powerPoly a)=((p-1).factorial:ZMod p)*∏ j,a j := by
  unfold coeffMissing powerPoly linearPoly
  rw [coeff_C_mul,coeff_linearCombination_X_pow_of_fintype,missingOne_sum,if_pos rfl,
    missingOne_multinomial,missingOne_prod]
  rw [←Finset.mul_prod_erase Finset.univ a (Finset.mem_univ i)]
  ring

theorem factorial_nonzero : ((p-1).factorial:ZMod p)≠0 := by
  intro h
  have hp := (Fact.out : p.Prime)
  have hn (n : ℕ) (hn : n < p) : ¬p∣n.factorial := by
    induction n with
    | zero => simpa using hp.not_dvd_one
    | succ n ih =>
      rw [Nat.factorial_succ]
      intro hd
      rcases hp.dvd_mul.mp hd with h1|h2
      · have hh := Nat.le_of_dvd (by omega : 0 < n+1) h1; omega
      · exact ih (by omega) h2
  exact hn (p-1) (by have := hp.pos; omega) ((ZMod.natCast_eq_zero_iff _ _).mp h)

def powerSpan : Submodule (ZMod p) (Fin p→MvPolynomial (Fin p) (ZMod p)) :=
  Submodule.span (ZMod p) (Set.range powerPoly)

theorem equal_coeff_on_span (v : Fin p→MvPolynomial (Fin p) (ZMod p))
    (hv : v∈powerSpan (p:=p)) (i j : Fin p) :
    coeffMissing i v=coeffMissing j v := by
  apply Submodule.span_induction (p := fun w _ => coeffMissing i w=coeffMissing j w) _ _ _ _ hv
  · rintro _ ⟨a,rfl⟩
    rw [coefficient_product,coefficient_product]
  · simp [coeffMissing]
  · intro x y hx hy h1 h2
    simp only [coeffMissing,Pi.add_apply,coeff_add] at h1 h2 ⊢
    rw [h1,h2]
  · intro c x hx h
    simp only [coeffMissing,Pi.smul_apply,coeff_smul] at h ⊢
    rw [h]

noncomputable def permPoly (e : Equiv.Perm (Fin p)) (v : Fin p→MvPolynomial (Fin p) (ZMod p)) :
    Fin p→MvPolynomial (Fin p) (ZMod p) := fun i => rename e (v (e.symm i))

omit [Fact (Nat.Prime p)] in
theorem missingOne_rename (e : Equiv.Perm (Fin p)) (i : Fin p) :
    (missingOne i).mapDomain e=missingOne (e i) := by
  ext j
  have h := Finsupp.mapDomain_apply e.injective (missingOne i) (e.symm j)
  rw [e.apply_symm_apply] at h
  rw [h,missingOne_apply,missingOne_apply]
  have he : e.symm j=i ↔ j=e i := e.symm_apply_eq
  simp [he]

theorem perm_coeff (e : Equiv.Perm (Fin p)) (v : Fin p→MvPolynomial (Fin p) (ZMod p)) (i : Fin p) :
    coeffMissing i (permPoly e v)=coeffMissing (e.symm i) v := by
  unfold coeffMissing permPoly
  have h := coeff_rename_mapDomain e e.injective (v (e.symm i)) (missingOne (e.symm i))
  rw [missingOne_rename,e.apply_symm_apply] at h
  exact h

theorem coeff_invariant_span (e : Equiv.Perm (Fin p)) (v : Fin p→MvPolynomial (Fin p) (ZMod p))
    (hv : v∈powerSpan (p:=p)) (i : Fin p) :
    coeffMissing i (permPoly e v)=coeffMissing i v := by
  rw [perm_coeff,equal_coeff_on_span v hv (e.symm i) i]

theorem perm_powerPoly (e : Equiv.Perm (Fin p)) (a : Fin p→ZMod p) :
    permPoly e (powerPoly a)=powerPoly (fun i => a (e.symm i)) := by
  funext i
  unfold permPoly powerPoly linearPoly
  simp only [smul_eq_C_mul,map_mul,rename_C,map_pow,map_sum,rename_X]
  congr 1
  congr 1
  exact Fintype.sum_equiv e (fun j => C (a j)*X (e j)) (fun j => C (a (e.symm j))*X j) (by intro j; simp)

theorem perm_span (e : Equiv.Perm (Fin p)) (v : Fin p→MvPolynomial (Fin p) (ZMod p))
    (hv : v∈powerSpan (p:=p)) : permPoly e v∈powerSpan (p:=p) := by
  apply Submodule.span_induction (p := fun w _ => permPoly e w∈powerSpan (p:=p)) _ _ _ _ hv
  · rintro _ ⟨a,rfl⟩
    rw [perm_powerPoly]
    exact Submodule.subset_span ⟨_,rfl⟩
  · have h : permPoly e (0 : Fin p→MvPolynomial (Fin p) (ZMod p))=0 := by funext i; simp [permPoly]
    rw [h]
    exact Submodule.zero_mem _
  · intro a b ha hb h1 h2
    have h : permPoly e (a+b)=permPoly e a+permPoly e b := by funext i; simp [permPoly]
    rw [h]
    exact Submodule.add_mem _ h1 h2
  · intro c a ha h1
    have h : permPoly e (c • a)=c • permPoly e a := by funext i; simp [permPoly]
    rw [h]
    exact Submodule.smul_mem _ c h1

noncomputable def lambda (i : Fin p) (v : Fin p→MvPolynomial (Fin p) (ZMod p)) : ZMod p :=
  (((p-1).factorial:ZMod p)⁻¹)*coeffMissing i v

theorem lambda_powerPoly (i : Fin p) (a : Fin p→ZMod p) : lambda i (powerPoly a)=∏ j,a j := by
  unfold lambda
  rw [coefficient_product,←mul_assoc,inv_mul_cancel₀ factorial_nonzero,one_mul]

theorem lambda_invariance (i : Fin p) (e : Equiv.Perm (Fin p)) (v : Fin p→MvPolynomial (Fin p) (ZMod p))
    (hv : v∈powerSpan (p:=p)) : lambda i (permPoly e v)=lambda i v := by
  unfold lambda
  rw [coeff_invariant_span e v hv i]

theorem lambda_surjective_span (i : Fin p) :
    Function.Surjective (fun v : powerSpan (p:=p) => lambda i v.val) := by
  intro b
  let a : Fin p→ZMod p := fun _ => 1
  have hm : powerPoly a∈powerSpan (p:=p) := Submodule.subset_span ⟨a,rfl⟩
  refine ⟨⟨b • powerPoly a,Submodule.smul_mem _ _ hm⟩,?_⟩
  have h1 := lambda_powerPoly i a
  simp [a] at h1
  change lambda i (b • powerPoly a)=b
  unfold lambda at h1 ⊢
  simp only [coeffMissing,Pi.smul_apply,coeff_smul,smul_eq_mul] at h1 ⊢
  calc
    _ = b*(((p-1).factorial:ZMod p)⁻¹*coeff (missingOne i) (powerPoly a i)) := by ring
    _ = _ := by rw [h1,mul_one]

def deg (d : Fin p→₀ ℕ) : ℕ := d.sum (fun _ n => n)

omit [Fact (Nat.Prime p)] in
theorem deg_add (d e : Fin p→₀ ℕ) : deg (d+e)=deg d+deg e := by
  unfold deg
  exact Finsupp.sum_add_index (fun _ _ => rfl) (fun _ _ _ _ => rfl)

def degreeIdeal (n : ℕ) : Ideal (MvPolynomial (Fin p) (ZMod p)) where
  carrier := {f | ∀ d, deg d < n → coeff d f=0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb d hd
    simp [ha d hd,hb d hd]
  smul_mem' := by
    intro a b hb d hd
    change coeff d (a*b)=0
    rw [coeff_mul]
    apply Finset.sum_eq_zero
    intro z hz
    have he := Finset.mem_antidiagonal.mp hz
    have hdeg := deg_add z.1 z.2
    rw [he] at hdeg
    rw [hb z.2 (by omega),mul_zero]

theorem degree_mul (m n : ℕ) :
    degreeIdeal (p:=p) m * degreeIdeal n ≤ degreeIdeal (m+n) := by
  apply Ideal.mul_le.mpr
  intro a ha b hb d hd
  change coeff d (a*b)=0
  rw [coeff_mul]
  apply Finset.sum_eq_zero
  intro z hz
  have he := Finset.mem_antidiagonal.mp hz
  have hdeg := deg_add z.1 z.2
  rw [he] at hdeg
  by_cases h : deg z.1 < m
  · rw [ha z.1 h,zero_mul]
  · rw [hb z.2 (by omega),mul_zero]

def augmentation : Ideal (MvPolynomial (Fin p) (ZMod p)) :=
  Ideal.span (Set.range (X : Fin p→MvPolynomial (Fin p) (ZMod p)))

theorem augmentation_degree : augmentation (p:=p) ≤ degreeIdeal 1 := by
  apply Ideal.span_le.mpr
  rintro f ⟨i,rfl⟩ d hd
  rw [coeff_X']
  have hn : d≠Finsupp.single i 1 := by
    intro h
    rw [h] at hd
    have he : deg (Finsupp.single i 1)=1 := by simp [deg]
    omega
  simp [Ne.symm hn]

theorem augmentation_pow_degree (n : ℕ) : augmentation (p:=p)^n ≤ degreeIdeal n := by
  induction n with
  | zero => intro f hf d hd; omega
  | succ n ih =>
    rw [pow_succ]
    exact (mul_le_mul' ih augmentation_degree).trans (degree_mul n 1)

theorem monomial_mem_augmentation (d : Fin p→₀ ℕ) (a : ZMod p) :
    monomial d a∈augmentation (p:=p)^(deg d) := by
  have hh (S : Finset (Fin p)) : (∏ i∈S,(X i : MvPolynomial (Fin p) (ZMod p))^(d i))∈
      augmentation^(∑ i∈S,d i) := by
    classical
    induction S using Finset.induction_on with
    | empty => simp
    | @insert i S hi ih =>
      rw [Finset.prod_insert hi,Finset.sum_insert hi,pow_add]
      have hiX : (X i : MvPolynomial (Fin p) (ZMod p))∈augmentation := Ideal.subset_span ⟨i,rfl⟩
      exact Ideal.mul_mem_mul (Ideal.pow_mem_pow hiX _) ih
  rw [monomial_eq]
  exact (augmentation^(deg d)).mul_mem_left _ (hh d.support)

theorem degree_pow_equal (n : ℕ) : degreeIdeal (p:=p) n=augmentation^n := by
  apply le_antisymm
  · intro f hf
    rw [MvPolynomial.as_sum f]
    apply (augmentation^n).sum_mem
    intro d hd
    by_cases h : deg d < n
    · have hz := hf d h
      rw [hz,map_zero]
      exact Ideal.zero_mem _
    · exact Ideal.pow_le_pow_right (by omega : n ≤ deg d) (monomial_mem_augmentation d _)
  · exact augmentation_pow_degree n

theorem top_coeff_survives (u v : MvPolynomial (Fin p) (ZMod p))
    (h : Ideal.Quotient.mk (augmentation (p:=p)^p) u=Ideal.Quotient.mk (augmentation^p) v)
    (i : Fin p) : coeff (missingOne i) u=coeff (missingOne i) v := by
  have hh := Ideal.Quotient.eq.mp h
  have he := augmentation_pow_degree (p:=p) p hh
  have hd : deg (missingOne i) < p := by
    unfold deg
    rw [missingOne_sum]
    have hp := (Fact.out : p.Prime).pos
    omega
  have hz := he (missingOne i) hd
  rw [coeff_sub] at hz
  exact sub_eq_zero.mp hz

def Truncated (p : ℕ) [Fact p.Prime] := MvPolynomial (Fin p) (ZMod p) ⧸ (augmentation (p:=p)^p)

instance : CommRing (Truncated p) := inferInstanceAs (CommRing (MvPolynomial (Fin p) (ZMod p) ⧸ (augmentation (p:=p)^p)))

def truncate : MvPolynomial (Fin p) (ZMod p)→+*Truncated p := Ideal.Quotient.mk _

instance : CharP (Truncated p) p where
  cast_eq_zero_iff n := by
    constructor
    · intro h
      have hh : truncate (n:MvPolynomial (Fin p) (ZMod p))=0 := by simpa using h
      have hm := Ideal.Quotient.eq_zero_iff_mem.mp hh
      have he := augmentation_pow_degree (p:=p) p hm
      have hd : deg (0:Fin p→₀ ℕ) < p := by simp [deg,(Fact.out : p.Prime).pos]
      have hz := he 0 hd
      have hcast : (n:ZMod p)=0 := by
        rw [←map_natCast (C : ZMod p→+*MvPolynomial (Fin p) (ZMod p)),coeff_C] at hz
        simpa using hz
      exact (ZMod.natCast_eq_zero_iff _ _).mp hcast
    · intro h
      have hz : (n:ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).mpr h
      have hz' : (n:MvPolynomial (Fin p) (ZMod p))=0 := by
        rw [←map_natCast (C : ZMod p→+*MvPolynomial (Fin p) (ZMod p)),hz,map_zero]
      have hh := congrArg truncate hz'
      simpa using hh

def truncatedIdeal : Ideal (Truncated p) := Ideal.map truncate augmentation

theorem truncated_nilpotent : truncatedIdeal (p:=p)^p=⊥ := by
  unfold truncatedIdeal
  rw [←Ideal.map_pow]
  exact Ideal.map_quotient_self _

theorem truncated_variable_mem (i : Fin p) : truncate (X i)∈truncatedIdeal (p:=p) :=
  Ideal.mem_map_of_mem _ (Ideal.subset_span ⟨i,rfl⟩)

theorem actual_truncated_power (a : Fin p→ZMod p) (m : Fin p→Truncated p)
    (hm : ∀ i,m i-ZMod.castHom (dvd_refl p) (Truncated p) (a i)∈truncatedIdeal) :
    let X' : Fin p→Truncated p := fun i => truncate (X i)
    let g : Affine (Truncated p) (Fin p) := ⟨unitScalar X' a,m⟩
    (g^p).scale=1 ∧ ∀ i,(g^p).shift i=(linearScalar X' a)^(p-1)*ZMod.castHom (dvd_refl p) _ (a i) :=
  explicit_block_power truncatedIdeal truncated_nilpotent _ a m truncated_variable_mem hm

theorem truncate_C (a : ZMod p) :
    truncate (C a)=ZMod.castHom (dvd_refl p) (Truncated p) a := by
  calc
    _ = truncate (C ((a.val:ℕ):ZMod p)) := by rw [ZMod.natCast_zmod_val]
    _ = (a.val:Truncated p) := by rw [map_natCast,map_natCast]
    _ = _ := by rw [←map_natCast (ZMod.castHom (dvd_refl p) (Truncated p)),ZMod.natCast_zmod_val]

theorem truncate_linear (a : Fin p→ZMod p) :
    truncate (linearPoly a)=linearScalar (fun i => truncate (X i)) a := by
  unfold linearPoly linearScalar
  simp [smul_eq_C_mul,truncate_C]

theorem actual_truncated_poly_power (a : Fin p→ZMod p) (m : Fin p→Truncated p)
    (hm : ∀ i,m i-ZMod.castHom (dvd_refl p) (Truncated p) (a i)∈truncatedIdeal) :
    let X' : Fin p→Truncated p := fun i => truncate (X i)
    let g : Affine (Truncated p) (Fin p) := ⟨unitScalar X' a,m⟩
    (g^p).scale=1 ∧ ∀ i,(g^p).shift i=truncate (powerPoly a i) := by
  obtain ⟨hscale,hshift⟩ := actual_truncated_power a m hm
  refine ⟨hscale,?_⟩
  intro i
  rw [hshift,←truncate_linear]
  unfold powerPoly
  simp [truncate_C,mul_comm]

def codeExponent (e : Fin p→Fin p) : Fin p→₀ ℕ :=
  Finsupp.equivFunOnFinite.symm (fun i => (e i).val)

omit [Fact (Nat.Prime p)] in
theorem codeExponent_apply (e : Fin p→Fin p) (i : Fin p) : codeExponent e i=(e i).val := by
  have hh := congrFun (Finsupp.equivFunOnFinite.apply_symm_apply (fun i => (e i).val)) i
  exact hh

omit [Fact (Nat.Prime p)] in
theorem codeExponent_inj : Function.Injective (codeExponent (p:=p)) := by
  intro e f h
  funext i
  apply Fin.ext
  have hh := congrArg (fun d : Fin p→₀ ℕ => d i) h
  simpa [codeExponent_apply] using hh

omit [Fact (Nat.Prime p)] in
theorem exponent_code (d : Fin p→₀ ℕ) (hd : deg d < p) :
    ∃ e : Fin p→Fin p, codeExponent e=d := by
  have hlt (i : Fin p) : d i < p := by
    have hh := Finsupp.single_le_sum d (g:=fun _ n=>n) (by intro i n; exact Nat.zero_le _) i
    rw [Finsupp.sum_single_index (by rfl)] at hh
    exact hh.trans_lt hd
  refine ⟨fun i => ⟨d i,hlt i⟩,?_⟩
  ext i
  rw [codeExponent_apply]

def finiteRepresentative (f : (Fin p→Fin p)→ZMod p) : MvPolynomial (Fin p) (ZMod p) :=
  ∑ e, monomial (codeExponent e) (f e)

theorem finite_truncated : Finite (Truncated p) := by
  classical
  let F : ((Fin p→Fin p)→ZMod p)→Truncated p := fun f => truncate (finiteRepresentative f)
  apply Finite.of_surjective F
  intro x
  obtain ⟨u,rfl⟩ := Ideal.Quotient.mk_surjective x
  let f : (Fin p→Fin p)→ZMod p := fun e => coeff (codeExponent e) u
  refine ⟨f,?_⟩
  change truncate (finiteRepresentative f)=truncate u
  apply Ideal.Quotient.eq.mpr
  rw [←degree_pow_equal]
  intro d hd
  obtain ⟨e,he⟩ := exponent_code d hd
  have hcoeff : coeff d (finiteRepresentative f)=coeff d u := by
    unfold finiteRepresentative
    rw [coeff_sum,Finset.sum_eq_single e]
    · simp [coeff_monomial,he,f]
    · intro b hb hne
      rw [coeff_monomial,if_neg]
      intro h
      exact hne (codeExponent_inj (h.trans he.symm))
    · simp
  rw [coeff_sub,hcoeff,sub_self]

def TruncatedSpan (p : ℕ) [Fact p.Prime] :=
    {w : Fin p→Truncated p // ∃ v∈powerSpan (p:=p), ∀ i,w i=truncate (v i)}

noncomputable def truncatedLambda (i : Fin p) (w : TruncatedSpan p) : ZMod p :=
  lambda i (Classical.choose w.prop)

theorem truncatedLambda_wellDefined (i : Fin p) (w : TruncatedSpan p)
    (v : Fin p→MvPolynomial (Fin p) (ZMod p))
    (he : ∀ j,w.val j=truncate (v j)) : truncatedLambda i w=lambda i v := by
  have h := (Classical.choose_spec w.prop).2 i
  have hh : truncate (Classical.choose w.prop i)=truncate (v i) := h.symm.trans (he i)
  have hc := top_coeff_survives _ _ hh i
  unfold truncatedLambda lambda coeffMissing
  rw [hc]

def truncatedPower (a : Fin p→ZMod p) : TruncatedSpan p :=
  ⟨fun i => truncate (powerPoly a i),⟨powerPoly a,Submodule.subset_span ⟨a,rfl⟩,fun _ => rfl⟩⟩

theorem truncatedLambda_product (i : Fin p) (a : Fin p→ZMod p) :
    truncatedLambda i (truncatedPower a)=∏ j,a j := by
  rw [truncatedLambda_wellDefined i (truncatedPower a) (powerPoly a) (fun _=>rfl),
    lambda_powerPoly]

theorem truncatedLambda_surjective (i : Fin p) :
    Function.Surjective (truncatedLambda i) := by
  intro b
  obtain ⟨v,hv⟩ := lambda_surjective_span i b
  let w : TruncatedSpan p := ⟨fun i => truncate (v.val i),⟨v.val,v.prop,fun _=>rfl⟩⟩
  refine ⟨w,?_⟩
  rw [truncatedLambda_wellDefined _ _ _ (fun _=>rfl)]
  exact hv

theorem truncatedLambda_perm_invariant (i : Fin p) (e : Equiv.Perm (Fin p))
    (v : Fin p→MvPolynomial (Fin p) (ZMod p)) (hv : v∈powerSpan (p:=p))
    (w z : TruncatedSpan p)
    (hw : ∀ j,w.val j=truncate (v j))
    (hz : ∀ j,z.val j=truncate (permPoly e v j)) :
    truncatedLambda i z=truncatedLambda i w := by
  rw [truncatedLambda_wellDefined _ _ _ hz,
      truncatedLambda_wellDefined _ _ _ hw,lambda_invariance i e v hv]

theorem actual_truncated_lambda_power (a : Fin p→ZMod p) (m : Fin p→Truncated p)
    (hm : ∀ i,m i-ZMod.castHom (dvd_refl p) (Truncated p) (a i)∈truncatedIdeal) (i : Fin p) :
    let g : Affine (Truncated p) (Fin p) := ⟨unitScalar (fun i => truncate (X i)) a,m⟩
    ∃ w : TruncatedSpan p, w.val=(g^p).shift ∧ truncatedLambda i w=∏ j,a j := by
  have h := (actual_truncated_poly_power a m hm).2
  refine ⟨truncatedPower a,funext (fun j => (h j).symm),truncatedLambda_product i a⟩

theorem truncatedLambda_add (i : Fin p) (w u v : TruncatedSpan p)
    (h : ∀ j,w.val j=u.val j+v.val j) :
    truncatedLambda i w=truncatedLambda i u+truncatedLambda i v := by
  let U := Classical.choose u.prop
  let V := Classical.choose v.prop
  have hu := (Classical.choose_spec u.prop).2
  have hv := (Classical.choose_spec v.prop).2
  have hw (j : Fin p) : w.val j=truncate ((U+V) j) := by
    rw [h,hu,hv]
    exact (map_add truncate (U j) (V j)).symm
  rw [truncatedLambda_wellDefined _ _ _ hw,truncatedLambda_wellDefined _ _ _ hu,
    truncatedLambda_wellDefined _ _ _ hv]
  unfold lambda coeffMissing
  simp [U,V,coeff_add,mul_add]

def LambdaClass (i : Fin p) := Quotient (Setoid.ker (truncatedLambda i))

noncomputable def lambdaClassEquiv (i : Fin p) : LambdaClass i≃ZMod p := by
  let f : LambdaClass i→ZMod p := Quotient.lift (truncatedLambda i) (fun _ _ h => h)
  apply Equiv.ofBijective f
  constructor
  · intro a b
    induction a using Quotient.inductionOn with
    | _ a =>
      induction b using Quotient.inductionOn with
      | _ b => intro h; exact Quotient.sound h
  · intro y
    obtain ⟨x,hx⟩ := truncatedLambda_surjective i y
    exact ⟨Quotient.mk _ x,hx⟩

theorem lambdaClass_card (i : Fin p) : Nat.card (LambdaClass i)=p := by
  rw [Nat.card_congr (lambdaClassEquiv i),Nat.card_eq_fintype_card,ZMod.card]

end Coefficients

section Probability

theorem divisible_index_card (p m : ℕ) (hp : 0 < p) :
    Fintype.card {j : Fin (p*m) // p∣j.val}=m := by
  let f : Fin m→{j : Fin (p*m) // p∣j.val} := fun i =>
    ⟨⟨p*i.val,Nat.mul_lt_mul_of_pos_left i.isLt hp⟩,⟨i.val,rfl⟩⟩
  have hi : Function.Injective f := by
    intro a b h
    apply Fin.ext
    have he := congrArg (fun z : {j : Fin (p*m) // p∣j.val} => z.val.val) h
    exact Nat.eq_of_mul_eq_mul_left hp he
  have hs : Function.Surjective f := by
    rintro ⟨j,hj⟩
    obtain ⟨a,ha⟩ := hj
    have hlt : a < m := by
      by_contra! h
      have hh := Nat.mul_le_mul_left p h
      rw [←ha] at hh
      exact (not_le_of_gt j.isLt) hh
    refine ⟨⟨a,hlt⟩,?_⟩
    apply Subtype.ext
    apply Fin.ext
    exact ha.symm
  have hc := Fintype.card_congr (Equiv.ofBijective f ⟨hi,hs⟩)
  simpa using hc.symm

theorem nondivisible_index_card (p m : ℕ) (hp : 0 < p) :
    Fintype.card {j : Fin (p*m) // ¬p∣j.val}=(p-1)*m := by
  rw [Fintype.card_subtype_compl,divisible_index_card p m hp,Fintype.card_fin]
  have he : p*m=(p-1)*m+m := by
    calc
      _ = (p-1+1)*m := by rw [Nat.sub_add_cancel hp]
      _ = _ := by rw [Nat.add_mul,one_mul]
  rw [he,Nat.add_sub_cancel]

theorem divisible_array_card (p m r : ℕ) (hp : 0 < p) :
    Fintype.card {a : Fin r→Fin (p*m) // ∀ i,p∣(a i).val}=m^r := by
  let e : {a : Fin r→Fin (p*m) // ∀ i,p∣(a i).val} ≃ (Fin r→{j : Fin (p*m) // p∣j.val}) :=
    { toFun := fun a i => ⟨a.val i,a.prop i⟩
      invFun := fun a => ⟨fun i => (a i).val,fun i => (a i).prop⟩
      left_inv := by intro a; rfl
      right_inv := by intro a; rfl }
  rw [Fintype.card_congr e,Fintype.card_pi]
  simp [divisible_index_card p m hp]

theorem total_index_card (p m r : ℕ) :
    Fintype.card (Fin r→Fin (p*m))=(p*m)^r := by rw [Fintype.card_pi]; simp

noncomputable section
variable {V W : Type*} [Group V] [Group W] [Fintype V] [Fintype W]

def fiberEquiv (f : V→*W) (hs : Function.Surjective f) : W×f.ker≃V := by
  let rep : W→V := fun w => Classical.choose (hs w)
  have hre (w : W) : f (rep w)=w := Classical.choose_spec (hs w)
  exact {
    toFun := fun z => rep z.1*z.2.val
    invFun := fun v => ⟨f v,⟨(rep (f v))⁻¹*v,by rw [MonoidHom.mem_ker,map_mul,map_inv,hre,inv_mul_cancel]⟩⟩
    left_inv := by
      rintro ⟨w,a⟩
      have ha : f a.val=1 := a.prop
      have he : f (rep w*a.val)=w := by rw [map_mul,hre,ha,mul_one]
      apply Prod.ext
      · exact he
      · apply Subtype.ext
        change (rep (f (rep w*a.val)))⁻¹*(rep w*a.val)=a.val
        rw [he]
        group
    right_inv := by intro v; group }

omit [Fintype V] [Fintype W] in
theorem fiber_card (f : V→*W) (hs : Function.Surjective f) :
    Nat.card V=Nat.card W*Nat.card f.ker := by
  rw [←Nat.card_congr (fiberEquiv f hs),Nat.card_prod]

theorem nonidentity_projection_card (f : V→*W) (hs : Function.Surjective f) :
    Nat.card {v : V // f v≠1}=(Nat.card W-1)*Nat.card f.ker := by
  classical
  letI : DecidableEq W := Classical.decEq W
  letI : Fintype f.ker := Fintype.ofFinite _
  letI : Fintype {v : V // f v=1} := Fintype.ofFinite _
  letI : Fintype {v : V // f v≠1} := Fintype.ofFinite _
  have he : Nat.card {v : V // f v=1}=Nat.card f.ker := rfl
  have hcompl : Nat.card {v : V // f v≠1}=Nat.card V-Nat.card {v : V // f v=1} := by
    simp only [Nat.card_eq_fintype_card]
    exact Fintype.card_subtype_compl (fun v : V => f v=1)
  rw [hcompl,he,fiber_card f hs]
  have hw : 1 ≤ Nat.card W := by rw [Nat.card_eq_fintype_card]; exact Fintype.card_pos
  have h := Nat.sub_add_cancel hw
  have he' : Nat.card W*Nat.card f.ker=(Nat.card W-1)*Nat.card f.ker+Nat.card f.ker := by
    calc
      _ = (Nat.card W-1+1)*Nat.card f.ker := by rw [h]
      _ = _ := by rw [Nat.add_mul,one_mul]
  rw [he',Nat.add_sub_cancel]

end

noncomputable section
variable {p : ℕ} [Fact p.Prime] {V : Type*} [Group V] [Fintype V]

theorem failure_probability (m r : ℕ) (hm : 0 < m)
    (f : V→*Multiplicative (ZMod p)) (hs : Function.Surjective f) :
    let bad := Fintype.card {a : Fin r→Fin (p*m) // ∀ i,p∣(a i).val} *
      Fintype.card {j : Fin (p*m) // ¬p∣j.val} * Nat.card {v : V // f v≠1}
    let total := Fintype.card (Fin r→Fin (p*m))*Fintype.card (Fin (p*m))*Nat.card V
    (bad:ℚ)/(total:ℚ)=(1/(p:ℚ))^r*(((p:ℚ)-1)/(p:ℚ))^2 := by
  classical
  have hp := (Fact.out : p.Prime).pos
  have hpc : 1 ≤ p := hp
  have hK : 0 < Nat.card f.ker := by
    letI : Fintype f.ker := Fintype.ofFinite _
    rw [Nat.card_eq_fintype_card]
    exact Fintype.card_pos
  have hWp : Nat.card (Multiplicative (ZMod p))=p := by
    change Nat.card (ZMod p)=p
    rw [Nat.card_eq_fintype_card,ZMod.card]
  have hbad : Nat.card {v : V // f v≠1}=(p-1)*Nat.card f.ker := by
    rw [nonidentity_projection_card f hs,hWp]
  have htotal : Nat.card V=p*Nat.card f.ker := by rw [fiber_card f hs,hWp]
  dsimp
  rw [divisible_array_card p m r hp,nondivisible_index_card p m hp,hbad,total_index_card,
    Fintype.card_fin,htotal]
  push_cast [Nat.cast_sub hpc]
  rw [mul_pow,div_pow,one_pow]
  have hpq : (p:ℚ)≠0 := by positivity
  have hmq : (m:ℚ)≠0 := by positivity
  have hKq : (Nat.card f.ker:ℚ)≠0 := by positivity
  field_simp [hpq,hmq,hKq,pow_ne_zero]

end
theorem multiple_zero_iff (p m r : ℕ) (hp : 0 < p) (hm : 0 < m) (a : Fin r→ZMod (p*m)) :
    m • a=0 ↔ ∀ i,p∣(a i).val := by
  letI : NeZero (p*m) := ⟨Nat.ne_of_gt (Nat.mul_pos hp hm)⟩
  have h (i : Fin r) : m • a i=0 ↔ p∣(a i).val := by
    have he : m • a i=(m*(a i).val:ℕ) := by
      rw [nsmul_eq_mul,Nat.cast_mul,ZMod.natCast_zmod_val]
    rw [he,ZMod.natCast_eq_zero_iff]
    let v := (a i).val
    change p*m∣m*v ↔ p∣v
    calc
      _ ↔ m*p∣m*v := by simp [Nat.mul_comm p m]
      _ ↔ _ := Nat.mul_dvd_mul_iff_left hm
  constructor
  · intro he i
    exact (h i).mp (congrFun he i)
  · intro hh
    funext i
    exact (h i).mpr (hh i)

theorem prime_power_smaller_order {p : ℕ} [Fact p.Prime] {A : Type*} [AddGroup A]
    (s : ℕ) (a : A) (h : addOrderOf a∣p^(s+1)) :
    addOrderOf a ≤ p^s ↔ p^s • a=0 := by
  have hp := (Fact.out : p.Prime)
  obtain ⟨j,hj,he⟩ := (Nat.dvd_prime_pow hp).mp h
  constructor
  · intro hle
    have hjs : j ≤ s := by
      by_contra! hn
      have hje : j=s+1 := by omega
      rw [he,hje,pow_succ] at hle
      have hp' : 2 ≤ p := hp.two_le
      have hpos : 0 < p^s := Nat.pow_pos hp.pos
      have hh := Nat.mul_le_mul_left (p^s) hp'
      omega
    exact addOrderOf_dvd_iff_nsmul_eq_zero.mp (he.symm ▸ pow_dvd_pow p hjs)
  · intro hh
    have hd := addOrderOf_dvd_iff_nsmul_eq_zero.mpr hh
    exact Nat.le_of_dvd (Nat.pow_pos hp.pos) hd

theorem full_order_multiple {p : ℕ} [Fact p.Prime] {A : Type*} [AddGroup A]
    (s : ℕ) (a : A) (h : addOrderOf a=p^(s+1)) :
    addOrderOf (p^s • a)=p := by
  have hp := (Fact.out : p.Prime)
  have hpos : 0 < p^s := Nat.pow_pos hp.pos
  rw [addOrderOf_nsmul_of_dvd (Nat.ne_of_gt hpos) (h.symm ▸ pow_dvd_pow p (by omega : s ≤ s+1)),h,pow_succ]
  exact Nat.mul_div_cancel_left _ hpos

end Probability

end Yankovskiy

#print axioms Yankovskiy.norm_char
#print axioms Yankovskiy.ideal_sq_le
#print axioms Yankovskiy.first_order_power
#print axioms Yankovskiy.one_add_power_linear
#print axioms Yankovskiy.product_linear
#print axioms Yankovskiy.trunc_pow_equal
#print axioms Yankovskiy.trunc_multiply_constant
#print axioms Yankovskiy.Affine.ext'
#print axioms Yankovskiy.Affine.one_scale
#print axioms Yankovskiy.Affine.one_shift
#print axioms Yankovskiy.Affine.mul_scale
#print axioms Yankovskiy.Affine.mul_shift
#print axioms Yankovskiy.Affine.pow_scale
#print axioms Yankovskiy.Affine.pow_shift
#print axioms Yankovskiy.Affine.p_power_formula
#print axioms Yankovskiy.scalar_linear_mod
#print axioms Yankovskiy.power_mod_period
#print axioms Yankovskiy.unitScalar_add
#print axioms Yankovskiy.unitScalar_zero
#print axioms Yankovskiy.explicit_block_power
#print axioms Yankovskiy.invariant_zsmul
#print axioms Yankovskiy.orbit_sum_zero
#print axioms Yankovskiy.Q_perm
#print axioms Yankovskiy.Q_constant
#print axioms Yankovskiy.cyclic_sum
#print axioms Yankovskiy.full_translation_cancellation
#print axioms Yankovskiy.splitNorm_constant
#print axioms Yankovskiy.low_translation_norm
#print axioms Yankovskiy.missingOne_apply
#print axioms Yankovskiy.missingOne_support
#print axioms Yankovskiy.missingOne_sum
#print axioms Yankovskiy.missingOne_multinomial
#print axioms Yankovskiy.missingOne_prod
#print axioms Yankovskiy.coefficient_product
#print axioms Yankovskiy.factorial_nonzero
#print axioms Yankovskiy.equal_coeff_on_span
#print axioms Yankovskiy.missingOne_rename
#print axioms Yankovskiy.perm_coeff
#print axioms Yankovskiy.coeff_invariant_span
#print axioms Yankovskiy.perm_powerPoly
#print axioms Yankovskiy.perm_span
#print axioms Yankovskiy.lambda_powerPoly
#print axioms Yankovskiy.lambda_invariance
#print axioms Yankovskiy.lambda_surjective_span
#print axioms Yankovskiy.deg_add
#print axioms Yankovskiy.degree_mul
#print axioms Yankovskiy.augmentation_degree
#print axioms Yankovskiy.augmentation_pow_degree
#print axioms Yankovskiy.monomial_mem_augmentation
#print axioms Yankovskiy.degree_pow_equal
#print axioms Yankovskiy.top_coeff_survives
#print axioms Yankovskiy.truncated_nilpotent
#print axioms Yankovskiy.truncated_variable_mem
#print axioms Yankovskiy.actual_truncated_power
#print axioms Yankovskiy.truncate_C
#print axioms Yankovskiy.truncate_linear
#print axioms Yankovskiy.actual_truncated_poly_power
#print axioms Yankovskiy.codeExponent_apply
#print axioms Yankovskiy.codeExponent_inj
#print axioms Yankovskiy.exponent_code
#print axioms Yankovskiy.finite_truncated
#print axioms Yankovskiy.truncatedLambda_wellDefined
#print axioms Yankovskiy.truncatedLambda_product
#print axioms Yankovskiy.truncatedLambda_surjective
#print axioms Yankovskiy.truncatedLambda_perm_invariant
#print axioms Yankovskiy.actual_truncated_lambda_power
#print axioms Yankovskiy.truncatedLambda_add
#print axioms Yankovskiy.lambdaClass_card
#print axioms Yankovskiy.divisible_index_card
#print axioms Yankovskiy.nondivisible_index_card
#print axioms Yankovskiy.divisible_array_card
#print axioms Yankovskiy.total_index_card
#print axioms Yankovskiy.fiber_card
#print axioms Yankovskiy.nonidentity_projection_card
#print axioms Yankovskiy.failure_probability
#print axioms Yankovskiy.multiple_zero_iff
#print axioms Yankovskiy.prime_power_smaller_order
#print axioms Yankovskiy.full_order_multiple
