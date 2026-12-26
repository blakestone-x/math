import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Tactic
open PowerSeries
namespace ParkingBessel
set_option linter.unusedSectionVars false
variable {K : Type*} [Field K] [CharZero K]
abbrev U (K : Type*) [CommRing K] := PowerSeries K
abbrev Outer (K : Type*) [CommRing K] := PowerSeries (U K)
noncomputable def b (a : PowerSeries K) (x : K) (n : ℕ) : K :=
  coeff n a⁻¹ * x^n
noncomputable def B (a : PowerSeries K) (x : K) : PowerSeries K :=
  mk (fun n=>b a x n / (n.factorial : K))
noncomputable def S (a : PowerSeries K) (x : K) : Outer K :=
  mk (fun n=>mk (fun j=>b a x (n+j) / (n.factorial : K)))
noncomputable def liftP (f : PowerSeries K) : Outer K := f.map (C (R:=K))
noncomputable def project (f : Outer K) : PowerSeries K := f.map (constantCoeff (R:=K))
noncomputable def umarker : Outer K := C (X : PowerSeries K)
noncomputable def A (a : PowerSeries K) (x : K) : PowerSeries K := rescale x a

theorem inner_coeff_S (a : PowerSeries K) (x : K) (n j : ℕ) :
    coeff j (coeff n (S a x)) = b a x (n+j) / (n.factorial : K) := by
  simp [S]

theorem S_shift (a : PowerSeries K) (x : K) :
    umarker * derivative (U K) (S a x) = S a x - liftP (B a x) := by
  apply PowerSeries.ext
  intro n
  apply PowerSeries.ext
  intro j
  rw [umarker,coeff_C_mul,coeff_derivative,map_sub, map_sub]
  rw [liftP,coeff_map]
  cases j with
  | zero =>
    rw [coeff_zero_X_mul,inner_coeff_S,coeff_C, if_pos rfl]
    simp [B]
  | succ j =>
    rw [coeff_succ_X_mul,coeff_C,if_neg (by omega : j+1≠0),sub_zero]
    -- coefficient of inner product by constant (n+1)
    have hn : ((n : U K)+1) = C ((n : K)+1) := by simp
    rw [hn,coeff_mul_C,inner_coeff_S,inner_coeff_S,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add_one]
    rw [show n+1+j=n+(j+1) by omega]
    field_simp

theorem S_project (a : PowerSeries K) (x : K) : project (S a x) = B a x := by
  apply PowerSeries.ext
  intro n
  rw [project,coeff_map, ← coeff_zero_eq_constantCoeff_apply,inner_coeff_S]
  simp [B]

theorem S_initial (a : PowerSeries K) (x : K) :
    constantCoeff (S a x) = rescale x a⁻¹ := by
  apply PowerSeries.ext
  intro j
  rw [← coeff_zero_eq_constantCoeff_apply,inner_coeff_S,coeff_rescale]
  simp [b,mul_comm]

theorem A_mul_initial (a : PowerSeries K) (x : K) (ha : constantCoeff a = 1) :
    A a x * constantCoeff (S a x) = 1 := by
  rw [A,S_initial, ← map_mul,PowerSeries.mul_inv_cancel a (by rw [ha]; exact one_ne_zero),map_one]

noncomputable def E : PowerSeries K :=
  mk (fun n=> (-1:K)^n / (n.factorial : K))
theorem E_initial : constantCoeff (E : PowerSeries K) = 1 := by simp [E]
theorem derivative_E : derivative K (E : PowerSeries K) = -E := by
  apply PowerSeries.ext
  intro n
  rw [coeff_derivative,map_neg]
  simp only [E,coeff_mk,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add_one,pow_succ]
  field_simp

theorem derivative_lift (f : PowerSeries K) :
    derivative (U K) (liftP f) = liftP (derivative K f) := by
  apply PowerSeries.ext
  intro n
  simp only [liftP,coeff_derivative,coeff_map,map_mul,map_add,map_natCast,map_one]

theorem project_lift (f : PowerSeries K) : project (liftP f) = f := by
  apply PowerSeries.ext
  intro n
  simp [project,liftP,coeff_map]

theorem project_C (f : PowerSeries K) : project (C f) = C (constantCoeff f) := by
  apply PowerSeries.ext
  intro n
  simp only [project,coeff_map,coeff_C]
  split_ifs <;> simp

noncomputable def H (a : PowerSeries K) (x : K) : Outer K :=
  liftP E * C (A a x) * S a x

theorem H_initial (a : PowerSeries K) (x : K) (ha : constantCoeff a = 1) :
    constantCoeff (H a x) = 1 := by
  simp only [H,map_mul,constantCoeff_C,liftP]
  have hE : constantCoeff ((map (C (R:=K))) E)=1 := by
    rw [← coeff_zero_eq_constantCoeff_apply,coeff_map,coeff_zero_eq_constantCoeff_apply,E_initial,map_one]
  rw [hE,one_mul]
  exact A_mul_initial a x ha

theorem H_project (a : PowerSeries K) (x : K) (ha : constantCoeff a = 1) :
    project (H a x) = E * B a x := by
  unfold H project
  rw [map_mul,map_mul]
  change project (liftP E) * project (C (A a x)) * project (S a x)=_
  rw [project_lift,project_C,S_project]
  have hA : constantCoeff (A a x)=1 := by
    rw [← coeff_zero_eq_constantCoeff_apply,A,coeff_rescale,coeff_zero_eq_constantCoeff_apply,ha,pow_zero,mul_one]
  rw [hA,map_one,mul_one]

theorem H_differential (a : PowerSeries K) (x : K) :
    umarker * derivative (U K) (H a x) =
    (1-umarker)*H a x - C (A a x)*liftP (E*B a x) := by
  unfold H
  have hmul (f g : Outer K) : derivative (U K) (f*g) =
      derivative (U K) f*g + f*derivative (U K) g := by
    change derivativeFun (f*g) = derivativeFun f * g + f * derivativeFun g
    rw [PowerSeries.derivativeFun_mul]
    change f * derivativeFun g + g * derivativeFun f = _
    ring
  rw [hmul,hmul,derivative_lift,derivative_E,PowerSeries.derivative_C,mul_zero,add_zero]
  unfold liftP
  rw [map_neg,map_mul]
  have hs := S_shift a x
  unfold liftP at hs
  calc
    _ = (E.map C * C (A a x)) * (umarker * derivative (U K) (S a x)) -
        umarker*(E.map C * C (A a x)*S a x) := by ring
    _ = _ := by rw [hs]; ring

noncomputable def primitive (f : PowerSeries K) : PowerSeries K :=
  mk (fun n=>match n with | 0=>0 | k+1=>coeff k f / ((k:K)+1))
theorem derivative_primitive (f : PowerSeries K) : derivative K (primitive f)=f := by
  apply PowerSeries.ext
  intro n
  rw [coeff_derivative,primitive,coeff_mk]
  dsimp
  field_simp

noncomputable def Z (a : PowerSeries K) (x : K) : PowerSeries K := primitive (E*B a x)
theorem Z_zero (a : PowerSeries K) (x : K) : constantCoeff (Z a x)=0 := by simp [Z,primitive]
theorem Z_derivative (a : PowerSeries K) (x : K) : derivative K (Z a x)=E*B a x :=
  derivative_primitive _
theorem B_initial (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) : constantCoeff (B a x)=1 := by
  simp only [B,constantCoeff_mk,b,pow_zero,mul_one,Nat.factorial_zero,Nat.cast_one,div_one]
  rw [coeff_zero_eq_constantCoeff_apply,constantCoeff_inv,ha,inv_one]
theorem Z_one (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) : coeff 1 (Z a x)=1 := by
  rw [Z,primitive,coeff_mk]
  simp [coeff_zero_eq_constantCoeff_apply,E_initial,B_initial a x ha]

noncomputable def W (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) : PowerSeries K :=
  letI : Invertible (coeff 1 (Z a x)) := invertibleOfNonzero (by rw [Z_one a x ha]; exact one_ne_zero)
  (Z a x).substInv

theorem W_zero (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    constantCoeff (W a x ha)=0 := by
  letI : Invertible (coeff 1 (Z a x)) := invertibleOfNonzero (by rw [Z_one a x ha]; exact one_ne_zero)
  change constantCoeff ((Z a x).substInv)=0
  exact PowerSeries.constantCoeff_substInv _

theorem inverse_Z_W (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    (Z a x).subst (W a x ha)=X := by
  letI : Invertible (coeff 1 (Z a x)) := invertibleOfNonzero (by rw [Z_one a x ha]; exact one_ne_zero)
  change (Z a x).subst (Z a x).substInv=X
  exact PowerSeries.subst_substInv_right _ (Z_zero a x)

theorem W_derivative_product (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    ((E*B a x).subst (W a x ha))*derivative K (W a x ha)=1 := by
  have he := congrArg (fun f : PowerSeries K => derivative K f) (inverse_Z_W a x ha)
  change derivative K ((Z a x).subst (W a x ha)) = derivative K X at he
  rw [PowerSeries.derivative_subst K (HasSubst.of_constantCoeff_zero' (W_zero a x ha)),
    Z_derivative,PowerSeries.derivative_X] at he
  exact he
theorem const_lift (f : PowerSeries K) : constantCoeff (liftP f)=C (constantCoeff f) := by
  rw [← coeff_zero_eq_constantCoeff_apply,liftP,coeff_map,coeff_zero_eq_constantCoeff_apply]
theorem lift_W_zero (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    constantCoeff (liftP (W a x ha))=0 := by rw [const_lift,W_zero,map_zero]

noncomputable def G (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) : Outer K :=
  (H a x).subst (liftP (W a x ha))

theorem G_project (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    project (G a x ha) = (E*B a x).subst (W a x ha) := by
  unfold project G
  have hm := PowerSeries.map_subst (h:=constantCoeff (R:=K))
    (HasSubst.of_constantCoeff_zero' (lift_W_zero a x ha)) (H a x)
  change (map constantCoeff) ((H a x).subst (liftP (W a x ha))) =
    ((map constantCoeff) (H a x)).subst ((map constantCoeff) (liftP (W a x ha))) at hm
  rw [hm]
  change (project (H a x)).subst (project (liftP (W a x ha))) = _
  rw [project_lift,H_project a x ha]

theorem lift_subst (f w : PowerSeries K) (hw : constantCoeff w=0) :
    liftP (f.subst w)=(liftP f).subst (liftP w) := by
  unfold liftP
  exact PowerSeries.map_subst (HasSubst.of_constantCoeff_zero' hw) f

theorem G_initial (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    constantCoeff (G a x ha)=1 := by
  let w := liftP (W a x ha)
  have hw : constantCoeff w=0 := lift_W_zero a x ha
  have hw' := HasSubst.of_constantCoeff_zero' hw
  have hH : constantCoeff (H a x-1)=0 := by simp [H_initial a x ha]
  have hz := PowerSeries.constantCoeff_subst_eq_zero (a:=w) hw (H a x-1) hH
  rw [PowerSeries.subst_sub hw'] at hz
  have h1 : (1 : Outer K).subst w = 1 := by
    rw [show (1:Outer K) = C (1:U K) by simp,PowerSeries.subst_C]
    rfl
  rw [h1] at hz
  change constantCoeff ((H a x).subst w - 1)=0 at hz
  rw [map_sub,map_one,sub_eq_zero] at hz
  exact hz

theorem G_satisfies_transformed_PDE (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    umarker * derivative (U K) (G a x ha) * liftP (project (G a x ha)) =
      (1-umarker)*G a x ha - C (A a x)*liftP (project (G a x ha)) := by
  let w := liftP (W a x ha)
  have hw := HasSubst.of_constantCoeff_zero' (lift_W_zero a x ha)
  change HasSubst w at hw
  have hG : G a x ha=(H a x).subst w := rfl
  have hp : liftP (project (G a x ha)) = (liftP (E*B a x)).subst w := by
    rw [G_project a x ha,lift_subst _ _ (W_zero a x ha)]
  have hwD : derivative (U K) w * liftP (project (G a x ha))=1 := by
    rw [G_project a x ha]
    change derivative (U K) (liftP (W a x ha)) * liftP ((E*B a x).subst (W a x ha)) = 1
    rw [derivative_lift]
    unfold liftP
    rw [← map_mul,mul_comm,W_derivative_product a x ha,map_one]
  have he := congrArg (fun f : Outer K => f.subst w) (H_differential a x)
  change (umarker * derivative (U K) (H a x)).subst w =
    ((1-umarker)*H a x - C (A a x)*liftP (E*B a x)).subst w at he
  simp only [PowerSeries.subst_mul hw,PowerSeries.subst_sub hw] at he
  have hu : (umarker : Outer K).subst w = (umarker : Outer K) := by unfold umarker; exact PowerSeries.subst_C _
  have hc : (C (A a x)).subst w = (C (A a x) : Outer K) := PowerSeries.subst_C _
  have h1 : (1 : Outer K).subst w = 1 := by
    rw [show (1:Outer K) = C (1:U K) by simp,PowerSeries.subst_C]
    rfl
  rw [hu,hc,h1,← hG,← hp] at he
  rw [hG,PowerSeries.derivative_subst (U K) hw,← hG]
  calc
    _ = umarker * (derivative (U K) (H a x)).subst w *
        (derivative (U K) w * liftP (project (G a x ha))) := by ring
    _ = _ := by rw [hwD,mul_one,he]

theorem coeff_lift_project (f : Outer K) (n : ℕ) :
    coeff n (liftP (project f)) = C (constantCoeff (coeff n f)) := by
  simp [liftP,project,coeff_map]

theorem PDE_unique (A0 : PowerSeries K) (P Q : Outer K)
    (hp0 : constantCoeff P=1) (hq0 : constantCoeff Q=1)
    (hp : umarker * derivative (U K) P * liftP (project P) =
      (1-umarker)*P - C A0 * liftP (project P))
    (hq : umarker * derivative (U K) Q * liftP (project Q) =
      (1-umarker)*Q - C A0 * liftP (project Q)) :
    P=Q := by
  apply PowerSeries.ext
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => rw [coeff_zero_eq_constantCoeff_apply,coeff_zero_eq_constantCoeff_apply,hp0,hq0]
    | succ n =>
      have pref : ∀ k≤n, coeff k P=coeff k Q := by
        intro k hk
        exact ih k (by omega)
      have pse (k : ℕ) (hk : k≤n) :
          coeff k (liftP (project P))=coeff k (liftP (project Q)) := by
        rw [coeff_lift_project,coeff_lift_project,pref k hk]
      have pzero : coeff 0 (liftP (project P))=1 := by
        rw [coeff_lift_project,coeff_zero_eq_constantCoeff_apply,hp0,map_one,map_one]
      have qzero : coeff 0 (liftP (project Q))=1 := by
        rw [coeff_lift_project,coeff_zero_eq_constantCoeff_apply,hq0,map_one,map_one]
      have hL : coeff n (derivative (U K) P * liftP (project P)) =
                coeff n (derivative (U K) Q * liftP (project Q)) := by
        have eP := congrArg (fun f : Outer K => coeff n f) hp
        have eQ := congrArg (fun f : Outer K => coeff n f) hq
        change coeff n ((C (X : U K) * derivative (U K) P) * liftP (project P)) =
          coeff n ((1-C (X : U K))*P-C A0*liftP (project P)) at eP
        change coeff n ((C (X : U K) * derivative (U K) Q) * liftP (project Q)) =
          coeff n ((1-C (X : U K))*Q-C A0*liftP (project Q)) at eQ
        have hc : (1:Outer K)-C (X:U K)=C (1-(X:U K)) := by rw [map_sub,map_one]
        rw [mul_assoc,coeff_C_mul,hc,map_sub,coeff_C_mul,coeff_C_mul] at eP eQ
        rw [pref n le_rfl,pse n le_rfl] at eP
        exact mul_left_cancel₀ (PowerSeries.X_ne_zero) (eP.trans eQ.symm)
      rw [coeff_mul,coeff_mul] at hL
      have hmem : (n,0)∈Finset.antidiagonal n := Finset.HasAntidiagonal.mem_antidiagonal.mpr (by simp)
      rw [← Finset.sum_erase_add _ _ hmem,← Finset.sum_erase_add _ _ hmem] at hL
      have herase :
          (∑ p∈(Finset.antidiagonal n).erase (n,0), coeff p.1 (derivative (U K) P) *
              coeff p.2 (liftP (project P))) =
          (∑ p∈(Finset.antidiagonal n).erase (n,0), coeff p.1 (derivative (U K) Q) *
              coeff p.2 (liftP (project Q))) := by
        apply Finset.sum_congr rfl
        intro p hp
        obtain ⟨hne,hm⟩ := Finset.mem_erase.mp hp
        have hs := Finset.HasAntidiagonal.mem_antidiagonal.mp hm
        have hpos : 0<p.2 := by
          by_contra hn
          have h0 : p.2=0 := by omega
          apply hne
          exact Prod.ext (by omega) h0
        rw [coeff_derivative,coeff_derivative,pref (p.1+1) (by omega),pse _ (by omega)]
      rw [herase,add_left_cancel_iff,pzero,qzero,mul_one,mul_one,coeff_derivative,coeff_derivative] at hL
      have hn : ((n:U K)+1)≠0 := by
        intro hz
        have hn0 := congrArg (constantCoeff (R:=K)) hz
        simp only [map_add,map_natCast,map_one,map_zero] at hn0
        exact (Nat.cast_ne_zero.mpr (by omega : n+1≠0) : ((n+1:ℕ):K)≠0) (by simpa using hn0)
      exact mul_right_cancel₀ hn hL
noncomputable def arrivalExp : PowerSeries K :=
  mk (fun n=> (1:K)/(n.factorial:K))
theorem arrivalExp_const : constantCoeff (arrivalExp : PowerSeries K)=1 := by simp [arrivalExp]
theorem arrivalExp_derivative : derivative K (arrivalExp : PowerSeries K)=arrivalExp := by
  apply PowerSeries.ext
  intro n
  rw [coeff_derivative]
  simp only [arrivalExp,coeff_mk,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add_one]
  field_simp

theorem arrivalExp_mul_E : (arrivalExp : PowerSeries K)*E=1 := by
  apply PowerSeries.derivative.ext
  · have hmul : derivative K ((arrivalExp : PowerSeries K)*E) =
        derivative K arrivalExp*E + arrivalExp*derivative K E := by
      change derivativeFun ((arrivalExp : PowerSeries K)*(E:PowerSeries K)) =
        derivativeFun (arrivalExp : PowerSeries K)*E + arrivalExp*derivativeFun (E:PowerSeries K)
      rw [PowerSeries.derivativeFun_mul]
      change (arrivalExp : PowerSeries K) * derivativeFun E + (E : PowerSeries K)*derivativeFun arrivalExp = _
      ring
    rw [hmul,arrivalExp_derivative,derivative_E]
    simp
  · simp [arrivalExp_const,E_initial]

theorem arrivalExp_inv : (arrivalExp : PowerSeries K)⁻¹ = E := by
  apply (PowerSeries.inv_eq_iff_mul_eq_one (ψ:=(arrivalExp : PowerSeries K)) (φ:=(E:PowerSeries K)) (by rw [arrivalExp_const]; exact one_ne_zero)).mpr
  rw [mul_comm]
  exact arrivalExp_mul_E

theorem Bessel_coeff (x : K) (n : ℕ) :
    coeff n (B arrivalExp x) = (-1:K)^n*x^n / (n.factorial : K)^2 := by
  rw [B,coeff_mk,b,arrivalExp_inv,E,coeff_mk]
  ring

noncomputable def BesselJ0 : PowerSeries K := B arrivalExp (1:K)
noncomputable def BesselJ1primitive : PowerSeries K :=
  mk (fun n=>match n with | 0=>0 | k+1 => (-1:K)^k / ((k.factorial:K)*((k+1).factorial:K)))

theorem Bessel_primitive_exact : primitive (BesselJ0 : PowerSeries K)=BesselJ1primitive := by
  apply PowerSeries.ext
  intro n
  cases n with
  | zero => simp [primitive,BesselJ1primitive]
  | succ n =>
    rw [primitive,BesselJ1primitive,coeff_mk,coeff_mk]
    dsimp
    rw [BesselJ0,Bessel_coeff]
    simp only [one_pow,mul_one,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add_one]
    field_simp

theorem Bessel_primitive_derivative :
    derivative K (BesselJ1primitive : PowerSeries K)=BesselJ0 := by
  rw [← Bessel_primitive_exact,derivative_primitive]

noncomputable def overflow (f : PowerSeries K) : PowerSeries K :=
  C (constantCoeff f) + mk (fun n=>coeff (n+1) f)

theorem overflow_coeff_zero (f : PowerSeries K) :
    coeff 0 (overflow f)=coeff 0 f+coeff 1 f := by
  simp [overflow,coeff_zero_eq_constantCoeff_apply]

theorem overflow_coeff_succ (f : PowerSeries K) (n : ℕ) :
    coeff (n+1) (overflow f)=coeff (n+2) f := by
  simp [overflow,Nat.add_assoc]

theorem overflow_mul_X (f : PowerSeries K) :
    X*overflow f=f+(X-1)*C (constantCoeff f) := by
  apply PowerSeries.ext
  intro n
  cases n with
  | zero =>
    rw [coeff_zero_X_mul,map_add,sub_mul,map_sub,coeff_zero_X_mul,one_mul]
    simp [coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    rw [coeff_succ_X_mul,map_add,sub_mul,map_sub,coeff_succ_X_mul,one_mul]
    cases n with
    | zero => rw [overflow_coeff_zero]; simp [coeff_zero_eq_constantCoeff_apply,add_comm]
    | succ n => simp [overflow_coeff_succ,Nat.add_assoc]

theorem unique_inverse_Borel_solution (a : PowerSeries K) (x : K) (ha : constantCoeff a=1) :
    ∃! P : Outer K, constantCoeff P=1 ∧
      umarker * derivative (U K) P * liftP (project P) =
        (1-umarker)*P - C (A a x)*liftP (project P) := by
  refine ⟨G a x ha,⟨G_initial a x ha,G_satisfies_transformed_PDE a x ha⟩,?_⟩
  intro P hP
  exact PDE_unique (A a x) P (G a x ha) hP.1 (G_initial a x ha) hP.2 (G_satisfies_transformed_PDE a x ha)

end ParkingBessel

#print axioms ParkingBessel.inner_coeff_S
#print axioms ParkingBessel.S_shift
#print axioms ParkingBessel.S_project
#print axioms ParkingBessel.S_initial
#print axioms ParkingBessel.A_mul_initial
#print axioms ParkingBessel.E_initial
#print axioms ParkingBessel.derivative_E
#print axioms ParkingBessel.derivative_lift
#print axioms ParkingBessel.H_initial
#print axioms ParkingBessel.H_project
#print axioms ParkingBessel.H_differential
#print axioms ParkingBessel.derivative_primitive
#print axioms ParkingBessel.Z_zero
#print axioms ParkingBessel.Z_derivative
#print axioms ParkingBessel.B_initial
#print axioms ParkingBessel.Z_one
#print axioms ParkingBessel.W_zero
#print axioms ParkingBessel.inverse_Z_W
#print axioms ParkingBessel.W_derivative_product
#print axioms ParkingBessel.G_project
#print axioms ParkingBessel.G_initial
#print axioms ParkingBessel.G_satisfies_transformed_PDE
#print axioms ParkingBessel.PDE_unique
#print axioms ParkingBessel.arrivalExp_inv
#print axioms ParkingBessel.Bessel_coeff
#print axioms ParkingBessel.Bessel_primitive_exact
#print axioms ParkingBessel.Bessel_primitive_derivative
#print axioms ParkingBessel.overflow_coeff_zero
#print axioms ParkingBessel.overflow_coeff_succ
#print axioms ParkingBessel.overflow_mul_X
#print axioms ParkingBessel.unique_inverse_Borel_solution
