import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Data.Fintype.Option

open scoped BigOperators
namespace BilykCND

def CND {X : Type*} (K : X→X→ℝ) : Prop :=
  ∀ (n : ℕ) (x : Fin n→X) (c : Fin n→ℝ), (∑ i,c i)=0 →
    (∑ i,∑ j,c i*c j*K (x i) (x j))≤0

theorem triple_form {X : Type*} (K : X→X→ℝ) (h : CND K)
    (hs : ∀ x y,K x y=K y x) (hd : ∀ x,K x x=0)
    (x y z : X) (a b : ℝ) :
    0≤K x y*a^2+K y z*b^2+(K x y+K y z-K x z)*a*b := by
  have hh := h 3 ![x,y,z] ![a,-a-b,b] (by simp [Fin.sum_univ_succ])
  simp [Fin.sum_univ_succ,hd] at hh
  rw [←hs x y,←hs x z,←hs y z] at hh
  nlinarith only [hh]

theorem quadratic_triangle (a b c : ℝ) (ha : 0≤a) (hb : 0≤b) (hc : 0≤c)
    (h : ∀ s t : ℝ,0≤a*s^2+b*t^2+(a+b-c)*s*t) :
    Real.sqrt c≤Real.sqrt a+Real.sqrt b := by
  have hsa := Real.sq_sqrt ha
  have hsb := Real.sq_sqrt hb
  have hsc := Real.sq_sqrt hc
  have hsn := Real.sqrt_nonneg a
  have htn := Real.sqrt_nonneg b
  have hcn := Real.sqrt_nonneg c
  by_contra! hbad
  have hbad' : a+b+2*Real.sqrt a*Real.sqrt b<c := by
    nlinarith only [hsa,hsb,hsc,mul_pos (sub_pos.mpr hbad) (by linarith : 0<Real.sqrt c+Real.sqrt a+Real.sqrt b)]
  by_cases hza : a=0
  · subst a
    have hh : b<c := by simpa using hbad'
    have hpos : 0<c-b := sub_pos.mpr hh
    have hf := h ((b+1)/(c-b)) 1
    have he : (b-c)*((b+1)/(c-b))=-(b+1) := by field_simp; ring
    simp at hf
    rw [he] at hf
    linarith
  · by_cases hzb : b=0
    · subst b
      have hh : a<c := by simpa using hbad'
      have hpos : 0<c-a := sub_pos.mpr hh
      have hf := h 1 ((a+1)/(c-a))
      have he : (a-c)*((a+1)/(c-a))=-(a+1) := by field_simp; ring
      simp at hf
      rw [he] at hf
      linarith
    · have hpos : 0<Real.sqrt a*Real.sqrt b :=
        mul_pos (Real.sqrt_pos.2 (lt_of_le_of_ne ha (Ne.symm hza)))
          (Real.sqrt_pos.2 (lt_of_le_of_ne hb (Ne.symm hzb)))
      have hf := h (Real.sqrt b) (Real.sqrt a)
      rw [hsb,hsa] at hf
      have hneg := mul_neg_of_neg_of_pos (show a+b-c+2*Real.sqrt a*Real.sqrt b<0 by linarith) hpos
      nlinarith only [hf,hneg,hsa,hsb]

theorem cnd_triangle {X : Type*} (K : X→X→ℝ) (h : CND K)
    (hs : ∀ x y,K x y=K y x) (hd : ∀ x,K x x=0)
    (hn : ∀ x y,0≤K x y) (x y z : X) :
    Real.sqrt (K x z)≤Real.sqrt (K x y)+Real.sqrt (K y z) :=
  quadratic_triangle _ _ _ (hn x y) (hn y z) (hn x z) (triple_form K h hs hd x y z)

theorem scalar_turn (a η t s : ℝ) (ha : 1<a) (hη : 0<η) (hη1 : η<1)
    (ht : 0<t) (hts : t≤s)
    (hcoef : (1+η)^a<a*(1-η)) :
    s^a+((1+η)*t)^a<(s+(1-η)*t)^a := by
  have hs : 0<s := lt_of_lt_of_le ht hts
  let q := t/s
  have hq : 0<q := div_pos ht hs
  have hq1 : q≤1 := (div_le_one (hs)).mpr hts
  have hB := one_add_mul_self_le_rpow_one_add
    (show -1≤(1-η)*q by have hh := mul_nonneg (sub_nonneg.mpr (le_of_lt hη1)) (le_of_lt hq); linarith) (le_of_lt ha)
  have hqpow := Real.rpow_le_self_of_le_one (le_of_lt hq) hq1 (le_of_lt ha)
  have h1 : 1+((1+η)*q)^a<(1+(1-η)*q)^a := by
    rw [Real.mul_rpow (by positivity : 0≤1+η) (le_of_lt hq)]
    have hh := mul_lt_mul_of_pos_right hcoef hq
    have hh' := mul_le_mul_of_nonneg_left hqpow (Real.rpow_nonneg (by positivity : 0≤1+η) a)
    linarith
  have hm := mul_lt_mul_of_pos_left h1 (Real.rpow_pos_of_pos hs a)
  have he1 : s*((1+η)*q)=(1+η)*t := by dsimp [q]; field_simp
  have he2 : s*(1+(1-η)*q)=s+(1-η)*t := by dsimp [q]; field_simp
  rw [mul_add,mul_one,←Real.mul_rpow (le_of_lt hs) (by positivity : 0≤(1+η)*q),he1,
    ←Real.mul_rpow (le_of_lt hs) (by have hh := mul_nonneg (sub_nonneg.mpr (le_of_lt hη1)) (le_of_lt hq); linarith : 0≤1+(1-η)*q),he2] at hm
  exact hm

noncomputable def eta (a : ℝ) : ℝ :=
  min ((a-1)/(4*a)) (min (Real.log ((a+1)/2)/(2*a)) (1/4))

theorem eta_properties (a : ℝ) (ha : 1<a) :
    0<eta a ∧ eta a<1 ∧ (1+eta a)^a<a*(1-eta a) := by
  have hap : 0<a := by linarith
  have hmid : 1<(a+1)/2 := by linarith
  have hlog : 0<Real.log ((a+1)/2) := Real.log_pos hmid
  have hη : 0<eta a := by
    unfold eta
    exact lt_min (div_pos (sub_pos.mpr ha) (by positivity)) (lt_min (div_pos hlog (by positivity)) (by norm_num))
  have hη1 : eta a≤1/4 := (min_le_right _ _).trans (min_le_right _ _)
  have hη2 : eta a≤(a-1)/(4*a) := min_le_left _ _
  have hη3 : eta a≤Real.log ((a+1)/2)/(2*a) := (min_le_right _ _).trans (min_le_left _ _)
  have hleft := (le_div_iff₀ (by positivity : 0<4*a)).mp hη2
  have hright := (le_div_iff₀ (by positivity : 0<2*a)).mp hη3
  have hlogbound := Real.log_le_sub_one_of_pos (by positivity : 0<1+eta a)
  have he : a*Real.log (1+eta a)≤Real.log ((a+1)/2) := by
    have hh := mul_le_mul_of_nonneg_left hlogbound (le_of_lt hap)
    nlinarith
  have hpow : (1+eta a)^a≤(a+1)/2 := by
    rw [Real.rpow_def_of_pos (by positivity)]
    rw [←Real.exp_log (by positivity : 0<(a+1)/2)]
    apply Real.exp_le_exp.mpr
    linarith
  refine ⟨hη,by linarith,?_⟩
  nlinarith only [hpow,hleft,ha]

section NormGeometry
variable {X E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The source's varying projected Lp norms, with the precise uniform
comparison and base-point Lipschitz estimates used by the Ramsey argument. -/
structure NormFamily (pos : X→E) where
  N : X→E→ℝ
  c : ℝ
  C : ℝ
  K : ℝ
  c_pos : 0<c
  C_pos : 0<C
  K_nonneg : 0≤K
  lower : ∀ x v,c*‖v‖≤N x v
  upper : ∀ x v,N x v≤C*‖v‖
  triangle : ∀ x u v,N x (u+v)≤N x u+N x v
  hom : ∀ x (t : ℝ),0≤t → ∀ v,N x (t•v)=t*N x v
  variation : ∀ x y v,|N x v-N y v|≤K*‖pos x-pos y‖*‖v‖

theorem normfamily_nonneg {pos : X→E} (F : NormFamily pos) (x : X) (v : E) :
    0≤F.N x v := (mul_nonneg (le_of_lt F.c_pos) (norm_nonneg _)).trans (F.lower x v)

theorem normfamily_zero {pos : X→E} (F : NormFamily pos) (x : X) :
    F.N x 0=0 := by
  have h := F.upper x 0
  simp at h
  exact le_antisymm h (normfamily_nonneg F x 0)

noncomputable def pairKernel {pos : X→E} (F : NormFamily pos) (a : ℝ) (x y : X) : ℝ :=
  (F.N y (pos y-pos x))^(2*a)

noncomputable def normDistance {pos : X→E} (F : NormFamily pos) (a : ℝ) (x y : X) : ℝ :=
  (F.N y (pos y-pos x))^a

theorem sqrt_pairKernel {pos : X→E} (F : NormFamily pos) (a : ℝ) (x y : X) :
    Real.sqrt (pairKernel F a x y)=normDistance F a x y := by
  unfold pairKernel normDistance
  rw [Real.sqrt_eq_rpow,←Real.rpow_mul (normfamily_nonneg F y _)]
  congr 1
  ring

theorem normDistance_triangle {pos : X→E} (F : NormFamily pos) (a : ℝ) (ha : 0<a)
    (h : CND (pairKernel F a)) (hs : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (x y z : X) :
    normDistance F a x z≤normDistance F a x y+normDistance F a y z := by
  have hdiag : ∀ x,pairKernel F a x x=0 := by
    intro x
    unfold pairKernel
    rw [sub_self,normfamily_zero]
    exact Real.zero_rpow (by linarith : 2*a≠0)
  have hn : ∀ x y,0≤pairKernel F a x y :=
    fun x y=>Real.rpow_nonneg (normfamily_nonneg F y _) _
  have hh := cnd_triangle (pairKernel F a) h hs hdiag hn x y z
  simpa only [sqrt_pairKernel] using hh

theorem aligned_norm_bounds {pos : X→E} (F : NormFamily pos)
    (η t s : ℝ) (hη : 0<η) (_hη1 : η<1)
    (ht : 0<t) (hs : 0<s) (u v : E) (hu : ‖u‖=1) (hv : ‖v‖=1)
    (x y z : X) (hxy : pos y-pos x=t•u) (hyz : pos z-pos y=s•v)
    (hclose : F.C*‖u-v‖≤η*F.c/2)
    (hbase : F.K*‖pos y-pos z‖≤η*F.c/2) :
    (s+(1-η)*t)*F.N z v≤F.N z (pos z-pos x) ∧
      F.N y (pos y-pos x)≤t*(1+η)*F.N z v ∧
      F.N z (pos z-pos y)=s*F.N z v := by
  have hc : F.c≤F.N z v := by simpa [hv] using F.lower z v
  have hsum : pos z-pos x=t•u+s•v := by
    rw [←hxy,←hyz]
    abel
  have he : (t+s)•v = (pos z-pos x)+t•(v-u) := by
    rw [hsum,add_smul,smul_sub]
    abel
  have htri := F.triangle z (pos z-pos x) (t•(v-u))
  rw [←he,F.hom z (t+s) (by linarith) v,F.hom z t (le_of_lt ht) (v-u)] at htri
  have hdiff := F.upper z (v-u)
  rw [norm_sub_rev] at hdiff
  have hh : F.N z (v-u)≤η*F.N z v := by
    have hE := mul_le_mul_of_nonneg_left hc (le_of_lt hη)
    nlinarith [mul_nonneg (le_of_lt hη) (le_of_lt F.c_pos)]
  have hmul := mul_le_mul_of_nonneg_left hh (le_of_lt ht)
  have h1 : (s+(1-η)*t)*F.N z v≤F.N z (pos z-pos x) := by nlinarith only [htri,hmul]
  have hvar := (abs_le.mp (F.variation y z u)).2
  rw [hu,mul_one] at hvar
  have htri' := F.triangle z v (u-v)
  rw [add_sub_cancel] at htri'
  have hup := F.upper z (u-v)
  have hh' : F.N y u≤(1+η)*F.N z v := by
    have hE := mul_le_mul_of_nonneg_left hc (le_of_lt hη)
    nlinarith only [hvar,htri',hup,hbase,hclose,hE]
  refine ⟨h1,?_,?_⟩
  · rw [hxy,F.hom y t (le_of_lt ht)]
    have hh'' := mul_le_mul_of_nonneg_left hh' (le_of_lt ht)
    nlinarith only [hh'']
  · rw [hyz,F.hom z s (le_of_lt hs)]

theorem no_aligned_turn {pos : X→E} (F : NormFamily pos) (a : ℝ) (ha : 1<a)
    (h : CND (pairKernel F a)) (hsym : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (η t s : ℝ) (hη : 0<η) (hη1 : η<1) (hcoef : (1+η)^a<a*(1-η))
    (ht : 0<t) (hts : t≤s) (u v : E) (hu : ‖u‖=1) (hv : ‖v‖=1)
    (x y z : X) (hxy : pos y-pos x=t•u) (hyz : pos z-pos y=s•v)
    (hclose : F.C*‖u-v‖≤η*F.c/2)
    (hbase : F.K*‖pos y-pos z‖≤η*F.c/2) : False := by
  have hs : 0<s := lt_of_lt_of_le ht hts
  obtain ⟨h1,h2,h3⟩ := aligned_norm_bounds F η t s hη hη1 ht hs u v hu hv x y z hxy hyz hclose hbase
  have hnv : 0<F.N z v := F.c_pos.trans_le (by simpa [hv] using F.lower z v)
  have hscalar := scalar_turn a η t s ha hη hη1 ht hts hcoef
  have hstrict := mul_lt_mul_of_pos_right hscalar (Real.rpow_pos_of_pos hnv a)
  have hpos : 0≤s+(1-η)*t := by
    have hh := mul_nonneg (sub_nonneg.mpr (le_of_lt hη1)) (le_of_lt ht)
    linarith
  rw [add_mul,←Real.mul_rpow (le_of_lt hs) (le_of_lt hnv),
    ←Real.mul_rpow (by positivity : 0≤(1+η)*t) (le_of_lt hnv),
    ←Real.mul_rpow hpos (le_of_lt hnv)] at hstrict
  have hA := Real.rpow_le_rpow (mul_nonneg hpos (le_of_lt hnv)) h1 (by linarith : 0≤a)
  have hB := Real.rpow_le_rpow (normfamily_nonneg F y _) h2 (by linarith : 0≤a)
  have htri := normDistance_triangle F a (by linarith) h hsym x y z
  unfold normDistance at htri
  rw [h3] at htri
  rw [show t*(1+η)*F.N z v=(1+η)*t*F.N z v by ring] at hB
  linarith

/-- The source's explicit η and directional/diameter tolerances. -/
noncomputable def epsilon {pos : X→E} (F : NormFamily pos) (a : ℝ) : ℝ :=
  eta a*F.c/(2*F.C)

noncomputable def diameter {pos : X→E} (F : NormFamily pos) (a : ℝ) : ℝ :=
  eta a*F.c/(2*max F.K 1)

theorem epsilon_pos {pos : X→E} (F : NormFamily pos) (a : ℝ) (ha : 1<a) : 0<epsilon F a := by
  unfold epsilon
  exact div_pos (mul_pos (eta_properties a ha).1 F.c_pos) (by have := F.C_pos; positivity)

theorem diameter_pos {pos : X→E} (F : NormFamily pos) (a : ℝ) (ha : 1<a) : 0<diameter F a := by
  unfold diameter
  exact div_pos (mul_pos (eta_properties a ha).1 F.c_pos) (by have hh := le_max_right F.K (1:ℝ); positivity)

theorem no_aligned_turn_explicit {pos : X→E} (F : NormFamily pos) (a : ℝ) (ha : 1<a)
    (h : CND (pairKernel F a)) (hsym : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (t s : ℝ) (ht : 0<t) (hts : t≤s) (u v : E) (hu : ‖u‖=1) (hv : ‖v‖=1)
    (x y z : X) (hxy : pos y-pos x=t•u) (hyz : pos z-pos y=s•v)
    (hclose : ‖u-v‖≤epsilon F a)
    (hbase : ‖pos y-pos z‖≤diameter F a) : False := by
  obtain ⟨hη,hη1,hcoef⟩ := eta_properties a ha
  apply no_aligned_turn F a ha h hsym (eta a) t s hη hη1 hcoef ht hts u v hu hv x y z hxy hyz
  · have hh := mul_le_mul_of_nonneg_left hclose (le_of_lt F.C_pos)
    unfold epsilon at hh
    have he : F.C*(eta a*F.c/(2*F.C))=eta a*F.c/2 := by
      have := F.C_pos
      field_simp
    rwa [he] at hh
  · have hh := mul_le_mul_of_nonneg_left hbase (F.K_nonneg)
    have hh' : F.K*diameter F a≤max F.K 1*diameter F a :=
      mul_le_mul_of_nonneg_right (le_max_left _ _) (le_of_lt (diameter_pos F a ha))
    have he : max F.K 1*diameter F a=eta a*F.c/2 := by
      unfold diameter
      have hm : 0<max F.K (1:ℝ) := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
      field_simp
    exact hh.trans (hh'.trans_eq he)

theorem coherent_triple_impossible {pos : X→E} (F : NormFamily pos) (a : ℝ) (ha : 1<a)
    (h : CND (pairKernel F a)) (hsym : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (t s : ℝ) (ht : 0<t) (hs : 0<s) (u v : E) (hu : ‖u‖=1) (hv : ‖v‖=1)
    (x y z : X) (hxy : pos y-pos x=t•u) (hyz : pos z-pos y=s•v)
    (hclose : ‖u-v‖≤epsilon F a)
    (hbase1 : ‖pos x-pos y‖≤diameter F a) (hbase2 : ‖pos y-pos z‖≤diameter F a) : False := by
  by_cases hts : t≤s
  · exact no_aligned_turn_explicit F a ha h hsym t s ht hts u v hu hv x y z hxy hyz hclose hbase2
  · have hzy : pos y-pos z=s•(-v) := by
      rw [smul_neg,←hyz]
      abel
    have hyx : pos x-pos y=t•(-u) := by
      rw [smul_neg,←hxy]
      abel
    have hclose' : ‖(-v)-(-u)‖≤epsilon F a := by
      rwa [show (-v)-(-u)=u-v by abel]
    exact no_aligned_turn_explicit F a ha h hsym s t hs (le_of_not_ge hts)
      (-v) (-u) (by simpa using hv) (by simpa using hu) z y x hzy hyx hclose'
      (by rwa [norm_sub_rev])

end NormGeometry
def ramseyBound : ℕ→ℕ
  | 0 => 1
  | n+1 => 1+(n+1)*ramseyBound n

section Ramsey
variable {V I : Type*} [LinearOrder V] [DecidableEq I]

/-- Elementary multicolor triangle Ramsey theorem, with the stronger
recursive bound 1 + q times the previous bound. -/
theorem no_mono_triangle_bound (col : V→V→I) (S : Finset V) (D : Finset I)
    (hcol : ∀ u∈S,∀ v∈S,u<v → col u v∈D)
    (htri : ∀ u∈S,∀ v∈S,∀ w∈S,u<v → v<w → col u v=col v w → col u w≠col u v) :
    S.card≤ramseyBound D.card := by
  classical
  induction D using Finset.strongInductionOn generalizing S with
  | _ D ih =>
    by_cases hS : S.Nonempty
    · let x := S.min' hS
      have hx : x∈S := Finset.min'_mem _ _
      let T := S.erase x
      have hxlt : ∀ y∈T,x<y := by
        intro y hy
        exact lt_of_le_of_ne (Finset.min'_le _ _ (Finset.mem_erase.mp hy).2)
          (Ne.symm (Finset.mem_erase.mp hy).1)
      have hmaps : ∀ y∈T,col x y∈D := fun y hy=>hcol x hx y (Finset.mem_erase.mp hy).2 (hxlt y hy)
      have hcount : T.card=∑ d∈D,(T.filter fun y=>col x y=d).card :=
        Finset.card_eq_sum_card_fiberwise hmaps
      by_cases hd : D.card=0
      · have hT : T.card=0 := by simpa [Finset.card_eq_zero.mp hd] using hcount
        have hh := Finset.card_erase_of_mem hx
        change T.card=S.card-1 at hh
        rw [hd]
        simp [ramseyBound]
        omega
      · obtain ⟨n,hn⟩ : ∃ n,D.card=n+1 := ⟨D.card-1,by omega⟩
        have hbound : ∀ d∈D,(T.filter fun y=>col x y=d).card≤ramseyBound n := by
          intro d hd
          let U := T.filter fun y=>col x y=d
          have hUD : ∀ y∈U,∀ z∈U,y<z → col y z∈D.erase d := by
            intro y hy z hz hyz
            obtain ⟨hyT,hyc⟩ := Finset.mem_filter.mp hy
            obtain ⟨hzT,hzc⟩ := Finset.mem_filter.mp hz
            have hyS := (Finset.mem_erase.mp hyT).2
            have hzS := (Finset.mem_erase.mp hzT).2
            refine Finset.mem_erase.mpr ⟨?_,hcol y hyS z hzS hyz⟩
            intro he
            exact htri x hx y hyS z hzS (hxlt y hyT) hyz (hyc.trans he.symm) (hzc.trans hyc.symm)
          have hUtri : ∀ u∈U,∀ v∈U,∀ w∈U,u<v → v<w →
              col u v=col v w → col u w≠col u v := by
            intro u hu v hv w hw huv hvw he
            exact htri u (Finset.mem_erase.mp (Finset.mem_filter.mp hu).1).2
              v (Finset.mem_erase.mp (Finset.mem_filter.mp hv).1).2
              w (Finset.mem_erase.mp (Finset.mem_filter.mp hw).1).2 huv hvw he
          have hh := ih (D.erase d) (Finset.erase_ssubset hd) U hUD hUtri
          rw [Finset.card_erase_of_mem hd,hn,Nat.add_sub_cancel] at hh
          exact hh
        have hsum : (∑ d∈D,(T.filter fun y=>col x y=d).card)≤D.card*ramseyBound n := by
          calc
            _ ≤ ∑ d∈D,ramseyBound n := Finset.sum_le_sum hbound
            _ = _ := by simp
        have hh := Finset.card_erase_of_mem hx
        change T.card=S.card-1 at hh
        rw [←hcount,hn] at hsum
        rw [hn,ramseyBound]
        omega
    · simp [Finset.not_nonempty_iff_eq_empty.mp hS]

theorem ramseyBound_le (q : ℕ) (hq : 2≤q) (n : ℕ) (hn : n≤q) :
    ramseyBound n≤q^(2*n+1) := by
  induction n with
  | zero => simp [ramseyBound]; omega
  | succ n ih =>
    have h1 := ih (by omega)
    have h2 : (n+1)*ramseyBound n≤q*q^(2*n+1) :=
      Nat.mul_le_mul hn h1
    have hqpow : 1≤q^(2*n+1) := Nat.one_le_iff_ne_zero.mpr (pow_ne_zero _ (by omega))
    rw [ramseyBound,show 2*(n+1)+1=(2*n+1)+2 by omega,pow_add,pow_two]
    nlinarith [Nat.mul_le_mul_right (q^(2*n+1)) hq]

end Ramsey
section ColoredGeometry
variable {X E I J : Type*} [LinearOrder X] [NormedAddCommGroup E] [NormedSpace ℝ E]
    [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]

noncomputable def direction (pos : X→E) (x y : X) : E :=
  (‖pos y-pos x‖⁻¹ : ℝ) • (pos y-pos x)

omit [LinearOrder X] in
theorem direction_unit (pos : X→E) (hinj : Function.Injective pos) {x y : X} (h : x≠y) :
    ‖direction pos x y‖=1 := by
  have hn : 0<‖pos y-pos x‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (fun he=>h (hinj he.symm)))
  unfold direction
  rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hn),inv_mul_cancel₀ (ne_of_gt hn)]

omit [LinearOrder X] in
theorem direction_reconstruct (pos : X→E) (hinj : Function.Injective pos) {x y : X} (h : x≠y) :
    ‖pos y-pos x‖ • direction pos x y=pos y-pos x := by
  have hn : 0<‖pos y-pos x‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (fun he=>h (hinj he.symm)))
  unfold direction
  rw [smul_smul,mul_inv_cancel₀ (ne_of_gt hn),one_smul]

theorem colored_support_bound {pos : X→E} (hinj : Function.Injective pos)
    (F : NormFamily pos) (a : ℝ) (ha : 1<a)
    (h : CND (pairKernel F a)) (hsym : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (cell : X→I) (dcell : E→J)
    (hcell : ∀ x y,cell x=cell y → ‖pos x-pos y‖≤diameter F a)
    (hdcell : ∀ u v,‖u‖=1 → ‖v‖=1 → dcell u=dcell v → ‖u-v‖≤epsilon F a)
    (S : Finset X) :
    S.card≤Fintype.card I*ramseyBound (Fintype.card J) := by
  classical
  let color := fun x y=>dcell (direction pos x y)
  have hbucket : ∀ i : I,(S.filter fun x=>cell x=i).card≤ramseyBound (Fintype.card J) := by
    intro i
    let T := S.filter fun x=>cell x=i
    have htri : ∀ x∈T,∀ y∈T,∀ z∈T,x<y → y<z → color x y=color y z → color x z≠color x y := by
      intro x hx y hy z hz hxy hyz hcol _
      have hxy' : x≠y := ne_of_lt hxy
      have hyz' : y≠z := ne_of_lt hyz
      have hcx : cell x=i := (Finset.mem_filter.mp hx).2
      have hcy : cell y=i := (Finset.mem_filter.mp hy).2
      have hcz : cell z=i := (Finset.mem_filter.mp hz).2
      have hu := direction_unit pos hinj hxy'
      have hv := direction_unit pos hinj hyz'
      have ht : 0<‖pos y-pos x‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (fun h=>hxy' (hinj h.symm)))
      have hs : 0<‖pos z-pos y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (fun h=>hyz' (hinj h.symm)))
      exact coherent_triple_impossible F a ha h hsym _ _ ht hs _ _ hu hv x y z
        (direction_reconstruct pos hinj hxy').symm (direction_reconstruct pos hinj hyz').symm
        (hdcell _ _ hu hv hcol) (hcell x y (hcx.trans hcy.symm)) (hcell y z (hcy.trans hcz.symm))
    have hh := no_mono_triangle_bound color T (Finset.univ : Finset J)
      (fun _ _ _ _ _=>Finset.mem_univ _) htri
    simpa [T] using hh
  have hsum : S.card=∑ i : I,(S.filter fun x=>cell x=i).card :=
    Finset.card_eq_sum_card_fiberwise (fun _ _=>Finset.mem_univ _)
  rw [hsum]
  calc
    _≤∑ i : I,ramseyBound (Fintype.card J) := Finset.sum_le_sum (fun i _=>hbucket i)
    _=_ := by simp

theorem support_finite_of_coloring {pos : X→E} (hinj : Function.Injective pos)
    (F : NormFamily pos) (a : ℝ) (ha : 1<a)
    (h : CND (pairKernel F a)) (hsym : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (cell : X→I) (dcell : E→J)
    (hcell : ∀ x y,cell x=cell y → ‖pos x-pos y‖≤diameter F a)
    (hdcell : ∀ u v,‖u‖=1 → ‖v‖=1 → dcell u=dcell v → ‖u-v‖≤epsilon F a) :
    Finite X := by
  by_contra hn
  haveI : Infinite X := not_finite_iff_infinite.mp hn
  obtain ⟨S,hS⟩ := Infinite.exists_subset_card_eq X (Fintype.card I*ramseyBound (Fintype.card J)+1)
  have hh := colored_support_bound hinj F a ha h hsym cell dcell hcell hdcell S
  omega

end ColoredGeometry
section Compact
variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [NormedSpace ℝ E] in
theorem finite_cell_assignment (S : Set E) (hS : TotallyBounded S) (δ : ℝ) (hδ : 0<δ) :
    ∃ T : Finset E, ∃ col : E→Option {v : E // v∈T},
      ∀ x∈S,∀ y∈S,col x=col y → ‖x-y‖≤δ := by
  classical
  obtain ⟨T,hT,hcover⟩ := Metric.totallyBounded_iff.mp hS (δ/2) (by positivity)
  let F := hT.toFinset
  have hchoose : ∀ x∈S,∃ c : {v : E // v∈F}, dist x c.val<δ/2 := by
    intro x hx
    have hh := hcover hx
    simp only [Set.mem_iUnion,Metric.mem_ball] at hh
    obtain ⟨c,hc,hd⟩ := hh
    exact ⟨⟨c,by simpa [F] using hc⟩,hd⟩
  let col : E→Option {v : E // v∈F} := fun x=>if hx : x∈S then some (Classical.choose (hchoose x hx)) else none
  refine ⟨F,col,?_⟩
  intro x hx y hy he
  have hxe := Classical.choose_spec (hchoose x hx)
  have hye := Classical.choose_spec (hchoose y hy)
  have hc : Classical.choose (hchoose x hx)=Classical.choose (hchoose y hy) := by
    simpa [col,hx,hy] using he
  rw [←hc] at hye
  rw [←dist_eq_norm]
  have hh := dist_triangle x (Classical.choose (hchoose x hx)).val y
  rw [dist_comm (Classical.choose (hchoose x hx)).val y] at hh
  linarith

theorem support_finite_totally_bounded {pos : X→E} (hinj : Function.Injective pos)
    (F : NormFamily pos) (a : ℝ) (ha : 1<a)
    (h : CND (pairKernel F a)) (hsym : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (hS : TotallyBounded (Set.range pos))
    (hDir : TotallyBounded {v : E | ‖v‖=1}) : Finite X := by
  classical
  letI : LinearOrder X := linearOrderOfSTO (WellOrderingRel : X→X→Prop)
  obtain ⟨T,col,hcol⟩ := finite_cell_assignment (Set.range pos) hS (diameter F a) (diameter_pos F a ha)
  obtain ⟨U,dcol,hdcol⟩ := finite_cell_assignment {v : E | ‖v‖=1} hDir (epsilon F a) (epsilon_pos F a ha)
  exact support_finite_of_coloring hinj F a ha h hsym (fun x=>col (pos x)) dcol
    (fun x y he=>hcol (pos x) ⟨x,rfl⟩ (pos y) ⟨y,rfl⟩ he)
    (fun u v hu hv he=>hdcol u hu v hv he)

/-- A genuinely finite-support theorem on bounded subsets of a proper
real normed space, conditional on the exact source CND and norm estimates. -/
theorem support_finite_bounded [ProperSpace E] {pos : X→E} (hinj : Function.Injective pos)
    (F : NormFamily pos) (a : ℝ) (ha : 1<a)
    (h : CND (pairKernel F a)) (hsym : ∀ x y,pairKernel F a x y=pairKernel F a y x)
    (R : ℝ) (hb : ∀ x,‖pos x‖≤R) : Finite X := by
  apply support_finite_totally_bounded hinj F a ha h hsym
  · apply (isCompact_closedBall (0:E) R).totallyBounded.subset
    rintro y ⟨x,rfl⟩
    simpa [Metric.mem_closedBall,dist_zero_right] using hb x
  · apply (isCompact_sphere (0:E) 1).totallyBounded.subset
    intro v hv
    simpa [Metric.mem_sphere,dist_zero_right] using hv

end Compact
end BilykCND

#print axioms BilykCND.triple_form
#print axioms BilykCND.quadratic_triangle
#print axioms BilykCND.cnd_triangle
#print axioms BilykCND.scalar_turn
#print axioms BilykCND.eta_properties
#print axioms BilykCND.normfamily_nonneg
#print axioms BilykCND.normfamily_zero
#print axioms BilykCND.sqrt_pairKernel
#print axioms BilykCND.normDistance_triangle
#print axioms BilykCND.aligned_norm_bounds
#print axioms BilykCND.no_aligned_turn
#print axioms BilykCND.epsilon_pos
#print axioms BilykCND.diameter_pos
#print axioms BilykCND.no_aligned_turn_explicit
#print axioms BilykCND.coherent_triple_impossible
#print axioms BilykCND.no_mono_triangle_bound
#print axioms BilykCND.ramseyBound_le
#print axioms BilykCND.direction_unit
#print axioms BilykCND.direction_reconstruct
#print axioms BilykCND.colored_support_bound
#print axioms BilykCND.support_finite_of_coloring
#print axioms BilykCND.finite_cell_assignment
#print axioms BilykCND.support_finite_totally_bounded
#print axioms BilykCND.support_finite_bounded
