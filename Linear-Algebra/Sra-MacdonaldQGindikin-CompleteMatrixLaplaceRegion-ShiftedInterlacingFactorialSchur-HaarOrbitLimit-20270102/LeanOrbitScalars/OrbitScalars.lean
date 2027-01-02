import ShiftedTableau
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.Monoid
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
open scoped Topology BigOperators
open Filter Set
namespace GindikinAnalytic
noncomputable section

def scaled (s eps : ℝ) : ℝ := (1-Real.exp (-s*eps))/eps

theorem scaled_nonneg (s eps : ℝ) (hs : 0≤s) (heps : 0<eps) :
    0≤scaled s eps := by
  unfold scaled
  apply div_nonneg _ heps.le
  apply sub_nonneg.mpr
  rw [←Real.exp_zero]
  apply Real.exp_le_exp.mpr
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hs) heps.le

theorem scaled_tendsto (s : ℝ) :
    Tendsto (scaled s) (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 s) := by
  have hderiv : HasDerivAt (fun eps : ℝ=>1-Real.exp (-s*eps)) s 0 := by
    have hlin := (hasDerivAt_id (0:ℝ)).const_mul (-s)
    have hexp := (Real.hasDerivAt_exp ((-s)*0)).comp 0 hlin
    have hh := (hasDerivAt_const (0:ℝ) (1:ℝ)).sub hexp
    simpa [Function.comp_def] using hh
  have ht := hderiv.tendsto_slope_zero_right
  change Tendsto (fun eps : ℝ=>(1-Real.exp (-s*eps))/eps) _ _
  simpa [div_eq_mul_inv,mul_comm,smul_eq_mul] using ht

def dividedFactor (s t eps : ℝ) : ℝ :=
  if s=t then Real.exp (-s*eps) else (scaled t eps-scaled s eps)/(t-s)

theorem dividedFactor_tendsto (s t : ℝ) :
    Tendsto (dividedFactor s t) (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 1) := by
  by_cases h : s=t
  · subst t
    change Tendsto (fun eps : ℝ=>if s=s then Real.exp (-s*eps) else _) _ _
    have hc : Continuous (fun eps : ℝ=>Real.exp (-s*eps)) :=
      Real.continuous_exp.comp (continuous_const.mul continuous_id)
    have hh : Tendsto (fun eps : ℝ=>Real.exp (-s*eps)) (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 (Real.exp (-s*0))) := hc.continuousAt.continuousWithinAt
    rw [mul_zero,Real.exp_zero] at hh
    simpa only [if_pos rfl] using hh
  · change Tendsto (fun eps : ℝ=>if s=t then Real.exp (-s*eps) else (scaled t eps-scaled s eps)/(t-s)) _ _
    simp only [if_neg h]
    have hne : t-s≠0 := sub_ne_zero.mpr (Ne.symm h)
    have ht := ((scaled_tendsto t).sub (scaled_tendsto s)).div_const (t-s)
    simpa [div_self hne] using ht

theorem scaled_strictMono (eps : ℝ) (heps : 0<eps) :
    StrictMono (fun s=>scaled s eps) := by
  intro s t hst
  unfold scaled
  apply (div_lt_div_iff_of_pos_right heps).mpr
  have hh : (-t)*eps<(-s)*eps := mul_lt_mul_of_pos_right (neg_lt_neg hst) heps
  have he := Real.exp_lt_exp.mpr hh
  linarith
theorem dividedFactor_pos (s t eps : ℝ) (heps : 0<eps) : 0<dividedFactor s t eps := by
  unfold dividedFactor
  split_ifs with h
  · exact Real.exp_pos _
  · rcases lt_or_gt_of_ne h with hst|hts
    · exact div_pos (sub_pos.mpr (scaled_strictMono eps heps hst)) (sub_pos.mpr hst)
    · exact div_pos_of_neg_of_neg (sub_neg.mpr (scaled_strictMono eps heps hts)) (sub_neg.mpr hts)

theorem dividedFactor_exact (s t L : ℝ) (_hL : L≠0) (hst : s≠t) :
    dividedFactor s t L⁻¹ = L*(Real.exp (-s/L)-Real.exp (-t/L))/(t-s) := by
  unfold dividedFactor scaled
  rw [if_neg hst]
  simp only [div_eq_mul_inv,inv_inv]
  ring

def pairs (d : ℕ) : Finset (Fin d×Fin d) := Finset.univ.filter (fun p=>p.1<p.2)
def orbitFactor {d : ℕ} (s : Fin d→ℝ) (eps : ℝ) : ℝ := ∏ p ∈ pairs d, dividedFactor (s p.1) (s p.2) eps
theorem orbitFactor_pos {d : ℕ} (s : Fin d→ℝ) (eps : ℝ) (heps : 0<eps) :
    0<orbitFactor s eps := by
  unfold orbitFactor
  exact Finset.prod_pos (fun p _=>dividedFactor_pos _ _ _ heps)
theorem orbitFactor_tendsto {d : ℕ} (s : Fin d→ℝ) :
    Tendsto (orbitFactor s) (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 1) := by
  unfold orbitFactor
  simpa using (tendsto_finset_prod (pairs d) (fun p _=>dividedFactor_tendsto (s p.1) (s p.2)))

theorem finite_laplace_limit {d : ℕ} (f : ℝ→ℝ) (s : Fin d→ℝ)
    (hf : ∀ i,ContinuousAt f (s i)) :
    Tendsto (fun eps=>orbitFactor s eps*(∏ i : Fin d,f (scaled (s i) eps)))
      (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 (∏ i : Fin d,f (s i))) := by
  have hprod : Tendsto (fun eps=>∏ i : Fin d,f (scaled (s i) eps))
      (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 (∏ i : Fin d,f (s i))) :=
    tendsto_finset_prod Finset.univ (fun i _=>(hf i).tendsto.comp (scaled_tendsto (s i)))
  simpa only [one_mul] using (orbitFactor_tendsto s).mul hprod
end
end GindikinAnalytic
namespace GindikinAnalytic
open scoped Topology BigOperators
open Filter Set
noncomputable section
def scaledL (s L : ℝ) := L*(1-Real.exp (-s/L))
theorem scaled_reciprocal (s L : ℝ) : scaled s L⁻¹=scaledL s L := by
  unfold scaled scaledL
  simp only [div_eq_mul_inv,inv_inv]
  ring

def factorL (s t L : ℝ) :=
  if s=t then Real.exp (-s/L) else L*(Real.exp (-s/L)-Real.exp (-t/L))/(t-s)
theorem divided_reciprocal (s t L : ℝ) : dividedFactor s t L⁻¹=factorL s t L := by
  unfold dividedFactor factorL
  by_cases h : s=t
  · simp [h,div_eq_mul_inv]
  · simp only [if_neg h,scaled_reciprocal,scaledL]
    ring

def orbitFactorL {d : ℕ} (s : Fin d→ℝ) (L : ℝ) := ∏ p ∈ pairs d,factorL (s p.1) (s p.2) L
theorem orbit_reciprocal {d : ℕ} (s : Fin d→ℝ) (L : ℝ) : orbitFactor s L⁻¹=orbitFactorL s L := by
  unfold orbitFactor orbitFactorL
  simp only [divided_reciprocal]

theorem exact_scalar_L_tendsto (s : ℝ) : Tendsto (scaledL s) atTop (𝓝 s) := by
  simpa only [Function.comp_def,scaled_reciprocal] using (scaled_tendsto s).comp (tendsto_inv_atTop_nhdsGT_zero (𝕜:=ℝ))
theorem exact_orbit_L_tendsto {d : ℕ} (s : Fin d→ℝ) : Tendsto (orbitFactorL s) atTop (𝓝 1) := by
  simpa only [Function.comp_def,orbit_reciprocal] using (orbitFactor_tendsto s).comp (tendsto_inv_atTop_nhdsGT_zero (𝕜:=ℝ))
theorem exact_finite_L_laplace_limit {d : ℕ} (f : ℝ→ℝ) (s : Fin d→ℝ)
    (hf : ∀ i,ContinuousAt f (s i)) :
    Tendsto (fun L=>orbitFactorL s L*(∏ i : Fin d,f (scaledL (s i) L)))
      atTop (𝓝 (∏ i : Fin d,f (s i))) := by
  simpa only [Function.comp_def,orbit_reciprocal,scaled_reciprocal] using
    (finite_laplace_limit f s hf).comp (tendsto_inv_atTop_nhdsGT_zero (𝕜:=ℝ))
end
end GindikinAnalytic
namespace GindikinAnalytic
open scoped Topology BigOperators
open Filter
noncomputable section
theorem finiteF_continuousAt {M N : ℕ} (a : Fin M→ℝ) (b : Fin N→ℝ)
    (hb : ∀ i,0≤b i) (s : ℝ) (hs : 0≤s) : ContinuousAt (GindikinTilt.finiteF a b) s := by
  unfold GindikinTilt.finiteF
  have hA : Continuous (fun x : ℝ=>∏ j : Fin M,(1+a j*x)) :=
    continuous_finset_prod _ (fun j _=>continuous_const.add (continuous_const.mul continuous_id))
  have hB : Continuous (fun x : ℝ=>∏ i : Fin N,(1+b i*x)) :=
    continuous_finset_prod _ (fun i _=>continuous_const.add (continuous_const.mul continuous_id))
  have hBpos : 0<∏ i : Fin N,(1+b i*s) :=
    Finset.prod_pos (fun i _=>by have := hb i; positivity)
  exact hA.continuousAt.div hB.continuousAt (ne_of_gt hBpos)

theorem exact_finite_alphabet_limit {M N d : ℕ} (a : Fin M→ℝ) (b : Fin N→ℝ)
    (hb : ∀i,0≤b i) (s : Fin d→ℝ) (hs : ∀i,0≤s i) :
    Tendsto (fun L=>orbitFactorL s L*(∏ i : Fin d,GindikinTilt.finiteF a b (scaledL (s i) L)))
      atTop (𝓝 (∏ i : Fin d,GindikinTilt.finiteF a b (s i))) :=
  exact_finite_L_laplace_limit _ s (fun i=>finiteF_continuousAt a b hb (s i) (hs i))
end
end GindikinAnalytic
namespace GindikinAnalytic
open scoped Topology BigOperators
open Filter
noncomputable section
theorem pair_card (d : ℕ) : (pairs d).card=d*(d-1)/2 := by
  let S := pairs d
  let T := S.map (Equiv.prodComm (Fin d) (Fin d)).toEmbedding
  have hmS : ∀ p : Fin d×Fin d,p∈S ↔ p.1<p.2 := by intro p; simp [S,pairs]
  have hmT : ∀ p : Fin d×Fin d,p∈T ↔ p.2<p.1 := by
    intro p
    constructor
    · rintro hp
      obtain ⟨q,hq,rfl⟩ := Finset.mem_map.mp hp
      exact (hmS q).mp hq
    · intro hp
      exact Finset.mem_map.mpr ⟨(p.2,p.1),(hmS _).mpr hp,by cases p; rfl⟩
  have hdis : Disjoint S T := by
    apply Finset.disjoint_left.mpr
    intro p hp hpt
    exact lt_asymm ((hmS p).mp hp) ((hmT p).mp hpt)
  have hu : S∪T=(Finset.univ : Finset (Fin d)).offDiag := by
    ext p
    rcases p with ⟨i,j⟩
    rw [Finset.mem_union,hmS,hmT]
    simp only [Finset.mem_offDiag,Finset.mem_univ,true_and,ne_iff_lt_or_gt]
  have hc : (S∪T).card=S.card+T.card := Finset.card_union_of_disjoint hdis
  have ht : T.card=S.card := Finset.card_map _
  rw [hu,Finset.offDiag_card,Finset.card_univ,Fintype.card_fin,ht] at hc
  have he : d*(d-1)=d*d-d := by rw [Nat.mul_sub_left_distrib,Nat.mul_one]
  rw [he]
  change S.card=_
  omega

def delta {d : ℕ} (s : Fin d→ℝ) := ∏ p ∈ pairs d,(s p.1-s p.2)
theorem orbit_exact_delta {d : ℕ} (s : Fin d→ℝ) (L : ℝ) (hs : Function.Injective s) :
    orbitFactorL s L=L^(d*(d-1)/2)*delta (fun i=>Real.exp (-s i/L))/delta (fun i=> -s i) := by
  unfold orbitFactorL
  have hh : ∀ p ∈ pairs d, factorL (s p.1) (s p.2) L =
    L*(Real.exp (-s p.1/L)-Real.exp (-s p.2/L))/((-s p.1)-(-s p.2)) := by
    intro p hp
    have hp' : p.1<p.2 := by simpa [pairs] using hp
    have he : s p.1≠s p.2 := fun h=> (ne_of_lt hp') (hs h)
    unfold factorL
    rw [if_neg he]
    congr 1
    ring
  rw [Finset.prod_congr rfl hh,Finset.prod_div_distrib,Finset.prod_mul_distrib,Finset.prod_const,pair_card]
  rfl
end
end GindikinAnalytic

#print axioms GindikinAnalytic.scaled_nonneg
#print axioms GindikinAnalytic.scaled_tendsto
#print axioms GindikinAnalytic.dividedFactor_tendsto
#print axioms GindikinAnalytic.scaled_strictMono
#print axioms GindikinAnalytic.dividedFactor_pos
#print axioms GindikinAnalytic.dividedFactor_exact
#print axioms GindikinAnalytic.orbitFactor_pos
#print axioms GindikinAnalytic.orbitFactor_tendsto
#print axioms GindikinAnalytic.finite_laplace_limit
#print axioms GindikinAnalytic.scaled_reciprocal
#print axioms GindikinAnalytic.divided_reciprocal
#print axioms GindikinAnalytic.orbit_reciprocal
#print axioms GindikinAnalytic.exact_scalar_L_tendsto
#print axioms GindikinAnalytic.exact_orbit_L_tendsto
#print axioms GindikinAnalytic.exact_finite_L_laplace_limit
#print axioms GindikinAnalytic.finiteF_continuousAt
#print axioms GindikinAnalytic.exact_finite_alphabet_limit
#print axioms GindikinAnalytic.pair_card
#print axioms GindikinAnalytic.orbit_exact_delta
