import Mathlib
open Matrix Finset BigOperators
open scoped ComplexOrder
set_option linter.unusedVariables false
namespace GibbsCentral
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
abbrev Mat := Matrix ι ι ℂ
noncomputable def sigma (s : ι → ℝ) : Mat (ι:=ι) := diagonal fun i => (s i:ℂ)
noncomputable def ratio (s : ι → ℝ) (i j : ι) : ℝ := s i/s j
noncomputable def scale (s : ι → ℝ) (B : Mat (ι:=ι)) : Mat (ι:=ι) :=
  fun i j => (ratio s i j:ℂ)*B i j
noncomputable def component (s : ι → ℝ) (r : ℝ) (B : Mat (ι:=ι)) : Mat (ι:=ι) := by
  classical
  exact fun i j => if ratio s i j=r then B i j else 0
noncomputable def ratioSet (s : ι → ℝ) : Finset ℝ := by
  classical
  exact univ.image (fun p : ι×ι => ratio s p.1 p.2)
noncomputable def filterRatios (s : ι → ℝ) (r : ℝ) (t : Finset ℝ) (B : Mat (ι:=ι)) : Mat (ι:=ι) :=
    fun i j => (∏ c ∈ t, ((ratio s i j:ℂ)-(c:ℂ))/((r:ℂ)-(c:ℂ)))*B i j
lemma filterRatios_mem (A : Subalgebra ℂ (Mat (ι:=ι))) (s : ι → ℝ)
    (hinv : ∀ B∈A, scale s B∈A) (r : ℝ) (t : Finset ℝ) (B : Mat (ι:=ι)) (hB : B∈A) :
    filterRatios s r t B∈A := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    have he : filterRatios s r ∅ B=B := by ext i j; simp [filterRatios]
    rwa [he]
  | @insert c t hc ih =>
    have he : filterRatios s r (insert c t) B =
      ((r:ℂ)-(c:ℂ))⁻¹ • (scale s (filterRatios s r t B)-(c:ℂ) • filterRatios s r t B) := by
      ext i j
      simp only [filterRatios,Finset.prod_insert hc,scale,Matrix.smul_apply,Matrix.sub_apply,smul_eq_mul,div_eq_mul_inv]
      ring
    rw [he]
    exact A.smul_mem (A.sub_mem (hinv _ ih) (A.smul_mem ih _)) _
lemma component_eq_filter (s : ι → ℝ) (r : ℝ) (B : Mat (ι:=ι)) :
    component s r B=filterRatios s r ((ratioSet s).erase r) B := by
  classical
  ext i j
  unfold component filterRatios
  by_cases h : ratio s i j=r
  · rw [if_pos h,h]
    have he : (∏ c ∈ (ratioSet s).erase r, ((r:ℂ)-(c:ℂ))/((r:ℂ)-(c:ℂ)))=1 := by
      apply Finset.prod_eq_one
      intro c hc
      apply div_self
      have hn := (mem_erase.mp hc).1
      exact sub_ne_zero.mpr (by exact_mod_cast hn.symm)
    rw [he,one_mul]
  · rw [if_neg h]
    have hm : ratio s i j∈(ratioSet s).erase r := by
      apply mem_erase.mpr
      exact ⟨h,mem_image.mpr ⟨(i,j),mem_univ _,rfl⟩⟩
    have he : (∏ c ∈ (ratioSet s).erase r, ((ratio s i j:ℂ)-(c:ℂ))/((r:ℂ)-(c:ℂ)))=0 :=
      Finset.prod_eq_zero hm (by simp)
    rw [he,zero_mul]
theorem component_mem (A : Subalgebra ℂ (Mat (ι:=ι))) (s : ι → ℝ)
    (hinv : ∀ B∈A, scale s B∈A) (r : ℝ) (B : Mat (ι:=ι)) (hB : B∈A) :
    component s r B∈A := by
  rw [component_eq_filter]
  exact filterRatios_mem A s hinv r _ B hB
lemma component_support (s : ι → ℝ) (r : ℝ) (B : Mat (ι:=ι)) (i j : ι)
    (h : component s r B i j≠0) : ratio s i j=r := by
  classical
  by_contra! hh
  exact h (by simp [component,hh])
lemma component_sigma (s : ι → ℝ) (hs : ∀ i, 0 < s i) (r : ℝ) (B : Mat (ι:=ι)) :
    sigma s * component s r B=(r:ℂ) • (component s r B*sigma s) := by
  classical
  ext i j
  simp only [sigma,diagonal_mul,mul_diagonal,smul_apply,smul_eq_mul]
  by_cases h : component s r B i j=0
  · simp [h]
  · have hr := component_support s r B i j h
    have hEq : s i=r*s j := (div_eq_iff (hs j).ne').mp hr
    have hEqC : (s i:ℂ)=(r:ℂ)*(s j:ℂ) := by exact_mod_cast hEq
    rw [hEqC]
    ring
lemma central_of_support (s : ι → ℝ) (B : Mat (ι:=ι))
    (h : ∀ i j, s i≠s j → B i j=0) :
    sigma s*B=B*sigma s := by
  ext i j
  simp only [sigma,diagonal_mul,mul_diagonal]
  by_cases he : s i=s j
  · rw [he,mul_comm]
  · simp [h i j he]
lemma component_star_self_central (s : ι → ℝ) (hs : ∀ i, 0 < s i) (r : ℝ) (B : Mat (ι:=ι)) :
    sigma s*((component s r B)ᴴ*component s r B)=
      ((component s r B)ᴴ*component s r B)*sigma s := by
  apply central_of_support
  intro i j hne
  rw [Matrix.mul_apply]
  apply Finset.sum_eq_zero
  intro k hk
  simp only [Matrix.conjTranspose_apply]
  by_cases h1 : component s r B k i=0
  · simp [h1]
  by_cases h2 : component s r B k j=0
  · simp [h2]
  have hri := component_support s r B k i h1
  have hrj := component_support s r B k j h2
  have he1 : s k=r*s i := (div_eq_iff (hs i).ne').mp hri
  have he2 : s k=r*s j := (div_eq_iff (hs j).ne').mp hrj
  have hr0 : r≠0 := by intro h; rw [h,zero_mul] at he1; exact (hs k).ne' he1
  exact False.elim (hne (mul_left_cancel₀ hr0 (he1.symm.trans he2)))
lemma component_self_star_central (s : ι → ℝ) (hs : ∀ i, 0 < s i) (r : ℝ) (B : Mat (ι:=ι)) :
    sigma s*(component s r B*(component s r B)ᴴ)=
      (component s r B*(component s r B)ᴴ)*sigma s := by
  apply central_of_support
  intro i j hne
  rw [Matrix.mul_apply]
  apply Finset.sum_eq_zero
  intro k hk
  simp only [Matrix.conjTranspose_apply]
  by_cases h1 : component s r B i k=0
  · simp [h1]
  by_cases h2 : component s r B j k=0
  · simp [h2]
  have hri := component_support s r B i k h1
  have hrj := component_support s r B j k h2
  have he1 : s i=r*s k := (div_eq_iff (hs k).ne').mp hri
  have he2 : s j=r*s k := (div_eq_iff (hs k).ne').mp hrj
  exact False.elim (hne (he1.trans he2.symm))
lemma trace_component_one_frequency [Nonempty ι] (s : ι → ℝ) (hs : ∀ i, 0 < s i)
    (htrace : Matrix.trace (sigma s)=1) (r : ℝ) (B : Mat (ι:=ι)) (hB : component s r B≠0)
    (c c' : ℂ) (h1 : (component s r B)ᴴ*component s r B=c • 1)
    (h2 : component s r B*(component s r B)ᴴ=c' • 1) : r=1 := by
  let E := component s r B
  change E≠0 at hB
  change Eᴴ*E=c • 1 at h1
  change E*Eᴴ=c' • 1 at h2
  have hc : c≠0 := by
    intro he
    rw [he,zero_smul] at h1
    exact hB (Matrix.conjTranspose_mul_self_eq_zero.mp h1)
  have hcc : c=c' := by
    have ht : Matrix.trace (Eᴴ*E)=Matrix.trace (E*Eᴴ) := Matrix.trace_mul_comm _ _
    rw [h1,h2,Matrix.trace_smul,Matrix.trace_smul,Matrix.trace_one,smul_eq_mul,smul_eq_mul] at ht
    exact mul_right_cancel₀ (by exact_mod_cast (Fintype.card_pos_iff.mpr ‹Nonempty ι›).ne' : (Fintype.card ι:ℂ)≠0) ht
  have he : sigma s*E=(r:ℂ) • (E*sigma s) := component_sigma s hs r B
  have hleft : Matrix.trace (Eᴴ*(sigma s*E))=c := by
    rw [Matrix.trace_mul_comm,Matrix.mul_assoc,h2,Matrix.mul_smul,Matrix.mul_one,
       Matrix.trace_smul,htrace,smul_eq_mul,mul_one,← hcc]
  have hright : Matrix.trace (Eᴴ*((r:ℂ) • (E*sigma s)))=(r:ℂ)*c := by
    rw [Matrix.mul_smul,Matrix.trace_smul,← Matrix.mul_assoc,h1,Matrix.smul_mul,Matrix.one_mul,
       Matrix.trace_smul,htrace,smul_eq_mul,smul_eq_mul,mul_one]
  have htt : c=(r:ℂ)*c := hleft.symm.trans ((congrArg (fun M : Mat (ι:=ι) => Matrix.trace (Eᴴ*M)) he).trans hright)
  have hr : (r:ℂ)=1 := mul_right_cancel₀ hc (by rw [one_mul]; exact htt.symm)
  exact_mod_cast hr
theorem modular_finite_nontrivial_centralizer [Nonempty ι]
    (A : Subalgebra ℂ (Mat (ι:=ι))) (s : ι → ℝ) (hs : ∀ i, 0 < s i)
    (htrace : Matrix.trace (sigma s)=1)
    (hstar : ∀ B∈A, Bᴴ∈A) (hinv : ∀ B∈A, scale s B∈A)
    (hA : ∃ B∈A, ¬∃ c : ℂ, B=c • 1) :
    ∃ B∈A, sigma s*B=B*sigma s ∧ ¬∃ c : ℂ, B=c • 1 := by
  classical
  by_contra! hh
  obtain ⟨B,hB,hNotScalar⟩ := hA
  have hzero : ∀ r : ℝ, r≠1 → component s r B=0 := by
    intro r hr
    by_contra! hz
    have hm := component_mem A s hinv r B hB
    obtain ⟨c,hc⟩ := hh _ (A.mul_mem (hstar _ hm) hm) (component_star_self_central s hs r B)
    obtain ⟨c',hc'⟩ := hh _ (A.mul_mem hm (hstar _ hm)) (component_self_star_central s hs r B)
    exact hr (trace_component_one_frequency s hs htrace r B hz c c' hc hc')
  have he : B=component s 1 B := by
    ext i j
    by_cases h : ratio s i j=1
    · simp [component,h]
    · have hz := congrFun (congrFun (hzero (ratio s i j) h) i) j
      simp [component] at hz
      simp [component,h,hz]
  have hc : sigma s*component s 1 B=component s 1 B*sigma s := by simpa using component_sigma s hs 1 B
  obtain ⟨c,hc'⟩ := hh _ (component_mem A s hinv 1 B hB) hc
  exact hNotScalar ⟨c,he.trans hc'⟩
#print axioms component_mem
#print axioms component_sigma
#print axioms trace_component_one_frequency
#print axioms modular_finite_nontrivial_centralizer
end GibbsCentral

namespace GibbsCentral
open Matrix Finset BigOperators
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
lemma sigma_hermitian (s : ι → ℝ) : (sigma s).IsHermitian := by
  apply Matrix.IsHermitian.ext
  intro i j
  by_cases h : i=j
  · subst j; simp [sigma]
  · simp [sigma,Matrix.diagonal_apply,h,Ne.symm h]
lemma commute_star (s : ι → ℝ) (B : Mat (ι:=ι)) (h : sigma s*B=B*sigma s) :
    sigma s*Bᴴ=Bᴴ*sigma s := by
  have hh := congrArg Matrix.conjTranspose h
  simp only [Matrix.conjTranspose_mul,(sigma_hermitian s).eq] at hh
  exact hh.symm
lemma central_hermitian_nonscalar (A : Subalgebra ℂ (Mat (ι:=ι))) (s : ι → ℝ)
    (hstar : ∀ B∈A, Bᴴ∈A)
    (hA : ∃ B∈A, sigma s*B=B*sigma s ∧ ¬∃ c : ℂ, B=c • 1) :
    ∃ X∈A, sigma s*X=X*sigma s ∧ X.IsHermitian ∧ ¬∃ c : ℂ, X=c • 1 := by
  obtain ⟨B,hB,hcom,hns⟩ := hA
  let X := B+Bᴴ
  let Y := Complex.I • (B-Bᴴ)
  have hX : X∈A := A.add_mem hB (hstar _ hB)
  have hY : Y∈A := A.smul_mem (A.sub_mem hB (hstar _ hB)) _
  have hcX : sigma s*X=X*sigma s := (Commute.add_right (show Commute (sigma s) B from hcom) (show Commute (sigma s) Bᴴ from commute_star s B hcom)).eq
  have hcY : sigma s*Y=Y*sigma s :=
      ((Commute.sub_right (show Commute (sigma s) B from hcom) (show Commute (sigma s) Bᴴ from commute_star s B hcom)).smul_right Complex.I).eq
  have hhX : X.IsHermitian := by
    unfold X Matrix.IsHermitian
    simp [Matrix.conjTranspose_add,add_comm]
  have hhY : Y.IsHermitian := by
    unfold Y Matrix.IsHermitian
    simp [Matrix.conjTranspose_smul,Matrix.conjTranspose_sub,Complex.conj_I,neg_smul,← smul_neg]
  by_cases hx : ∃ c : ℂ, X=c • 1
  · by_cases hy : ∃ c : ℂ, Y=c • 1
    · obtain ⟨c,hc⟩ := hx
      obtain ⟨c',hc'⟩ := hy
      have he : X-Complex.I • Y=(2:ℂ) • B := by
        unfold X Y
        rw [smul_smul,Complex.I_mul_I,neg_one_smul,sub_neg_eq_add]
        have hh : B+Bᴴ+(B-Bᴴ)=B+B := by abel
        rw [hh,two_smul]
      have hFin : (2:ℂ) • B=(c-Complex.I*c') • (1:Mat (ι:=ι)) := by
        rw [← he,hc,hc',smul_smul,← sub_smul]
      have hBscalar := congrArg (fun M : Mat (ι:=ι) => ((2:ℂ)⁻¹) • M) hFin
      exact False.elim (hns ⟨(2:ℂ)⁻¹*(c-Complex.I*c'),by
        simpa [smul_smul] using hBscalar⟩)
    · exact ⟨Y,hY,hcY,hhY,hy⟩
  · exact ⟨X,hX,hcX,hhX,hx⟩
noncomputable def spectralFilter (X : Mat (ι:=ι)) (r : ℝ) : List ℝ → Mat (ι:=ι)
  | [] => 1
  | c::l => ((r:ℂ)-(c:ℂ))⁻¹ • ((X-(c:ℂ) • 1)*spectralFilter X r l)
noncomputable def spectralScalar (r : ℝ) (v : ℂ) : List ℝ → ℂ
  | [] => 1
  | c::l => ((r:ℂ)-(c:ℂ))⁻¹*((v-(c:ℂ))*spectralScalar r v l)
lemma spectralFilter_mem (A : Subalgebra ℂ (Mat (ι:=ι))) (X : Mat (ι:=ι)) (hX : X∈A)
    (r : ℝ) (l : List ℝ) : spectralFilter X r l∈A := by
  induction l with
  | nil => exact A.one_mem
  | cons c l ih => exact A.smul_mem (A.mul_mem (A.sub_mem hX (A.smul_mem A.one_mem _)) ih) _
lemma spectralFilter_commute (S X : Mat (ι:=ι)) (h : Commute S X) (r : ℝ) (l : List ℝ) :
    Commute S (spectralFilter X r l) := by
  induction l with
  | nil => exact Commute.one_right _
  | cons c l ih =>
    exact ((h.sub_right ((Commute.one_right S).smul_right (c:ℂ))).mul_right ih).smul_right _
lemma spectralFilter_conj (Φ : Mat (ι:=ι) ≃ₐ[ℂ] Mat (ι:=ι))
    (X : Mat (ι:=ι)) (r : ℝ) (l : List ℝ) :
    spectralFilter (Φ X) r l=Φ (spectralFilter X r l) := by
  induction l with
  | nil => simp [spectralFilter]
  | cons c l ih => simp only [spectralFilter,ih,map_smul,map_mul,map_sub,map_one]
lemma spectralFilter_diagonal (v : ι → ℂ) (r : ℝ) (l : List ℝ) :
    spectralFilter (diagonal v) r l=diagonal (fun i => spectralScalar r (v i) l) := by
  induction l with
  | nil => simp [spectralFilter,spectralScalar]
  | cons c l ih =>
    have hC : (c:ℂ) • (1:Mat (ι:=ι))=diagonal (fun _ => (c:ℂ)) := by
      rw [← Matrix.diagonal_one,← Matrix.diagonal_smul]
      congr 1
      funext i
      simp
    rw [spectralFilter,ih,hC,Matrix.diagonal_sub v (fun _ => (c:ℂ)),
        Matrix.diagonal_mul_diagonal',← Matrix.diagonal_smul]
    rfl
lemma spectralScalar_root (r : ℝ) (l : List ℝ) (h : ∀ c∈l, c≠r) :
    spectralScalar r (r:ℂ) l=1 := by
  induction l with
  | nil => rfl
  | cons c l ih =>
    rw [spectralScalar,ih (fun x hx => h x (List.mem_cons_of_mem _ hx)),mul_one]
    apply inv_mul_cancel₀
    exact sub_ne_zero.mpr (by exact_mod_cast (h c (List.mem_cons_self)).symm)
lemma spectralScalar_other (r v : ℝ) (l : List ℝ) (hv : v∈l) :
    spectralScalar r (v:ℂ) l=0 := by
  induction l with
  | nil => simp at hv
  | cons c l ih =>
    rcases List.mem_cons.mp hv with rfl | hh
    · simp [spectralScalar]
    · simp [spectralScalar,ih hh]
theorem hermitian_nontrivial_projection [Nonempty ι]
    (A : Subalgebra ℂ (Mat (ι:=ι))) (S X : Mat (ι:=ι)) (hX : X∈A)
    (hcom : Commute S X) (hherm : X.IsHermitian) (hns : ¬∃ c : ℂ, X=c • 1) :
    ∃ P∈A, Commute S P ∧ P.IsHermitian ∧ P*P=P ∧ P≠0 ∧ P≠1 := by
  classical
  let eig := hherm.eigenvalues
  let Φ := Unitary.conjStarAlgAut ℂ _ hherm.eigenvectorUnitary
  have hdiag : X=Φ (diagonal (fun i => (eig i:ℂ))) := hherm.spectral_theorem
  have hvar : ∃ i j, eig i≠eig j := by
    by_contra! h
    let i0 := Classical.choice ‹Nonempty ι›
    have he : diagonal (fun i => (eig i:ℂ))=(eig i0:ℂ) • (1:Mat (ι:=ι)) := by
      rw [← Matrix.diagonal_one,← Matrix.diagonal_smul]
      congr 1
      funext i
      simp [h i i0]
    rw [hdiag,he,map_smul,map_one] at hns
    exact hns ⟨_,rfl⟩
  obtain ⟨i,j,hij⟩ := hvar
  let r := eig i
  let l := ((univ.image eig).erase r).toList
  have hnot : ∀ c∈l, c≠r := by
    intro c hc
    exact (mem_erase.mp (Finset.mem_toList.mp hc)).1
  have hval : ∀ k : ι, spectralScalar r (eig k:ℂ) l=if eig k=r then 1 else 0 := by
    intro k
    split_ifs with h
    · rw [h]; exact spectralScalar_root r l hnot
    · apply spectralScalar_other r (eig k) l
      exact Finset.mem_toList.mpr (mem_erase.mpr ⟨h,mem_image.mpr ⟨k,mem_univ _,rfl⟩⟩)
  let D : Mat (ι:=ι) := diagonal (fun k => if eig k=r then (1:ℂ) else 0)
  let P := spectralFilter X r l
  have hPD : P=Φ D := by
    unfold P
    rw [hdiag]
    change spectralFilter (Φ.toAlgEquiv (diagonal (fun i => (eig i:ℂ)))) r l=Φ.toAlgEquiv D
    rw [spectralFilter_conj Φ.toAlgEquiv,spectralFilter_diagonal]
    congr 1
    ext k m
    simp [D,hval]
  have hDi : D i i=1 := by simp [D,r]
  have hDj : D j j=0 := by simp [D,r,hij.symm]
  have hD0 : D≠0 := by intro h; rw [h,zero_apply] at hDi; norm_num at hDi
  have hD1 : D≠1 := by intro h; rw [h,Matrix.one_apply_eq] at hDj; norm_num at hDj
  have hDs : Dᴴ=D := by
    ext k m
    by_cases h : k=m
    · subst m; simp [D]
    · simp [D,Matrix.diagonal_apply,h,Ne.symm h]
  have hDmul : D*D=D := by
    unfold D
    rw [Matrix.diagonal_mul_diagonal']
    congr 1
    funext k
    split_ifs <;> simp
  refine ⟨P,spectralFilter_mem A X hX r l,spectralFilter_commute S X hcom r l,?_,?_,?_,?_⟩
  · change star P=P
    rw [hPD,← map_star]
    exact congrArg Φ hDs
  · rw [hPD,← map_mul,hDmul]
  · intro h; exact hD0 (Φ.injective (hPD.symm.trans h |>.trans (map_zero Φ).symm))
  · intro h; exact hD1 (Φ.injective (hPD.symm.trans h |>.trans (map_one Φ).symm))
theorem modular_finite_nontrivial_projection [Nonempty ι]
    (A : Subalgebra ℂ (Mat (ι:=ι))) (s : ι → ℝ) (hs : ∀ i, 0<s i)
    (htrace : Matrix.trace (sigma s)=1)
    (hstar : ∀ B∈A, Bᴴ∈A) (hinv : ∀ B∈A, scale s B∈A)
    (hA : ∃ B∈A, ¬∃ c : ℂ, B=c • 1) :
    ∃ P∈A, Commute (sigma s) P ∧ P.IsHermitian ∧ P*P=P ∧ P≠0 ∧ P≠1 := by
  obtain ⟨X,hX,hc,hh,hn⟩ := central_hermitian_nonscalar A s hstar
    (modular_finite_nontrivial_centralizer A s hs htrace hstar hinv hA)
  exact hermitian_nontrivial_projection A (sigma s) X hX hc hh hn
#print axioms central_hermitian_nonscalar
#print axioms hermitian_nontrivial_projection
#print axioms modular_finite_nontrivial_projection
end GibbsCentral

namespace GibbsCentral
open Matrix Finset BigOperators
open scoped ComplexOrder
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
lemma projection_complement {P : Mat (ι:=ι)} (hP : P.IsHermitian) (hPP : P*P=P) :
    (1-P).IsHermitian ∧ (1-P)*(1-P)=1-P := by
  constructor
  · exact Matrix.isHermitian_one.sub hP
  · simp [mul_sub,sub_mul,hPP]
lemma sigma_mul_injective (s : ι → ℝ) (hs : ∀ i, 0 < s i) :
    Function.Injective (fun P : Mat (ι:=ι) => sigma s*P) := by
  intro P Q h
  ext i j
  have he := congrFun (congrFun h i) j
  simp only [sigma,Matrix.diagonal_mul] at he
  exact mul_left_cancel₀ (by exact_mod_cast (hs i).ne') he
lemma sigma_projection_pos (s : ι → ℝ) (hs : ∀ i, 0 < s i) (P : Mat (ι:=ι))
    (hcom : Commute (sigma s) P) (hP : P.IsHermitian) (hPP : P*P=P) :
    (sigma s*P).PosSemidef := by
  let R := sigma (fun i => Real.sqrt (s i))
  have hR : Rᴴ=R := (sigma_hermitian _).eq
  have hRR : R*R=sigma s := by
    unfold R sigma
    rw [Matrix.diagonal_mul_diagonal]
    congr 1
    funext i
    have hh : Real.sqrt (s i)*Real.sqrt (s i)=s i := by nlinarith [Real.sq_sqrt (hs i).le]
    exact_mod_cast hh
  have he : (R*P)ᴴ*(R*P)=sigma s*P := by
    rw [Matrix.conjTranspose_mul,hR,hP.eq,Matrix.mul_assoc,← Matrix.mul_assoc R R P,hRR]
    rw [← Matrix.mul_assoc,← hcom.eq,Matrix.mul_assoc,hPP]
  rw [← he]
  exact Matrix.posSemidef_conjTranspose_mul_self _
lemma projection_trace_nonzero (s : ι → ℝ) (hs : ∀ i, 0 < s i) (P : Mat (ι:=ι))
    (hcom : Commute (sigma s) P) (hP : P.IsHermitian) (hPP : P*P=P) (hP0 : P≠0) :
    Matrix.trace (sigma s*P)≠0 := by
  intro h
  have he := (sigma_projection_pos s hs P hcom hP hPP).trace_eq_zero_iff.mp h
  exact hP0 (sigma_mul_injective s hs (by simpa using he))
noncomputable def normalizedProjection (s : ι → ℝ) (P : Mat (ι:=ι)) : Mat (ι:=ι) :=
    (Matrix.trace (sigma s*P))⁻¹ • (sigma s*P)
lemma normalizedProjection_density (s : ι → ℝ) (hs : ∀ i, 0 < s i) (P : Mat (ι:=ι))
    (hcom : Commute (sigma s) P) (hP : P.IsHermitian) (hPP : P*P=P) (hP0 : P≠0) :
    (normalizedProjection s P).PosSemidef ∧ Matrix.trace (normalizedProjection s P)=1 := by
  have hpos := sigma_projection_pos s hs P hcom hP hPP
  have htr0 := projection_trace_nonzero s hs P hcom hP hPP hP0
  have hn := hpos.trace_nonneg
  have hRe := RCLike.nonneg_iff.mp hn
  have hcast : Matrix.trace (sigma s*P)=((Matrix.trace (sigma s*P)).re:ℂ) := by
    apply Complex.ext
    · simp
    · simpa using hRe.2
  constructor
  · unfold normalizedProjection
    rw [hcast,← Complex.ofReal_inv]
    exact hpos.smul ((RCLike.ofReal_nonneg (K:=ℂ)).mpr (inv_nonneg.mpr hRe.1))
  · rw [normalizedProjection,Matrix.trace_smul,smul_eq_mul,inv_mul_cancel₀ htr0]
lemma normalizedProjection_commute_diagonal (s : ι → ℝ) (P : Mat (ι:=ι))
    (hcom : Commute (sigma s) P) (g : ℝ→ℂ) :
    Commute (diagonal fun i => g (s i)) (normalizedProjection s P) := by
  have hP' : Commute (diagonal fun i => g (s i)) P := by
    show _*P=P*_
    ext i j
    simp only [diagonal_mul,mul_diagonal]
    by_cases he : s i=s j
    · rw [he,mul_comm]
    · have hh := congrFun (congrFun hcom.eq i) j
      simp only [sigma,Matrix.diagonal_mul,Matrix.mul_diagonal] at hh
      have heC : (s i:ℂ)≠(s j:ℂ) := by exact_mod_cast he
      have hZ : P i j=0 := by
        apply (mul_eq_zero.mp (show ((s i:ℂ)-(s j:ℂ))*P i j=0 by rw [sub_mul,mul_comm (s j:ℂ),hh,sub_self])).resolve_left (sub_ne_zero.mpr heC)
      simp [hZ]
  have hSigma : Commute (diagonal fun i => g (s i)) (sigma s) := Matrix.commute_diagonal _ _
  exact (hSigma.mul_right hP').smul_right _
lemma normalizedProjection_invariant (s : ι → ℝ) (D : Mat (ι:=ι) →ₗ[ℂ] Mat (ι:=ι)) (P : Mat (ι:=ι))
    (hstate : ∀ C, Matrix.trace (sigma s*D C)=Matrix.trace (sigma s*C))
    (hmod : ∀ C, D (P*C)=P*D C) (C : Mat (ι:=ι)) :
    Matrix.trace (normalizedProjection s P*D C)=Matrix.trace (normalizedProjection s P*C) := by
  unfold normalizedProjection
  rw [Matrix.smul_mul,Matrix.smul_mul,Matrix.trace_smul,Matrix.trace_smul,Matrix.mul_assoc,Matrix.mul_assoc,
      ← hmod,hstate]
theorem finite_common_invariant_densities [Nonempty ι]
    (A : Subalgebra ℂ (Mat (ι:=ι))) (s : ι → ℝ) (hs : ∀ i, 0 < s i)
    (htrace : Matrix.trace (sigma s)=1)
    (hstar : ∀ B∈A, Bᴴ∈A) (hinv : ∀ B∈A, scale s B∈A)
    (hA : ∃ B∈A, ¬∃ c : ℂ, B=c • 1)
    (D : Mat (ι:=ι) →ₗ[ℂ] Mat (ι:=ι))
    (hstate : ∀ C, Matrix.trace (sigma s*D C)=Matrix.trace (sigma s*C))
    (hmod : ∀ B∈A, ∀ C, D (B*C)=B*D C) :
    ∃ ρ₁ ρ₀ : Mat (ι:=ι), ρ₁.PosSemidef ∧ ρ₀.PosSemidef ∧
      Matrix.trace ρ₁=1 ∧ Matrix.trace ρ₀=1 ∧ ρ₁≠ρ₀ ∧
      (∀ g : ℝ→ℂ, Commute (diagonal fun i => g (s i)) ρ₁ ∧ Commute (diagonal fun i => g (s i)) ρ₀) ∧
      ∀ C, Matrix.trace (ρ₁*D C)=Matrix.trace (ρ₁*C) ∧ Matrix.trace (ρ₀*D C)=Matrix.trace (ρ₀*C) := by
  obtain ⟨P,hPmem,hcom,hP,hPP,hP0,hP1⟩ := modular_finite_nontrivial_projection A s hs htrace hstar hinv hA
  let Q := 1-P
  have hQmem : Q∈A := A.sub_mem A.one_mem hPmem
  have hcomQ : Commute (sigma s) Q := (Commute.one_right _).sub_right hcom
  obtain ⟨hQ,hQQ⟩ := projection_complement hP hPP
  have hQ0 : Q≠0 := by intro he; exact hP1 (sub_eq_zero.mp he).symm
  obtain ⟨hρP,htrP⟩ := normalizedProjection_density s hs P hcom hP hPP hP0
  obtain ⟨hρQ,htrQ⟩ := normalizedProjection_density s hs Q hcomQ hQ hQQ hQ0
  refine ⟨normalizedProjection s P,normalizedProjection s Q,hρP,hρQ,htrP,htrQ,?_,?_,?_⟩
  · intro he
    have hPp : normalizedProjection s P*P=normalizedProjection s P := by
      rw [normalizedProjection,Matrix.smul_mul,Matrix.mul_assoc,hPP]
    have hQp : normalizedProjection s Q*P=0 := by
      have hQP : Q*P=0 := by unfold Q; rw [Matrix.sub_mul,Matrix.one_mul,hPP,sub_self]
      rw [normalizedProjection,Matrix.smul_mul,Matrix.mul_assoc,hQP,Matrix.mul_zero,smul_zero]
    have hzero := hPp.symm.trans ((congrArg (fun M : Mat (ι:=ι) => M*P) he).trans hQp)
    rw [hzero,Matrix.trace_zero] at htrP
    norm_num at htrP
  · intro g
    exact ⟨normalizedProjection_commute_diagonal s P hcom g,normalizedProjection_commute_diagonal s Q hcomQ g⟩
  · intro C
    exact ⟨normalizedProjection_invariant s D P hstate (hmod P hPmem) C,
      normalizedProjection_invariant s D Q hstate (hmod Q hQmem) C⟩
#print axioms sigma_projection_pos
#print axioms normalizedProjection_density
#print axioms normalizedProjection_commute_diagonal
#print axioms finite_common_invariant_densities
end GibbsCentral
