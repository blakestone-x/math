import GeneralizedVolume
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.GroupTheory.QuotientGroup.Basic
namespace Orthotope

def positiveRatUnits : Subgroup ℚˣ where
  carrier := {q | 0<(q:ℚ)}
  one_mem' := by simp
  mul_mem' := by
    intro a b ha hb
    change 0<(a:ℚ) at ha
    change 0<(b:ℚ) at hb
    change 0<(a:ℚ)*(b:ℚ)
    exact mul_pos ha hb
  inv_mem' := by
    intro a ha
    change 0<((a⁻¹:ℚˣ):ℚ)
    rw [Units.val_inv_eq_inv_val]
    exact inv_pos.mpr ha

abbrev PositiveRat := positiveRatUnits

def ratVal (a : PositiveRat) : ℚ := (a.val:ℚ)

theorem ratVal_pos (a : PositiveRat) : 0<ratVal a := a.property

theorem ratVal_mul (a b : PositiveRat) : ratVal (a*b)=ratVal a*ratVal b := rfl

theorem ratVal_pow (a : PositiveRat) (D : ℕ) : ratVal (a^D)=(ratVal a)^D := by
  unfold ratVal
  simp

noncomputable def rootReal (D : ℕ) (q : PositiveRat) : ℝ :=
  ((ratVal q:ℚ):ℝ)^(1/(D:ℝ))

theorem rootReal_pos (D : ℕ) (q : PositiveRat) : 0<rootReal D q :=
  Real.rpow_pos_of_pos (by exact_mod_cast ratVal_pos q) _

noncomputable def rootUnit (D : ℕ) (q : PositiveRat) : ℝˣ :=
  Units.mk0 (rootReal D q) (rootReal_pos D q).ne'

noncomputable def rootHom (D : ℕ) : PositiveRat →* ℝˣ where
  toFun := rootUnit D
  map_one' := by
    apply Units.ext
    change rootReal D 1=1
    simp [rootReal,ratVal]
  map_mul' := by
    intro a b
    apply Units.ext
    change rootReal D (a*b)=rootReal D a*rootReal D b
    unfold rootReal
    rw [ratVal_mul,Rat.cast_mul,Real.mul_rpow (by exact_mod_cast (ratVal_pos a).le) (by exact_mod_cast (ratVal_pos b).le)]

theorem rootReal_pow (D : ℕ) (hD : 0<D) (q : PositiveRat) :
    (rootReal D q)^D=(ratVal q:ℚ) := by
  unfold rootReal
  rw [←Real.rpow_natCast,←Real.rpow_mul (by exact_mod_cast (ratVal_pos q).le)]
  have hne : (D:ℝ)≠0 := by positivity
  rw [one_div_mul_cancel hne,Real.rpow_one]

theorem rootReal_of_pow (D : ℕ) (hD : 0<D) (q : PositiveRat) :
    rootReal D (q^D)=(ratVal q:ℚ) := by
  unfold rootReal
  rw [ratVal_pow,Rat.cast_pow,←Real.rpow_natCast,←Real.rpow_mul (by exact_mod_cast (ratVal_pos q).le)]
  have hne : (D:ℝ)≠0 := by positivity
  rw [mul_one_div_cancel hne,Real.rpow_one]

noncomputable def radicalHom (D : ℕ) : PositiveRat →* RealLineClass :=
  lineClass.comp (rootHom D)

def powerSubgroup (D : ℕ) : Subgroup PositiveRat := (powMonoidHom D).range

theorem radical_kernel (D : ℕ) (hD : 0<D) : (radicalHom D).ker=powerSubgroup D := by
  ext a
  constructor
  · intro ha
    have h1 : lineClass (rootUnit D a)=lineClass 1 := by simpa [radicalHom,rootHom] using ha
    obtain ⟨q,hq⟩:=(lineClass_eq_iff _ _).mp h1
    have hq' : rootReal D a=(q:ℚ) := by simpa [rootUnit] using hq
    have hqp : 0<(q:ℚ) := by
      have hh:=rootReal_pos D a
      rw [hq'] at hh
      exact_mod_cast hh
    let b : PositiveRat:=⟨q,hqp⟩
    refine MonoidHom.mem_range.mpr ⟨b,?_⟩
    change b^D=a
    apply Subtype.ext
    apply Units.ext
    have h := rootReal_pow D hD a
    rw [hq'] at h
    have h' : (q:ℚ)^D=ratVal a := by exact_mod_cast h
    change ratVal (b^D)=ratVal a
    rw [ratVal_pow]
    exact h'
  · intro ha
    obtain ⟨b,hb⟩:=MonoidHom.mem_range.mp ha
    change b^D=a at hb
    subst a
    change radicalHom D (b^D)=1
    have he : lineClass (rootUnit D (b^D))=lineClass 1 :=
      (lineClass_eq_iff _ _).mpr ⟨b.val,by
        change rootReal D (b^D)=((b.val:ℚˣ):ℚ)*(1:ℝˣ)
        simp only [Units.val_one,mul_one]
        exact rootReal_of_pow D hD b⟩
    simpa [radicalHom,rootHom] using he

abbrev RadicalQuotient (D : ℕ) := PositiveRat ⧸ powerSubgroup D

noncomputable def radicalInject (D : ℕ) (hD : 0<D) : RadicalQuotient D →* RealLineClass :=
  QuotientGroup.lift (powerSubgroup D) (radicalHom D) (by rw [radical_kernel D hD])

theorem radicalInject_apply (D : ℕ) (hD : 0<D) (a : PositiveRat) :
    radicalInject D hD (a:RadicalQuotient D)=lineClass (rootUnit D a) := by
  rw [radicalInject,QuotientGroup.lift_mk]
  rfl

theorem radicalInject_injective (D : ℕ) (hD : 0<D) : Function.Injective (radicalInject D hD) := by
  intro x y he
  obtain ⟨a,rfl⟩:=QuotientGroup.mk_surjective x
  obtain ⟨b,rfl⟩:=QuotientGroup.mk_surjective y
  have he' : radicalHom D a=radicalHom D b := by
    rw [radicalInject_apply,radicalInject_apply] at he
    exact he
  have hker : a/b∈(radicalHom D).ker := by
    change radicalHom D (a/b)=1
    rw [map_div,he',div_self']
  rw [radical_kernel D hD] at hker
  exact QuotientGroup.eq_iff_div_mem.mpr hker

end Orthotope
#print axioms Orthotope.positiveRatUnits
#print axioms Orthotope.PositiveRat
#print axioms Orthotope.ratVal
#print axioms Orthotope.ratVal_pos
#print axioms Orthotope.ratVal_mul
#print axioms Orthotope.ratVal_pow
#print axioms Orthotope.rootReal
#print axioms Orthotope.rootReal_pos
#print axioms Orthotope.rootUnit
#print axioms Orthotope.rootHom
#print axioms Orthotope.rootReal_pow
#print axioms Orthotope.rootReal_of_pow
#print axioms Orthotope.radicalHom
#print axioms Orthotope.powerSubgroup
#print axioms Orthotope.radical_kernel
#print axioms Orthotope.RadicalQuotient
#print axioms Orthotope.radicalInject
#print axioms Orthotope.radicalInject_apply
#print axioms Orthotope.radicalInject_injective
