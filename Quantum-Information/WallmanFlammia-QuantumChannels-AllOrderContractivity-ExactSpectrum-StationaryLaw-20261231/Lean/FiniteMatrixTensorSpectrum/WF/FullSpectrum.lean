import WF.BlockSpectrum
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
open scoped BigOperators
open Matrix Finset Polynomial
namespace WF
noncomputable section
variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Fintype Ω]

def complexRoot (P : ℝ[X]) (z : ℂ) : Prop := (P.map Complex.ofRealHom).eval z=0

theorem eigenpair_iff_root (A : Matrix ι ι ℝ) (lam : ℂ) :
    (∃ z,Eigenpair A lam z)↔complexRoot A.charpoly lam := by
  unfold complexRoot Eigenpair
  rw [←Matrix.charpoly_map]
  change _ ↔ ((complexify A).charpoly).eval lam=0
  rw [Matrix.eval_charpoly,←Matrix.exists_mulVec_eq_zero_iff]
  have hscalar (z : ι→ℂ) : (Matrix.scalar ι lam).mulVec z=lam•z := by
    funext i
    simp [Matrix.scalar_apply,Matrix.mulVec,dotProduct,Matrix.diagonal_apply,Pi.smul_apply,smul_eq_mul]
  constructor
  · rintro ⟨z,hz,he⟩
    exact ⟨z,hz,by rw [Matrix.sub_mulVec,hscalar,he,sub_self]⟩
  · rintro ⟨z,hz,he⟩
    rw [Matrix.sub_mulVec,hscalar] at he
    exact ⟨z,hz,(sub_eq_zero.mp he).symm⟩

omit [Fintype ι] in
theorem tensor_zero (A : Matrix ι ι ℝ) : tensor 0 A=(1 : Matrix (Index ι 0) (Index ι 0) ℝ) := by
  ext i j
  have he : i=j := Subsingleton.elim _ _
  subst j
  simp [tensor]

omit [Fintype ι] in
theorem tensorMean_zero (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (hw : ∑ o,w o=1) :
    tensorMean 0 w A=1 := by
  unfold tensorMean
  simp_rw [tensor_zero,←Finset.sum_smul,hw,one_smul]

def nontrivialPoly (r : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) : ℝ[X] :=
  ∏ J∈(univ : Finset (Finset (Fin r))).erase ∅,(tensorMean J.card w A).charpoly

theorem full_charpoly_split [Nonempty ι] (r : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (b : Ω→ι→ℝ) (hw : ∑ o,w o=1) :
    (fullMean r w A b).charpoly=(X-1)*nontrivialPoly r w A := by
  rw [full_charpoly_factor,←Finset.mul_prod_erase _ _ (mem_univ (∅ : Finset (Fin r)))]
  unfold nontrivialPoly
  simp [tensorMean_zero w A hw,Matrix.charpoly_one]

theorem nontrivial_root_iff (r : ℕ) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) (lam : ℂ) :
    complexRoot (nontrivialPoly r w A) lam ↔ ∃ J : Finset (Fin r), J≠∅ ∧ ∃ z,Eigenpair (tensorMean J.card w A) lam z := by
  unfold complexRoot nontrivialPoly
  change (Polynomial.eval lam ((Polynomial.mapRingHom Complex.ofRealHom) (∏ J∈(univ : Finset (Finset (Fin r))).erase ∅,(tensorMean J.card w A).charpoly))=0) ↔ _
  rw [map_prod,Polynomial.eval_prod,Finset.prod_eq_zero_iff]
  simp only [Finset.mem_erase,Finset.mem_univ,and_true]
  change (∃ J : Finset (Fin r), J≠∅ ∧ complexRoot (tensorMean J.card w A).charpoly lam) ↔ _
  simp_rw [←eigenpair_iff_root]

theorem scalar_eigenpair {f : ℝ} {lam : ℂ} {z : ι→ℂ}
    (h : Eigenpair (f•(1 : Matrix ι ι ℝ)) lam z) : lam=(f:ℂ) := by
  have he : (complexify (f•(1 : Matrix ι ι ℝ))).mulVec z=(f:ℂ)•z := by
    have hh : complexify (f•(1 : Matrix ι ι ℝ))=(f:ℂ)•(1 : Matrix ι ι ℂ) := by
      ext i j
      by_cases hij : i=j <;> simp [complexify,Matrix.smul_apply,smul_eq_mul,hij]
    rw [hh,Matrix.smul_mulVec,Matrix.one_mulVec]
  have he' := h.2
  rw [he] at he'
  obtain ⟨i,hi⟩ : ∃ i,z i≠0 := by
    by_contra! hn
    exact h.1 (funext hn)
  exact (mul_right_cancel₀ hi (congrFun he' i)).symm

theorem scalar_eigenpair_exists [Nonempty ι] (f : ℝ) : ∃ z : ι→ℂ,Eigenpair (f•(1 : Matrix ι ι ℝ)) (f:ℂ) z := by
  refine ⟨fun _=>1,?_,?_⟩
  · obtain ⟨i⟩ := ‹Nonempty ι›
    intro he
    have hh := congrFun he i
    simp at hh
  · have hh : complexify (f•(1 : Matrix ι ι ℝ))=(f:ℂ)•(1 : Matrix ι ι ℂ) := by
      ext i j
      by_cases hij : i=j <;> simp [complexify,Matrix.smul_apply,smul_eq_mul,hij]
    rw [hh,Matrix.smul_mulVec,Matrix.one_mulVec]

theorem exact_design_full_root_bound (r : ℕ) (hr : 2≤r) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) [Nonempty ι]
    (hw : ∀ o,0≤w o) {u f C : ℝ} (hu : 0≤u) (hC : 0≤C)
    (hp : ∀ m (p : Index Ω m),OpBound (wordProduct A m p) C)
    (hl : IsotropicLeft w A u) (hR : IsotropicRight w A u) (hf : matrixMean w A=f•1) :
    (∀ lam,complexRoot (nontrivialPoly r w A) lam→ ‖lam‖≤max |f| u) ∧
      complexRoot (nontrivialPoly r w A) (f:ℂ) ∧ complexRoot (nontrivialPoly r w A) (u:ℂ) := by
  refine ⟨?_,?_,?_⟩
  · intro lam h
    obtain ⟨J,hJ,z,hz⟩ := (nontrivial_root_iff r w A lam).mp h
    have hcard : 0<J.card := card_pos.mpr (nonempty_iff_ne_empty.mpr hJ)
    by_cases h1 : J.card=1
    · have hroot := (eigenpair_iff_root (tensorMean J.card w A) lam).mp ⟨z,hz⟩
      rw [h1,tensorMean_one_scalar w A hf] at hroot
      obtain ⟨zz,hzz⟩ := (eigenpair_iff_root _ _).mpr hroot
      rw [scalar_eigenpair hzz]
      simp [Complex.norm_real]
    · exact (exact_design_eigen_upper J.card (by omega) w A hw hu hC hp hl hz).trans (le_max_right |f| u)
  · apply (nontrivial_root_iff r w A (f:ℂ)).mpr
    let k : Fin r := ⟨0,by omega⟩
    refine ⟨{k},by simp,?_⟩
    rw [card_singleton,tensorMean_one_scalar w A hf]
    exact scalar_eigenpair_exists f
  · apply (nontrivial_root_iff r w A (u:ℂ)).mpr
    let k : Fin r := ⟨0,by omega⟩
    let l : Fin r := ⟨1,by omega⟩
    have hkl : k≠l := by intro h;have he := congrArg Fin.val h;change 0=1 at he;omega
    refine ⟨{k,l},by simp,?_⟩
    rw [card_pair hkl]
    exact ⟨_,eigenpair_delta hR⟩

def rootMaximum (P : ℝ[X]) (q : ℝ) : Prop :=
  (∀ lam,complexRoot P lam→ ‖lam‖≤q) ∧ ∃ lam,complexRoot P lam ∧ ‖lam‖=q

theorem exact_design_rootMaximum (r : ℕ) (hr : 2≤r) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ) [Nonempty ι]
    (hw : ∀ o,0≤w o) {u f C : ℝ} (hu : 0≤u) (hC : 0≤C)
    (hp : ∀ m (p : Index Ω m),OpBound (wordProduct A m p) C)
    (hl : IsotropicLeft w A u) (hR : IsotropicRight w A u) (hf : matrixMean w A=f•1) :
    rootMaximum (nontrivialPoly r w A) (max |f| u) := by
  obtain ⟨hb,hfroot,huroot⟩ := exact_design_full_root_bound r hr w A hw hu hC hp hl hR hf
  refine ⟨hb,?_⟩
  by_cases h : |f|≤u
  · exact ⟨(u:ℂ),huroot,by simp [max_eq_right h,Complex.norm_real,abs_of_nonneg hu]⟩
  · exact ⟨(f:ℂ),hfroot,by simp [max_eq_left (le_of_not_ge h),Complex.norm_real]⟩

theorem general_full_rootMaximum (r : ℕ) (hr : 2≤r) (w : Ω→ℝ) (A : Ω→Matrix ι ι ℝ)
    [Nonempty ι] (hw : ∀ o,0≤w o) {s₁ s₂ C : ℝ}
    (h₂nonneg : 0≤s₂) (hC : 0≤C)
    (hp : ∀ m (p : Index Ω m),OpBound (wordProduct A m p) C)
    (h₁max : rootMaximum (tensorMean 1 w A).charpoly s₁)
    (h₂max : rootMaximum (tensorMean 2 w A).charpoly s₂)
    (hEnv : ∀ q : ℝ,s₂<q→∃ K≥0,∀ m,OpBound ((tensorMean 2 w A)^m) (K*q^m)) :
    rootMaximum (nontrivialPoly r w A) (max s₁ s₂) := by
  constructor
  · intro lam h
    obtain ⟨J,hJ,z,hz⟩ := (nontrivial_root_iff r w A lam).mp h
    have hc : 0<J.card := card_pos.mpr (nonempty_iff_ne_empty.mpr hJ)
    by_cases h1 : J.card=1
    · have hroot := (eigenpair_iff_root (tensorMean J.card w A) lam).mp ⟨z,hz⟩
      rw [h1] at hroot
      exact (h₁max.1 _ hroot).trans (le_max_left _ _)
    · have he : ‖lam‖≤s₂ := by
        by_contra! hn
        let q := (‖lam‖+s₂)/2
        have hq : s₂<q := by dsimp [q];linarith
        obtain ⟨K,hK,hBound⟩ := hEnv q hq
        have hu := higher_eigen_rate J.card (by omega) w A hw (h₂nonneg.trans hq.le) hC hK hp hBound hz
        dsimp [q] at hu
        linarith
      exact he.trans (le_max_right _ _)
  · by_cases h : s₁≤s₂
    · obtain ⟨lam,hroot,he⟩ := h₂max.2
      let k : Fin r := ⟨0,by omega⟩
      let l : Fin r := ⟨1,by omega⟩
      have hkl : k≠l := by intro h;have he := congrArg Fin.val h;change 0=1 at he;omega
      refine ⟨lam,(nontrivial_root_iff r w A lam).mpr ⟨{k,l},by simp,?_⟩,by rwa [max_eq_right h]⟩
      rw [card_pair hkl]
      exact (eigenpair_iff_root _ _).mpr hroot
    · obtain ⟨lam,hroot,he⟩ := h₁max.2
      let k : Fin r := ⟨0,by omega⟩
      refine ⟨lam,(nontrivial_root_iff r w A lam).mpr ⟨{k},by simp,?_⟩,by rwa [max_eq_left (le_of_not_ge h)]⟩
      rw [card_singleton]
      exact (eigenpair_iff_root _ _).mpr hroot

theorem rootMaximum_strict_contractivity {P : ℝ[X]} {q : ℝ} (h : rootMaximum P q) :
    (∀ lam,complexRoot P lam→ ‖lam‖<1) ↔ q<1 := by
  constructor
  · intro hlt
    obtain ⟨lam,hr,he⟩ := h.2
    rw [←he]
    exact hlt _ hr
  · intro hq lam hr
    exact (h.1 _ hr).trans_lt hq

end
end WF

#print axioms WF.complexRoot
#print axioms WF.eigenpair_iff_root
#print axioms WF.tensor_zero
#print axioms WF.tensorMean_zero
#print axioms WF.nontrivialPoly
#print axioms WF.full_charpoly_split
#print axioms WF.nontrivial_root_iff
#print axioms WF.scalar_eigenpair
#print axioms WF.scalar_eigenpair_exists
#print axioms WF.exact_design_full_root_bound
#print axioms WF.rootMaximum
#print axioms WF.exact_design_rootMaximum
#print axioms WF.general_full_rootMaximum
#print axioms WF.rootMaximum_strict_contractivity
