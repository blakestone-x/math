import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.LinearAlgebra.Pi
import Mathlib.FieldTheory.Separable
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.RingTheory.IntegralDomain
import Mathlib.Tactic
open scoped BigOperators
open Polynomial
namespace ElmerKohls
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
variable {K G ι : Type*} [Field K] [Group G] [Fintype G] [Fintype ι] [DecidableEq ι]
abbrev V (ι K : Type*) := ι→K
abbrev Rep (G ι K : Type*) [Group G] [Field K] := G→* Module.End K (V ι K)
abbrev Form (ι K : Type*) [Field K] := V ι K →ₗ[K] K

def linPoly (L : Form ι K) : MvPolynomial ι K :=
    ∑ i, MvPolynomial.C (L (Pi.single i 1))*MvPolynomial.X i

theorem coordinates_sum (x : V ι K) : (∑ i,x i • (Pi.single i 1 : V ι K))=x := by
  ext j
  simp [Finset.sum_apply,Pi.smul_apply,Pi.single_apply,smul_eq_mul,mul_ite]

theorem linPoly_eval (L : Form ι K) (x : V ι K) : MvPolynomial.eval x (linPoly L)=L x := by
  have h := congrArg L (coordinates_sum x)
  simp [map_sum,LinearMap.map_smul,smul_eq_mul] at h
  simpa [linPoly,mul_comm] using h

theorem linPoly_homogeneous (L : Form ι K) : (linPoly L).IsHomogeneous 1 := by
  exact MvPolynomial.IsHomogeneous.sum _ _ _ (fun i _=>MvPolynomial.isHomogeneous_C_mul_X _ _)

def orbitSymbol (ρ : Rep G ι K) (L : Form ι K) : Polynomial (MvPolynomial ι K) :=
  ∏ g : G, (Polynomial.X+Polynomial.C (-linPoly (L.comp (ρ g))))

def orbitScalar (ρ : Rep G ι K) (L : Form ι K) (x : V ι K) : Polynomial K :=
  ∏ g : G, (Polynomial.X-Polynomial.C (L (ρ g x)))

def coeffPoly (ρ : Rep G ι K) (L : Form ι K) (j : ℕ) : MvPolynomial ι K :=
  (orbitSymbol ρ L).coeff (Fintype.card G-j)

def Invariant (ρ : Rep G ι K) (f : MvPolynomial ι K) : Prop :=
  ∀ h x,MvPolynomial.eval (ρ h x) f=MvPolynomial.eval x f

def MaxPoint (ρ : Rep G ι K) (v : V ι K) : Prop :=
  ∀ j : ℕ,0<j→j<Fintype.card G→∀ f : MvPolynomial ι K,
    f.IsHomogeneous j→Invariant ρ f→MvPolynomial.eval v f=0

theorem symbol_map_eval (ρ : Rep G ι K) (L : Form ι K) (x : V ι K) :
    (orbitSymbol ρ L).map (MvPolynomial.eval x)=orbitScalar ρ L x := by
  simp [orbitSymbol,orbitScalar,Polynomial.map_prod,linPoly_eval,sub_eq_add_neg]

theorem coeff_eval (ρ : Rep G ι K) (L : Form ι K) (x : V ι K) (j : ℕ) :
    MvPolynomial.eval x (coeffPoly ρ L j)=(orbitScalar ρ L x).coeff (Fintype.card G-j) := by
  rw [←symbol_map_eval,Polynomial.coeff_map,coeffPoly]

theorem orbitScalar_invariant (ρ : Rep G ι K) (L : Form ι K) (h : G) (x : V ι K) :
    orbitScalar ρ L (ρ h x)=orbitScalar ρ L x := by
  unfold orbitScalar
  calc
    _ = ∏ g : G, (Polynomial.X-Polynomial.C (L (ρ (g*h) x))) := by
      apply Finset.prod_congr rfl
      intro g hg
      rw [map_mul]
      rfl
    _ = _ := Equiv.prod_comp (Equiv.mulRight h) (fun g=>Polynomial.X-Polynomial.C (L (ρ g x)))

theorem coeff_invariant (ρ : Rep G ι K) (L : Form ι K) (j : ℕ) :
    Invariant ρ (coeffPoly ρ L j) := by
  intro h x; rw [coeff_eval,coeff_eval,orbitScalar_invariant]

theorem coeff_homogeneous (ρ : Rep G ι K) (L : Form ι K) (j : ℕ) (hj : j≤Fintype.card G) :
    (coeffPoly ρ L j).IsHomogeneous j := by
  classical
  unfold coeffPoly orbitSymbol
  rw [Finset.prod_X_add_C_coeff _ _ (by simp)]
  simp only [Finset.card_univ,Nat.sub_sub_self hj]
  apply MvPolynomial.IsHomogeneous.sum
  intro t ht
  have h := MvPolynomial.IsHomogeneous.prod t (fun g=> -linPoly (L.comp (ρ g))) (fun _=>1)
    (fun g _=>(linPoly_homogeneous (L.comp (ρ g))).neg)
  have hc := (Finset.mem_powersetCard.mp ht).2
  simpa [hc] using h

theorem orbit_scalar_monic (ρ : Rep G ι K) (L : Form ι K) (x : V ι K) :
    (orbitScalar ρ L x).Monic := monic_prod_X_sub_C _ _

theorem orbit_scalar_degree (ρ : Rep G ι K) (L : Form ι K) (x : V ι K) :
    (orbitScalar ρ L x).natDegree=Fintype.card G := by
  rw [orbitScalar,Polynomial.natDegree_prod_of_monic]
  · simp
  · intro i hi; exact monic_X_sub_C _

theorem orbit_scalar_root (ρ : Rep G ι K) (L : Form ι K) (x : V ι K) (g : G) :
    (orbitScalar ρ L x).eval (L (ρ g x))=0 := by
  unfold orbitScalar
  rw [Polynomial.eval_prod]
  exact Finset.prod_eq_zero (Finset.mem_univ g) (by simp)

theorem orbit_only_extremes (ρ : Rep G ι K) (v : V ι K) (hv : MaxPoint ρ v) (L : Form ι K) :
    orbitScalar ρ L v=Polynomial.X^(Fintype.card G)+Polynomial.C ((orbitScalar ρ L v).coeff 0) := by
  have hn : 0<Fintype.card G := Fintype.card_pos
  ext j
  by_cases hj0 : j=0
  · subst j; simp [Polynomial.coeff_X_pow,Ne.symm (ne_of_gt hn)]
  by_cases hjN : j=Fintype.card G
  · subst j
    have hh := (orbit_scalar_monic ρ L v).coeff_natDegree
    rw [orbit_scalar_degree] at hh
    simp [Polynomial.coeff_X_pow,Polynomial.coeff_C,hh,ne_of_gt hn]
  by_cases hjl : j<Fintype.card G
  · let d := Fintype.card G-j
    have hd : d≤Fintype.card G := Nat.sub_le _ _
    have he := hv d (by omega) (by omega) (coeffPoly ρ L d) (coeff_homogeneous ρ L d hd)
      (coeff_invariant ρ L d)
    rw [coeff_eval] at he
    have hdj : Fintype.card G-d=j := by omega
    rw [hdj] at he
    simp [Polynomial.coeff_X_pow,Polynomial.coeff_C,hj0,hjN,he]
  · have hgt : Fintype.card G<j := by omega
    have hzero := Polynomial.coeff_eq_zero_of_natDegree_lt (p:=orbitScalar ρ L v)
      (by rw [orbit_scalar_degree]; exact hgt)
    simp [Polynomial.coeff_X_pow,Polynomial.coeff_C,hj0,hjN,hzero]

/-- The exact source invariant-vanishing hypothesis forces every scalar orbit
polynomial to be T^N - l(v)^N. No universal variables or infinite-field
polynomial identity principle is needed for this route. -/
theorem actual_orbit_power_identity (ρ : Rep G ι K) (v : V ι K) (hv : MaxPoint ρ v) (L : Form ι K) :
    orbitScalar ρ L v=Polynomial.X^(Fintype.card G)-Polynomial.C ((L v)^(Fintype.card G)) := by
  have he := orbit_only_extremes ρ v hv L
  have hr := orbit_scalar_root ρ L v 1
  rw [map_one] at hr
  change (orbitScalar ρ L v).eval (L v)=0 at hr
  rw [he] at hr
  simp only [Polynomial.eval_add,Polynomial.eval_X_pow,Polynomial.eval_C] at hr
  have hc : (orbitScalar ρ L v).coeff 0= -(L v)^(Fintype.card G) := by linear_combination hr
  rw [he,hc,map_neg,sub_eq_add_neg]

theorem all_annihilators (ρ : Rep G ι K) (v : V ι K) (hv : MaxPoint ρ v)
    (L : Form ι K) (hL : L v=0) : ∀ g,L (ρ g v)=0 := by
  intro g
  have hr := orbit_scalar_root ρ L v g
  rw [actual_orbit_power_identity ρ v hv L] at hr
  simp [hL,ne_of_gt (Fintype.card_pos : 0<Fintype.card G)] at hr
  exact hr


def annihForm (v : V ι K) (i j : ι) : Form ι K :=
  LinearMap.proj j-(v j/v i) • LinearMap.proj i

theorem annihForm_eval (v : V ι K) (i j : ι) (x : V ι K) :
    annihForm v i j x=x j-v j/v i*x i := by rfl

def eigenScalar (ρ : Rep G ι K) (v : V ι K) (i : ι) (g : G) : K := ρ g v i/v i

/-- Actual vector character line follows from annihilator orbit-polynomials. -/
theorem action_on_line (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0)
    (hv : MaxPoint ρ v) (g : G) : ρ g v=eigenScalar ρ v i g • v := by
  ext j
  have hL : annihForm v i j v=0 := by
    rw [annihForm_eval]
    field_simp
    ring
  have he := all_annihilators ρ v hv (annihForm v i j) hL g
  rw [annihForm_eval] at he
  change ρ g v j=eigenScalar ρ v i g*v j
  calc
    _ = v j / v i * ρ g v i := sub_eq_zero.mp he
    _ = _ := by unfold eigenScalar; ring

theorem eigenScalar_one (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) :
    eigenScalar ρ v i 1=1 := by
  simp [eigenScalar,hi]

theorem eigenScalar_mul (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0)
    (hv : MaxPoint ρ v) (g h : G) : eigenScalar ρ v i (g*h)=eigenScalar ρ v i g*eigenScalar ρ v i h := by
  have he : ρ (g*h) v=(eigenScalar ρ v i h*eigenScalar ρ v i g) • v := by
    rw [map_mul,Module.End.mul_apply,action_on_line ρ v i hi hv h,LinearMap.map_smul,
      action_on_line ρ v i hi hv g,mul_smul]
  have hh := congrFun ((action_on_line ρ v i hi hv (g*h)).symm.trans he) i
  change eigenScalar ρ v i (g*h)*v i=(eigenScalar ρ v i h*eigenScalar ρ v i g)*v i at hh
  rw [mul_comm (eigenScalar ρ v i h) (eigenScalar ρ v i g)] at hh
  exact mul_right_cancel₀ hi hh

theorem eigenScalar_nonzero (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0)
    (hv : MaxPoint ρ v) (g : G) : eigenScalar ρ v i g≠0 := by
  intro he
  have h := eigenScalar_mul ρ v i hi hv g g⁻¹
  rw [mul_inv_cancel,eigenScalar_one ρ v i hi,he,zero_mul] at h
  exact one_ne_zero h

def eigenChar (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) (hv : MaxPoint ρ v) : G→*Kˣ where
  toFun g := Units.mk0 (eigenScalar ρ v i g) (eigenScalar_nonzero ρ v i hi hv g)
  map_one' := by
    apply Units.ext
    exact eigenScalar_one ρ v i hi
  map_mul' g h := by
    apply Units.ext
    exact eigenScalar_mul ρ v i hi hv g h

theorem eigenChar_action (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0)
    (hv : MaxPoint ρ v) (g : G) :
    ρ g v=(↑(eigenChar ρ v i hi hv g):K) • v := action_on_line ρ v i hi hv g

def unitForm (v : V ι K) (i : ι) : Form ι K := (v i)⁻¹ • LinearMap.proj i

theorem unitForm_eval (v : V ι K) (i : ι) (hi : v i≠0) : unitForm v i v=1 := by
  simp [unitForm,hi]

theorem scalar_orbit_identity (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0)
    (hv : MaxPoint ρ v) :
    (∏ g : G,(Polynomial.X-Polynomial.C ((eigenChar ρ v i hi hv g : Kˣ):K)))=
      Polynomial.X^(Fintype.card G)-1 := by
  have h := actual_orbit_power_identity ρ v hv (unitForm v i)
  rw [unitForm_eval v i hi,one_pow,map_one] at h
  convert h using 1
  unfold orbitScalar
  apply Finset.prod_congr rfl
  intro g hg
  rw [eigenChar_action ρ v i hi hv g,LinearMap.map_smul,unitForm_eval v i hi,smul_eq_mul,mul_one]



section Modular
attribute [local instance] Classical.propDecidable
variable {p a m : ℕ} [Fact (Nat.Prime p)] [CharP K p]

theorem frobenius_orbit_power (hN : Fintype.card G=p^a*m) :
    ((Polynomial.X^m-1 : Polynomial K)^(p^a))=Polynomial.X^(Fintype.card G)-1 := by
  rw [sub_pow_char_pow,←pow_mul,one_pow,hN,Nat.mul_comm]

theorem scalar_root_multiset (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) (hv : MaxPoint ρ v)
    (hN : Fintype.card G=p^a*m) :
    (Finset.univ.val.map (fun g : G=>((eigenChar ρ v i hi hv g : Kˣ):K)))=
      p^a • (Polynomial.X^m-1 : Polynomial K).roots := by
  have hp := scalar_orbit_identity ρ v i hi hv
  rw [←frobenius_orbit_power (K:=K) hN] at hp
  have hr := congrArg Polynomial.roots hp
  rw [Polynomial.roots_pow] at hr
  rw [Finset.prod] at hr
  have he : (Finset.univ.val.map (fun g : G=>((eigenChar ρ v i hi hv g : Kˣ):K))).map (fun z=>Polynomial.X-Polynomial.C z)=
      Finset.univ.val.map (fun g : G=>Polynomial.X-Polynomial.C ((eigenChar ρ v i hi hv g : Kˣ):K)) := by
    rw [Multiset.map_map]; rfl
  rw [←he,Polynomial.roots_multiset_prod_X_sub_C] at hr
  exact hr

theorem scalar_root_fiber (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) (hv : MaxPoint ρ v)
    (hN : Fintype.card G=p^a*m) (hm : ¬p∣m) (ζ : K) (hζ : ζ^m=1) :
    (Finset.univ.filter (fun g : G=>ζ=((eigenChar ρ v i hi hv g : Kˣ):K))).card=p^a := by
  classical
  have hmpos : 0<m := by
    by_contra hb
    have he : m=0 := by omega
    exact hm (he ▸ dvd_zero p)
  have hsep : (Polynomial.X^m-1 : Polynomial K).Separable := by
    simpa using Polynomial.separable_X_pow_sub_C' p m (1:K) hm one_ne_zero
  have hn : (Polynomial.X^m-1 : Polynomial K)≠0 := by
    simpa using Polynomial.X_pow_sub_C_ne_zero hmpos (1:K)
  have hroot : ζ∈(Polynomial.X^m-1 : Polynomial K).roots := by
    rw [Polynomial.mem_roots hn]
    simp [Polynomial.IsRoot.def,hζ]
  have hc := Multiset.count_eq_one_of_mem (Polynomial.nodup_roots hsep) hroot
  have h := congrArg (Multiset.count ζ) (scalar_root_multiset ρ v i hi hv hN)
  rw [Multiset.count_map,Multiset.count_nsmul,hc,mul_one] at h
  simpa [Finset.filter_val] using h

theorem scalar_image_is_root (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) (hv : MaxPoint ρ v)
    (hN : Fintype.card G=p^a*m) (g : G) : ((eigenChar ρ v i hi hv g : Kˣ):K)^m=1 := by
  let ζ : K := ↑(eigenChar ρ v i hi hv g)
  have he := scalar_orbit_identity ρ v i hi hv
  rw [←frobenius_orbit_power (K:=K) hN] at he
  have hh := congrArg (Polynomial.eval ζ) he
  rw [Polynomial.eval_prod] at hh
  have hzero : (∏ g' : G, (Polynomial.X-Polynomial.C ((eigenChar ρ v i hi hv g' : Kˣ):K)).eval ζ)=0 :=
    Finset.prod_eq_zero (Finset.mem_univ g) (by simp [ζ])
  rw [hzero,Polynomial.eval_pow,Polynomial.eval_sub,Polynomial.eval_X_pow,Polynomial.eval_one] at hh
  have hp : 0<p^a := pow_pos (Fact.out : Nat.Prime p).pos _
  have hzero' : ζ^m-1=0 := (pow_eq_zero_iff (ne_of_gt hp)).mp hh.symm
  exact sub_eq_zero.mp hzero'

theorem actual_kernel_card (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) (hv : MaxPoint ρ v)
    (hN : Fintype.card G=p^a*m) (hm : ¬p∣m) :
    Nat.card ↥(eigenChar ρ v i hi hv).ker = p^a := by
  classical
  let χ := eigenChar ρ v i hi hv
  have hf := scalar_root_fiber ρ v i hi hv hN hm (1:K) (by simp)
  let s : Finset G := Finset.univ.filter fun g=>1=((χ g:Kˣ):K)
  have hh : ∀ g : G,g∈s ↔ g∈χ.ker := by
    intro g
    simp only [s,Finset.mem_filter,Finset.mem_univ,true_and,MonoidHom.mem_ker]
    constructor
    · intro he
      apply Units.ext
      simpa using he.symm
    · intro he; rw [he]; rfl
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  have hs : Finset.univ.filter (fun g=>g∈χ.ker)=s := by ext g; simpa using (hh g).symm
  rw [hs]
  exact hf

theorem actual_index_card (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) (hv : MaxPoint ρ v)
    (hN : Fintype.card G=p^a*m) (hm : ¬p∣m) :
    (eigenChar ρ v i hi hv).ker.index=m := by
  have h := Subgroup.card_mul_index (eigenChar ρ v i hi hv).ker
  rw [actual_kernel_card ρ v i hi hv hN hm,Nat.card_eq_fintype_card,hN] at h
  exact Nat.eq_of_mul_eq_mul_left (pow_pos (Fact.out : Nat.Prime p).pos _) h

theorem actual_normal_sylow_quotient (ρ : Rep G ι K) (v : V ι K) (i : ι) (hi : v i≠0) (hv : MaxPoint ρ v)
    (hN : Fintype.card G=p^a*m) (hm : ¬p∣m) :
    ∃ P : Sylow p G, (P : Subgroup G)=(eigenChar ρ v i hi hv).ker ∧
      (P : Subgroup G).Normal ∧ IsCyclic (G ⧸ (eigenChar ρ v i hi hv).ker) := by
  classical
  let χ := eigenChar ρ v i hi hv
  have hpgroup : IsPGroup p ↥χ.ker := IsPGroup.of_card (actual_kernel_card ρ v i hi hv hN hm)
  have hindex : ¬p∣χ.ker.index := by rw [actual_index_card ρ v i hi hv hN hm]; exact hm
  let P : Sylow p G := hpgroup.toSylow hindex
  refine ⟨P,rfl,?_,?_⟩
  · change χ.ker.Normal
    infer_instance
  · have hcy : IsCyclic ↥χ.range := isCyclic_subgroup_units χ.range
    exact isCyclic_of_injective (QuotientGroup.quotientKerEquivRange χ).toMonoidHom
      (QuotientGroup.quotientKerEquivRange χ).injective

theorem actual_modular_maximal_point_necessity (ρ : Rep G ι K) (v : V ι K) (hnv : v≠0)
    (hv : MaxPoint ρ v) (hN : Fintype.card G=p^a*m) (hm : ¬p∣m) :
    ∃ χ : G→*Kˣ, (∀ g,ρ g v=(χ g:K) • v) ∧
      (∀ ζ : K,ζ^m=1→(Finset.univ.filter fun g=>ζ=((χ g:Kˣ):K)).card=p^a) ∧
      Nat.card ↥χ.ker=p^a ∧ ∃ P : Sylow p G,(P : Subgroup G)=χ.ker ∧
        (P : Subgroup G).Normal ∧ IsCyclic (G ⧸ χ.ker) := by
  classical
  obtain ⟨i,hi⟩ : ∃ i,v i≠0 := by
    by_contra h; push Not at h; apply hnv; ext j; exact h j
  exact ⟨eigenChar ρ v i hi hv,eigenChar_action ρ v i hi hv,
    fun ζ hζ=>scalar_root_fiber ρ v i hi hv hN hm ζ hζ,
    actual_kernel_card ρ v i hi hv hN hm,
    actual_normal_sylow_quotient ρ v i hi hv hN hm⟩
end Modular

end
end ElmerKohls
