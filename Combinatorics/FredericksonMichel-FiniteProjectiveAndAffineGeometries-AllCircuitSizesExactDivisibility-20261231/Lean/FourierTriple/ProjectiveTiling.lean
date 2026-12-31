import ProjectiveGlue
import Mathlib.GroupTheory.QuotientGroup.Basic
open scoped BigOperators
noncomputable section
namespace ProjectiveTiling
variable {F K : Type*} [Field F] [Field K] [Algebra K F] [Fintype F] [Fintype K]
def scalarSubgroup (K F : Type*) [Field K] [Field F] [Algebra K F] : Subgroup Fˣ :=
  (Units.map (algebraMap K F).toMonoidHom).range

abbrev ProjectivePoint (K F : Type*) [Field K] [Field F] [Algebra K F] :=
  Fˣ ⧸ scalarSubgroup K F

def point (x:Fˣ) : ProjectivePoint K F := QuotientGroup.mk' (scalarSubgroup K F) x

omit [Fintype K] in
theorem point_eq_iff (x y : Fˣ) :
    point (K:=K) x = point (K:=K) y ↔
    ∃ a:Kˣ, (x:F) = (a:K) • (y:F) := by
  change ((x:Fˣ ⧸ scalarSubgroup K F)=(y:Fˣ ⧸ scalarSubgroup K F)) ↔ _
  rw [QuotientGroup.eq_iff_div_mem]
  constructor
  · rintro ⟨a,ha⟩
    refine ⟨a,?_⟩
    have h := congrArg Units.val ha
    have h' : algebraMap K F (a:K)=(x:F)/(y:F) := by simpa using h
    rw [Algebra.smul_def,h',div_mul_cancel₀ _ y.ne_zero]
  · rintro ⟨a,ha⟩
    refine ⟨a,Units.ext ?_⟩
    have h : algebraMap K F (a:K)=(x:F)/(y:F) := by
      rw [ha,Algebra.smul_def,mul_div_cancel_right₀ _ y.ne_zero]
    simpa using h
#print axioms point_eq_iff

theorem point_card : Nat.card (ProjectivePoint K F) =
    (Fintype.card F-1)/(Fintype.card K-1) := by
  classical
  let e : Kˣ ≃ scalarSubgroup K F := Equiv.ofBijective
    (fun a => ⟨Units.map (algebraMap K F).toMonoidHom a, a,rfl⟩) (by
      constructor
      · intro a b h
        apply Units.ext
        exact (algebraMap K F).injective (congrArg (fun x : scalarSubgroup K F => ((x:Fˣ):F)) h)
      · rintro ⟨u,a,ha⟩
        exact ⟨a,Subtype.ext ha⟩)
  have h := (scalarSubgroup K F).card_eq_card_quotient_mul_card_subgroup
  rw [←Nat.card_congr e, Nat.card_eq_fintype_card (α:=Fˣ),Nat.card_eq_fintype_card (α:=Kˣ),
    Fintype.card_units,Fintype.card_units] at h
  change _=Nat.card (ProjectivePoint K F)*(Fintype.card K-1) at h
  have hp : 0<Fintype.card K-1 := by have := Fintype.one_lt_card (α:=K); omega
  rw [h,Nat.mul_div_cancel _ hp]
#print axioms point_card

omit [Fintype F] [Fintype K] in
theorem shifted_relation {ι:Type*} [Fintype ι] (h:Fˣ) (v:ι→F) (a:ι→K) :
    (∑ i,a i • ((h:F)*v i))=0 ↔ ∑ i,a i • v i=0 := by
  simp_rw [Algebra.smul_def]
  have he : (∑ i,algebraMap K F (a i)*((h:F)*v i)) =
      (h:F)*(∑ i,algebraMap K F (a i)*v i) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [he,mul_eq_zero]
  simp [h.ne_zero]
#print axioms shifted_relation

def hasProjectiveCircuitPartition (K F:Type*) [Field K] [Field F] [Algebra K F] [Fintype F]
    (n:ℕ) : Prop :=
  ∃ (m:ℕ) (e:Fin m × Fin n ≃ ProjectivePoint K F),
    ∀ j:Fin m, ∃ v:Fin n→Fˣ,
      (∀ i,e (j,i)=point (K:=K) (v i)) ∧
      (∀ a:Fin n→K, (∑ i,a i • (v i:F))=0 ↔ ∀ i l, a i=a l)

theorem high_rank_projective_partition {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hd:(r+3)∣Nat.card (ProjectivePoint K F))
    (hr:r+2≤Module.finrank K F)
    (hbig : (Fintype.card F-1)^2 > Fintype.card F*(r+3)^2)
    (hthreshold : Real.sqrt (Fintype.card F) * (4*((r+3:ℕ):ℝ)^2*(Fintype.card K:ℝ)^2) <
      (Fintype.card F:ℝ)) :
    hasProjectiveCircuitPartition K F (r+3) := by
  classical
  let S := scalarSubgroup K F
  let k := r+3
  have hk : 0<k := by omega
  obtain ⟨χ,c,hpow,hex,htriv,hbij⟩ := ProjectiveGlue.quotient_character S k hk hd
  let c' : Fin r→F := fun i => c i.succ.succ.succ
  have hc' : ∀ i,c' i≠0 := fun i => (c i.succ.succ.succ).ne_zero
  obtain ⟨b,x,y,z,hb,hx,hy,hz,hli,hzsum⟩ := ProjectiveGlue.high_rank_rainbow_circuit
    (K:=K) (p:=p) χ k hk hpow hex hr hbig hthreshold c' hc'
      (c 2:F) (c 1:F) (c 0:F) (c 2).ne_zero (c 1).ne_zero (c 0).ne_zero
  let d : Fin k→Fˣ := Fin.cons (Units.mk0 z hz.1) (Fin.cons (Units.mk0 y hy.1)
    (Fin.cons (Units.mk0 x hx.1) (fun i => Units.mk0 (b i) (hb i).1)))
  have hdval : ∀ i,χ (d i:F)=χ (c i:F) := by
    intro i
    refine Fin.cases ?_ (fun j=> ?_) i
    · simpa [d] using hz.2
    · refine Fin.cases ?_ (fun j=> ?_) j
      · simpa [d] using hy.2
      · refine Fin.cases ?_ (fun j=> ?_) j
        · simpa [d] using hx.2
        · simpa [d,c'] using (hb j).2
  let φ := MulChar.equivToUnitHom χ
  let ψ := QuotientGroup.lift S φ htriv
  have hψsurj : ψ.range=φ.range := by
    ext w
    constructor
    · rintro ⟨v,hv⟩
      obtain ⟨u,rfl⟩ := QuotientGroup.mk'_surjective S v
      exact ⟨u,hv⟩
    · rintro ⟨u,hu⟩
      exact ⟨QuotientGroup.mk' S u,hu⟩
  let cQ : Fin k → ProjectivePoint K F := fun i=>point (K:=K) (d i)
  have hbQ : Function.Bijective (ψ.rangeRestrict ∘ cQ) := by
    have hval : ∀ i,ψ (cQ i)=φ (c i) := by
      intro i
      change φ (d i)=φ (c i)
      apply Units.ext
      rw [MulChar.coe_equivToUnitHom,MulChar.coe_equivToUnitHom]
      exact hdval i
    constructor
    · intro i j he
      apply hbij.1
      apply Subtype.ext
      have he' := congrArg Subtype.val he
      change ψ (cQ i)=ψ (cQ j) at he'
      rwa [hval,hval] at he'
    · intro v
      have hv : v.val∈φ.range := hψsurj ▸ v.property
      obtain ⟨i,hi⟩ := hbij.2 ⟨v.val,hv⟩
      refine ⟨i,Subtype.ext ?_⟩
      change ψ (cQ i)=v.val
      rw [hval]
      exact congrArg Subtype.val hi
  let e := Rainbow.transversalTiling ψ.rangeRestrict cQ hbQ
  letI : Fintype ψ.rangeRestrict.ker := Fintype.ofFinite _
  let me := Fintype.equivFin ψ.rangeRestrict.ker
  let E := (Equiv.prodCongr me.symm (Equiv.refl (Fin k))).trans e
  refine ⟨Fintype.card ψ.rangeRestrict.ker,E,?_⟩
  intro j
  obtain ⟨h,hh⟩ := QuotientGroup.mk'_surjective S (me.symm j).val
  let v : Fin k→Fˣ := fun i => h*d i
  refine ⟨v,?_,?_⟩
  · intro i
    change (me.symm j).val * cQ i=point (K:=K) (h*d i)
    rw [←hh]
    exact (map_mul (QuotientGroup.mk' S) h (d i)).symm
  · intro a
    change (∑ i,a i • ((h:F)*(d i:F)))=0 ↔ _
    rw [shifted_relation]
    have hsplit : (∑ i:Fin k,a i • (d i:F)) =
        a 0 • z+(∑ i:Fin (r+2),a i.succ • Fin.cons y (Fin.cons x b) i) := by
      rw [Fin.sum_univ_succ]
      congr 1
      apply Finset.sum_congr rfl
      intro i hi
      refine Fin.cases ?_ (fun j=>?_) i
      · rfl
      · refine Fin.cases ?_ (fun j=>?_) j <;> rfl
    rw [hsplit,hzsum,smul_neg,Finset.smul_sum]
    rw [add_comm,←sub_eq_add_neg,←Finset.sum_sub_distrib]
    simp_rw [←sub_smul]
    rw [Fintype.linearIndependent_iff] at hli
    constructor
    · intro hzero i l
      have H : ∀ i:Fin k,a i=a 0 := by
        intro i
        refine Fin.cases rfl (fun j=> ?_) i
        exact sub_eq_zero.mp (hli _ hzero j)
      exact (H i).trans (H l).symm
    · intro h
      have hh : ∀ i:Fin (r+2),a i.succ=a 0 := fun i=>h i.succ 0
      simp [hh]
#print axioms high_rank_projective_partition

omit [Fintype K] in
theorem partition_necessary {r:ℕ} (h:hasProjectiveCircuitPartition K F (r+3)) :
    (r+3)∣Nat.card (ProjectivePoint K F) ∧ r+2≤Module.finrank K F := by
  classical
  obtain ⟨m,e,hv⟩ := h
  have hcard : Nat.card (ProjectivePoint K F)=m*(r+3) := by
    rw [←Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_prod,Fintype.card_fin,Fintype.card_fin]
  constructor
  · rw [hcard,mul_comm]
    exact dvd_mul_right _ _
  have hm : 0<m := by
    by_contra! hzero
    have hme : m=0 := by omega
    have he := e.symm (point (K:=K) (1:Fˣ))
    exact (Fin.elim0 (hme ▸ he.1) : False)
  obtain ⟨v,hvpt,hrel⟩ := hv ⟨0,hm⟩
  have hi : LinearIndependent K (fun i:Fin (r+2) => (v i.succ:F)) := by
    rw [Fintype.linearIndependent_iff]
    intro a ha i
    let a' : Fin (r+3)→K := Fin.cons 0 a
    have hsum : (∑ i,a' i • (v i:F))=0 := by
      rw [Fin.sum_univ_succ]
      simp [a',ha]
    have h' := (hrel a').mp hsum i.succ 0
    exact h'
  have := hi.fintype_card_le_finrank
  simpa using this
#print axioms partition_necessary

theorem high_rank_projective_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F]
    (hthreshold : (4:ℝ)*(Fintype.card K:ℝ)^2*((r+3:ℕ):ℝ)^2 <
      Real.sqrt (Fintype.card F)) :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) ∧ r+2≤Module.finrank K F := by
  rw [←point_card (K:=K) (F:=F)]
  refine ⟨partition_necessary,?_⟩
  rintro ⟨hd,hr⟩
  have hF : (2:ℝ)≤Fintype.card F := by exact_mod_cast (Fintype.one_lt_card (α:=F))
  have hK : (2:ℝ)≤Fintype.card K := by exact_mod_cast (Fintype.one_lt_card (α:=K))
  have hk : (3:ℝ)≤((r+3:ℕ):ℝ) := by exact_mod_cast (show 3≤r+3 by omega)
  have hs : (Real.sqrt (Fintype.card F))^2=(Fintype.card F:ℝ) := Real.sq_sqrt (by positivity)
  have hp : 0<Real.sqrt (Fintype.card F) := by positivity
  have hth : Real.sqrt (Fintype.card F) * (4*((r+3:ℕ):ℝ)^2*(Fintype.card K:ℝ)^2) <
      (Fintype.card F:ℝ) := by
    calc
      _ < (Real.sqrt (Fintype.card F))^2 := by nlinarith [mul_lt_mul_of_pos_left hthreshold hp]
      _ = _ := hs
  have hbig : (Fintype.card F-1)^2 > Fintype.card F*(r+3)^2 := by
    have hsk : 2*(((r+3:ℕ):ℝ)) < Real.sqrt (Fintype.card F) := by
      have hkk : 0≤(Fintype.card K:ℝ)^2-4 := by nlinarith
      have hkr : 0≤(((r+3:ℕ):ℝ))^2 := sq_nonneg _
      nlinarith [mul_nonneg hkk hkr, mul_nonneg (show 0≤((r+3:ℕ):ℝ)-3 by linarith) (show 0≤((r+3:ℕ):ℝ) by linarith)]
    have hsmall : 2*(Fintype.card F:ℝ)/2 = Fintype.card F := by ring
    have hhalf : (Fintype.card F:ℝ)/2 ≤ (Fintype.card F:ℝ)-1 := by linarith
    have hprod : Real.sqrt (Fintype.card F)*((r+3:ℕ):ℝ) < (Fintype.card F:ℝ)-1 := by
      nlinarith [mul_lt_mul_of_pos_left hsk hp]
    have hsq : (Fintype.card F:ℝ)*((r+3:ℕ):ℝ)^2 < ((Fintype.card F:ℝ)-1)^2 := by
      calc
        _ = (Real.sqrt (Fintype.card F)*((r+3:ℕ):ℝ))^2 := by rw [mul_pow,hs]
        _ < _ := by nlinarith [mul_pos (sub_pos.mpr hprod) (show 0<(Fintype.card F:ℝ)-1+Real.sqrt (Fintype.card F)*((r+3:ℕ):ℝ) by have hmul := mul_pos hp (show 0<((r+3:ℕ):ℝ) by linarith); linarith)]
    have hh : (((Fintype.card F-1:ℕ):ℝ))=(Fintype.card F:ℝ)-1 := by
      have h1 : 1≤Fintype.card F := by have := Fintype.one_lt_card (α:=F); omega
      norm_num [Nat.cast_sub h1]
    rw [←hh] at hsq
    exact_mod_cast hsq
  exact high_rank_projective_partition (p:=p) hd hr hbig hth
#print axioms high_rank_projective_iff

theorem exponential_threshold (n:ℕ) (hn:28≤n) :
    16*(n+1)^4 < 2^(n-4) := by
  obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le hn
  induction m with
  | zero => norm_num
  | succ m ih =>
    have hstep : (28+m+2)^4 < 2*(28+m+1)^4 := by
      nlinarith [Nat.zero_le m, Nat.zero_le (m^2), Nat.zero_le (m^3), Nat.zero_le (m^4)]
    have he : 28+(m+1)-4=(28+m-4)+1 := by omega
    have ih0 := ih (by omega)
    calc
      16*(28+m.succ+1)^4 = 16*(28+m+2)^4 := by simp [Nat.succ_eq_add_one]; ring
      _ < 2*(16*(28+m+1)^4) := by omega
      _ < 2*2^(28+m-4) := by omega
      _ = 2^(28+(m+1)-4) := by rw [he,pow_succ,mul_comm]

#print axioms exponential_threshold

theorem dimension28_threshold {r:ℕ} (hn:28≤Module.finrank K F)
    (hr:r+2≤Module.finrank K F) :
    (4:ℝ)*(Fintype.card K:ℝ)^2*((r+3:ℕ):ℝ)^2 < Real.sqrt (Fintype.card F) := by
  let n := Module.finrank K F
  let q := Fintype.card K
  have hq : 2≤q := Fintype.one_lt_card
  have hp : 0<q^4 := by positivity
  have he := (exponential_threshold n hn).trans_le (Nat.pow_le_pow_left hq (n-4))
  have hsum : n-4+4=n := by omega
  have hqr : (4*q^2*(r+3)^2)^2 < q^n := by
    have hr1 : r+3 ≤ n+1 := by omega
    have hp4 := Nat.pow_le_pow_left hr1 4
    calc
      _ = 16*(r+3)^4*q^4 := by ring
      _ ≤ 16*(n+1)^4*q^4 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hp4)
      _ < q^(n-4)*q^4 := Nat.mul_lt_mul_of_pos_right he hp
      _ = q^n := by rw [←pow_add,hsum]
  have hcard : Fintype.card F=q^n := Module.card_eq_pow_finrank (K:=K)
  rw [←hcard] at hqr
  have hqrR : ((4:ℝ)*(Fintype.card K:ℝ)^2*((r+3:ℕ):ℝ)^2)^2 < Fintype.card F := by
    exact_mod_cast hqr
  have hs := Real.sq_sqrt (show (0:ℝ)≤Fintype.card F by positivity)
  by_contra! h
  have hs0 : 0≤Real.sqrt (Fintype.card F) := Real.sqrt_nonneg _
  have hL0 : 0≤(4:ℝ)*(Fintype.card K:ℝ)^2*((r+3:ℕ):ℝ)^2 := by positivity
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (add_nonneg hL0 hs0)]
#print axioms dimension28_threshold

theorem dimension28_projective_iff {p r:ℕ} [Fact p.Prime]
    [Module (ZMod p) K] [Module (ZMod p) F] [IsScalarTower (ZMod p) K K]
    [IsScalarTower (ZMod p) K F] (hn:28≤Module.finrank K F) :
    hasProjectiveCircuitPartition K F (r+3) ↔
      (r+3)∣((Fintype.card F-1)/(Fintype.card K-1)) ∧ r+2≤Module.finrank K F := by
  constructor
  · intro h
    rw [←point_card (K:=K) (F:=F)]
    exact partition_necessary h
  · intro h
    exact (high_rank_projective_iff (p:=p) (dimension28_threshold hn h.2)).mpr h
#print axioms dimension28_projective_iff
#print axioms scalarSubgroup
#print axioms ProjectivePoint
#print axioms point
#print axioms hasProjectiveCircuitPartition
end ProjectiveTiling
