import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Complex.Polynomial.Basic
import Bipartite
open scoped BigOperators Matrix ComplexOrder MatrixOrder
namespace HornPatterns
noncomputable section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
theorem psd_perron [Nonempty ι] (A : Matrix ι ι C) (hA : A.PosSemidef) : Perron _ A := by
  classical
  obtain ⟨k,hk,hr⟩ := Finset.exists_max_image (Finset.univ : Finset ι) hA.isHermitian.eigenvalues Finset.univ_nonempty
  let r := hA.isHermitian.eigenvalues k
  refine ⟨r,hA.eigenvalues_nonneg k,(hermitian_eigen_iff A hA.isHermitian _).mpr ⟨k,rfl⟩,?_⟩
  intro l hl
  obtain ⟨i,hi⟩ := (hermitian_eigen_iff A hA.isHermitian l).mp hl
  rw [hi,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (hA.eigenvalues_nonneg i)]
  exact hr i (Finset.mem_univ i)
theorem psd_factor (B : Matrix ι ι C) (hB : B.PosSemidef) :
    ∃ R : Matrix ι ι C, B = Rᴴ * R := by
  let U := (hB.isHermitian.eigenvectorUnitary : Matrix ι ι C)
  let S := Matrix.diagonal (fun i => (Real.sqrt (hB.isHermitian.eigenvalues i):C))
  have hS : Sᴴ = S := by
    unfold S
    rw [Matrix.diagonal_conjTranspose]
    simp
  have hS2 : S*S = Matrix.diagonal (RCLike.ofReal ∘ hB.isHermitian.eigenvalues) := by
    unfold S
    rw [Matrix.diagonal_mul_diagonal]
    congr
    funext i
    change (↑(Real.sqrt (hB.isHermitian.eigenvalues i)):C) * ↑(Real.sqrt (hB.isHermitian.eigenvalues i)) = ↑(hB.isHermitian.eigenvalues i)
    rw [← Complex.ofReal_mul,Real.mul_self_sqrt (hB.eigenvalues_nonneg i)]
  refine ⟨S*Uᴴ,?_⟩
  rw [Matrix.conjTranspose_mul,Matrix.conjTranspose_conjTranspose,hS,Matrix.mul_assoc,← Matrix.mul_assoc S S Uᴴ,hS2]
  have H := hB.isHermitian.spectral_theorem
  rw [Unitary.conjStarAlgAut_apply,Matrix.star_eq_conjTranspose] at H
  simpa [U,Matrix.mul_assoc] using H
theorem psd_product_nonnegative_eigen (B D : Matrix ι ι C) (hB : B.PosSemidef) (hD : D.PosSemidef)
  (l : C) (hl : Eigen ι (B*D) l) : ∃ r : ℝ, 0 ≤ r ∧ l = (r:C) := by
  obtain ⟨R,hR⟩ := psd_factor B hB
  have HP := hD.mul_mul_conjTranspose_same R
  have Hchar : (B*D).charpoly = (R*D*Rᴴ).charpoly := by
    rw [hR,Matrix.mul_assoc,Matrix.charpoly_mul_comm]
  have HE := (eigen_iff_charpoly (B*D) l).mp hl
  rw [Hchar] at HE
  obtain ⟨i,hi⟩ := (hermitian_eigen_iff _ HP.isHermitian l).mp ((eigen_iff_charpoly _ l).mpr HE)
  exact ⟨_,HP.eigenvalues_nonneg i,hi⟩
def twoCycle (B D : Matrix ι ι C) : Matrix (ι⊕ι) (ι⊕ι) C := Matrix.fromBlocks 0 B D 0
omit [DecidableEq ι] in
theorem twoCycle_apply (B D : Matrix ι ι C) (v : ι⊕ι → C) :
  (twoCycle B D).mulVec v = Sum.elim (B.mulVec (v ∘ Sum.inr)) (D.mulVec (v ∘ Sum.inl)) := by
  simp [twoCycle,Matrix.fromBlocks_mulVec]
omit [DecidableEq ι] in
theorem twoCycle_eigen_nonzero (B D : Matrix ι ι C) (l : C) (hl : l≠0)
  (H : Eigen _ (twoCycle B D) l) : Eigen ι (B*D) (l^2) := by
  obtain ⟨v,hv,h⟩ := H
  let x := v ∘ Sum.inl
  let y := v ∘ Sum.inr
  have H1 : B.mulVec y = l • x := by
    funext i
    have hh := congrFun h (Sum.inl i)
    rw [twoCycle_apply] at hh
    exact hh
  have H2 : D.mulVec x = l • y := by
    funext i
    have hh := congrFun h (Sum.inr i)
    rw [twoCycle_apply] at hh
    exact hh
  have hx : x≠0 := by
    intro h0
    rw [h0,Matrix.mulVec_zero] at H2
    have hy := (smul_eq_zero.mp H2.symm).resolve_left hl
    apply hv
    funext p
    cases p with
    | inl i => exact congrFun h0 i
    | inr i => exact congrFun hy i
  exact ⟨x,hx,by rw [← Matrix.mulVec_mulVec,H2,Matrix.mulVec_smul,H1,smul_smul,pow_two]⟩
theorem twoCycle_eigen_real (B D : Matrix ι ι C) (hB : B.PosSemidef) (hD : D.PosSemidef)
  (l : C) (H : Eigen _ (twoCycle B D) l) : ∃ r : ℝ, l = (r:C) := by
  by_cases hl : l=0
  · exact ⟨0,by simp [hl]⟩
  · obtain ⟨r,hr,he⟩ := psd_product_nonnegative_eigen B D hB hD (l^2) (twoCycle_eigen_nonzero B D l hl H)
    have him := congrArg Complex.im he
    simp [pow_two,Complex.mul_im] at him
    have hRe : l.re=0 ∨ l.im=0 := by
      apply mul_eq_zero.mp
      nlinarith
    have him0 : l.im=0 := by
      rcases hRe with h|h
      · have hre := congrArg Complex.re he
        simp [pow_two,Complex.mul_re,h] at hre
        nlinarith
      · exact h
    exact ⟨l.re,Complex.ext rfl him0⟩
omit [DecidableEq ι] in
theorem twoCycle_eigen_neg (B D : Matrix ι ι C) (l : C)
  (H : Eigen _ (twoCycle B D) l) : Eigen _ (twoCycle B D) (-l) := by
  obtain ⟨v,hv,h⟩ := H
  let x := v ∘ Sum.inl
  let y := v ∘ Sum.inr
  let w := Sum.elim x (-y)
  refine ⟨w,?_,?_⟩
  · intro h0
    apply hv
    funext p
    cases p with
    | inl i => exact congrFun h0 (Sum.inl i)
    | inr i =>
      have hh := congrFun h0 (Sum.inr i)
      change -v (Sum.inr i)=0 at hh
      exact neg_eq_zero.mp hh
  · rw [twoCycle_apply] at h ⊢
    have H1 : B.mulVec y = l • x := by
      funext i
      exact congrFun h (Sum.inl i)
    have H2 : D.mulVec x = l • y := by
      funext i
      exact congrFun h (Sum.inr i)
    funext p
    cases p with
    | inl i =>
      change B.mulVec (-y) i = (-l)*x i
      rw [Matrix.mulVec_neg,H1]
      simp
    | inr i =>
      change D.mulVec x i = (-l)*(-y i)
      rw [H2]
      simp
theorem eigen_max_modulus [Nonempty ι] (A : Matrix ι ι C) :
  ∃ l : C, Eigen ι A l ∧ ∀ z, Eigen ι A z → ‖z‖≤‖l‖ := by
  classical
  have hdeg : A.charpoly.degree ≠ 0 := by
    rw [Polynomial.degree_eq_natDegree A.charpoly_monic.ne_zero,Matrix.charpoly_natDegree_eq_dim]
    exact_mod_cast Fintype.card_ne_zero
  obtain ⟨l,hl⟩ := IsAlgClosed.exists_root A.charpoly hdeg
  have hl' : l ∈ A.charpoly.roots := (Polynomial.mem_roots A.charpoly_monic.ne_zero).mpr hl
  obtain ⟨z,hz,hmax⟩ := Finset.exists_max_image A.charpoly.roots.toFinset norm ⟨l,Multiset.mem_toFinset.mpr hl'⟩
  refine ⟨z,(eigen_iff_charpoly A z).mpr ((Polynomial.mem_roots A.charpoly_monic.ne_zero).mp (Multiset.mem_toFinset.mp hz)),?_⟩
  intro w hw
  exact hmax w (Multiset.mem_toFinset.mpr ((Polynomial.mem_roots A.charpoly_monic.ne_zero).mpr ((eigen_iff_charpoly A w).mp hw)))
theorem loopless_twoCycle_perron [Nonempty ι] (B D : Matrix ι ι C) (hB : B.PosSemidef) (hD : D.PosSemidef) :
  Perron _ (twoCycle B D) := by
  obtain ⟨l,hl,hmax⟩ := eigen_max_modulus (twoCycle B D)
  obtain ⟨r,hr⟩ := twoCycle_eigen_real B D hB hD l hl
  subst l
  by_cases h : 0≤r
  · refine ⟨r,h,hl,?_⟩
    simpa [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg h] using hmax
  · refine ⟨-r,by linarith,by simpa using twoCycle_eigen_neg B D (r:C) hl,?_⟩
    simpa [Complex.norm_real,Real.norm_eq_abs,abs_of_neg (lt_of_not_ge h)] using hmax
variable {κ : Type*} [Fintype κ] [DecidableEq κ]
theorem eigen_triangular (A : Matrix ι ι C) (B : Matrix ι κ C) (D : Matrix κ κ C) (l : C) :
  Eigen (ι⊕κ) (Matrix.fromBlocks A B 0 D) l ↔ Eigen ι A l ∨ Eigen κ D l := by
  rw [eigen_iff_charpoly,Matrix.charpoly_fromBlocks_zero₂₁,Polynomial.eval_mul,mul_eq_zero,
    ← eigen_iff_charpoly,← eigen_iff_charpoly]
theorem perron_triangular (A : Matrix ι ι C) (B : Matrix ι κ C) (D : Matrix κ κ C)
  (hA : Perron ι A) (hD : Perron κ D) : Perron (ι⊕κ) (Matrix.fromBlocks A B 0 D) := by
  obtain ⟨r,hr,hEr,hmaxr⟩ := hA
  obtain ⟨s,hs,hEs,hmaxs⟩ := hD
  by_cases H : r≤s
  · refine ⟨s,hs,(eigen_triangular A B D _).mpr (Or.inr hEs),?_⟩
    intro l hl
    rcases (eigen_triangular A B D l).mp hl with h|h
    · exact (hmaxr l h).trans H
    · exact hmaxs l h
  · refine ⟨r,hr,(eigen_triangular A B D _).mpr (Or.inl hEr),?_⟩
    intro l hl
    rcases (eigen_triangular A B D l).mp hl with h|h
    · exact hmaxr l h
    · exact (hmaxs l h).trans (le_of_not_ge H)
theorem eigen_reindex (e : ι ≃ κ) (A : Matrix ι ι C) (l : C) :
  Eigen κ (Matrix.reindex e e A) l ↔ Eigen ι A l := by
  rw [eigen_iff_charpoly,Matrix.charpoly_reindex,← eigen_iff_charpoly]
theorem perron_reindex (e : ι ≃ κ) (A : Matrix ι ι C) :
  Perron κ (Matrix.reindex e e A) ↔ Perron ι A := by
  simp only [Perron,eigen_reindex]
omit [DecidableEq κ] in
theorem eigen_zero_only (l : C) (h : Eigen κ (0:Matrix κ κ C) l) : l=0 := by
  obtain ⟨v,hv,H⟩ := h
  rw [Matrix.zero_mulVec] at H
  exact (smul_eq_zero.mp H.symm).resolve_right hv
theorem nonperron_zero_extension [Nonempty ι] (A : Matrix ι ι C) (H : ¬Perron ι A) :
  ¬Perron (ι⊕κ) (Matrix.fromBlocks A (0:Matrix ι κ C) 0 (0:Matrix κ κ C)) := by
  rintro ⟨r,hr,hE,hmax⟩
  have hmaxA : ∀ l, Eigen ι A l → ‖l‖≤r := fun l hl =>
    hmax l ((eigen_triangular A 0 0 _).mpr (Or.inl hl))
  apply H
  refine ⟨r,hr,?_,hmaxA⟩
  rcases (eigen_triangular A 0 0 _).mp hE with h|h
  · exact h
  · have hr0 := eigen_zero_only _ h
    obtain ⟨l,hl,H⟩ := eigen_max_modulus A
    have hn := hmaxA l hl
    have r0 : r=0 := Complex.ofReal_eq_zero.mp hr0
    rw [r0] at hn ⊢
    have hl0 : l=0 := norm_le_zero_iff.mp hn
    simpa [hl0] using hl
def inclusionMatrix (e : ι ↪ κ) : Matrix κ ι C := fun i j => if i=e j then 1 else 0
def embedMatrix (e : ι ↪ κ) (A : Matrix ι ι C) : Matrix κ κ C :=
  inclusionMatrix e * A * (inclusionMatrix e)ᴴ
omit [Fintype ι] in
theorem inclusion_isometry (e : ι ↪ κ) : (inclusionMatrix e)ᴴ * inclusionMatrix e = 1 := by
  classical
  ext i j
  by_cases he : i=j
  · subst j
    simp [inclusionMatrix,Matrix.conjTranspose_apply,Matrix.mul_apply]
  · have hneq : e i ≠ e j := fun h => he (e.injective h)
    simp [inclusionMatrix,Matrix.conjTranspose_apply,Matrix.mul_apply,Matrix.one_apply_ne he,Ne.symm hneq]
omit [Fintype κ] in
theorem embed_entry (e : ι ↪ κ) (A : Matrix ι ι C) (i j : ι) : embedMatrix e A (e i) (e j) = A i j := by
  simp [embedMatrix,inclusionMatrix,Matrix.mul_apply,Matrix.conjTranspose_apply,e.injective.eq_iff]
omit [DecidableEq ι] [Fintype κ] in
theorem embed_entry_zero_left (e : ι ↪ κ) (A : Matrix ι ι C) (i j : κ)
  (h : i ∉ Set.range e) : embedMatrix e A i j = 0 := by
  have H : ∀ k : ι, i ≠ e k := fun k hk => h ⟨k,hk.symm⟩
  simp [embedMatrix,inclusionMatrix,Matrix.mul_apply,H]
omit [DecidableEq ι] [Fintype κ] in
theorem embed_entry_zero_right (e : ι ↪ κ) (A : Matrix ι ι C) (i j : κ)
  (h : j ∉ Set.range e) : embedMatrix e A i j = 0 := by
  have H : ∀ k : ι, j ≠ e k := fun k hk => h ⟨k,hk.symm⟩
  simp [embedMatrix,inclusionMatrix,Matrix.mul_apply,Matrix.conjTranspose_apply,H]
omit [DecidableEq ι] in
theorem embed_psd (e : ι ↪ κ) (A : Matrix ι ι C) (hA : A.PosSemidef) :
  (embedMatrix e A).PosSemidef := hA.mul_mul_conjTranspose_same _
theorem embed_charpoly (e : ι ↪ κ) (A : Matrix ι ι C) :
  (embedMatrix e A).charpoly = Polynomial.X^(Fintype.card κ-Fintype.card ι)*A.charpoly := by
  rw [embedMatrix,Matrix.charpoly_mul_comm_of_le _ _ (Fintype.card_le_of_injective e e.injective),
    ← Matrix.mul_assoc,inclusion_isometry,Matrix.one_mul]
theorem embed_eigen_forward (e : ι ↪ κ) (A : Matrix ι ι C) (l : C) :
  Eigen ι A l → Eigen κ (embedMatrix e A) l := by
  rw [eigen_iff_charpoly,eigen_iff_charpoly,embed_charpoly,Polynomial.eval_mul]
  intro h
  rw [h,mul_zero]
theorem embed_eigen_nonzero (e : ι ↪ κ) (A : Matrix ι ι C) (l : C) (hl : l≠0) :
  Eigen κ (embedMatrix e A) l ↔ Eigen ι A l := by
  rw [eigen_iff_charpoly,eigen_iff_charpoly,embed_charpoly,Polynomial.eval_mul,Polynomial.eval_pow,Polynomial.eval_X,mul_eq_zero]
  exact or_iff_right (pow_ne_zero _ hl)
theorem embed_nonperron [Nonempty ι] (e : ι ↪ κ) (A : Matrix ι ι C) (h : ¬Perron ι A) :
  ¬Perron κ (embedMatrix e A) := by
  rintro ⟨r,hr,hE,Hmax⟩
  have hmax : ∀ l, Eigen ι A l → ‖l‖≤r := fun l hl => Hmax l (embed_eigen_forward e A l hl)
  apply h
  refine ⟨r,hr,?_,hmax⟩
  by_cases H : r=0
  · obtain ⟨l,hl,Hl⟩ := eigen_max_modulus A
    have hh := hmax l hl
    rw [H] at hh ⊢
    have he : l=0 := norm_le_zero_iff.mp hh
    simpa [he] using hl
  · exact (embed_eigen_nonzero e A (r:C) (by exact_mod_cast H)).mp hE
variable {V W V' W' : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]
  [Fintype V'] [DecidableEq V'] [Fintype W'] [DecidableEq W']
def blockAt (A : Matrix (V×W) (V×W) C) (i j : V) : Matrix W W C := fun p q => A (i,p) (j,q)
def BlockFamily (R : V → V → Prop) (A : Matrix (V×W) (V×W) C) : Prop :=
  (∀ i j, (blockAt A i j).PosSemidef) ∧ (∀ i j, ¬R i j → blockAt A i j=0)
def productEmbed (e : V ↪ V') (f : W ↪ W') : V×W ↪ V'×W' :=
  ⟨fun p => (e p.1,f p.2),fun _ _ h => Prod.ext (e.injective (congrArg Prod.fst h)) (f.injective (congrArg Prod.snd h))⟩
omit [Fintype V'] [Fintype W'] in
theorem block_embed_present (e : V ↪ V') (f : W ↪ W')
  (A : Matrix (V×W) (V×W) C) (i j : V) :
  blockAt (embedMatrix (productEmbed e f) A) (e i) (e j) = embedMatrix f (blockAt A i j) := by
  classical
  ext p q
  by_cases hp : p ∈ Set.range f
  · obtain ⟨p0,rfl⟩ := hp
    by_cases hq : q ∈ Set.range f
    · obtain ⟨q0,rfl⟩ := hq
      change embedMatrix (productEmbed e f) A ((productEmbed e f) (i,p0)) ((productEmbed e f) (j,q0)) =
        embedMatrix f (blockAt A i j) (f p0) (f q0)
      rw [embed_entry,embed_entry]
      rfl
    · have hh : (e j,q) ∉ Set.range (productEmbed e f) := by
        rintro ⟨w,he⟩
        exact hq ⟨w.2,congrArg Prod.snd he⟩
      change embedMatrix (productEmbed e f) A (e i,f p0) (e j,q) =
        embedMatrix f (blockAt A i j) (f p0) q
      rw [embed_entry_zero_right _ _ _ _ hh,embed_entry_zero_right _ _ _ _ hq]
  · have hh : (e i,p) ∉ Set.range (productEmbed e f) := by
      rintro ⟨w,he⟩
      exact hp ⟨w.2,congrArg Prod.snd he⟩
    change embedMatrix (productEmbed e f) A (e i,p) (e j,q) =
      embedMatrix f (blockAt A i j) p q
    rw [embed_entry_zero_left _ _ _ _ hh,embed_entry_zero_left _ _ _ _ hp]
omit [DecidableEq V] [DecidableEq W] [Fintype V'] [Fintype W'] in
theorem block_embed_absent_left (e : V ↪ V') (f : W ↪ W')
  (A : Matrix (V×W) (V×W) C) (i j : V') (hi : i∉Set.range e) :
  blockAt (embedMatrix (productEmbed e f) A) i j = 0 := by
  ext p q
  exact embed_entry_zero_left _ _ _ _ (by
    rintro ⟨w,he⟩
    exact hi ⟨w.1,congrArg Prod.fst he⟩)
omit [DecidableEq V] [DecidableEq W] [Fintype V'] [Fintype W'] in
theorem block_embed_absent_right (e : V ↪ V') (f : W ↪ W')
  (A : Matrix (V×W) (V×W) C) (i j : V') (hj : j∉Set.range e) :
  blockAt (embedMatrix (productEmbed e f) A) i j = 0 := by
  ext p q
  exact embed_entry_zero_right _ _ _ _ (by
    rintro ⟨w,he⟩
    exact hj ⟨w.1,congrArg Prod.fst he⟩)
omit [Fintype V'] in
theorem embed_blockFamily (R : V→V→Prop) (R' : V'→V'→Prop)
  (e : V ↪ V') (f : W ↪ W') (he : ∀ i j, R i j → R' (e i) (e j))
  (A : Matrix (V×W) (V×W) C) (hA : BlockFamily R A) :
  BlockFamily R' (embedMatrix (productEmbed e f) A) := by
  classical
  constructor
  · intro i j
    by_cases hi : i∈Set.range e
    · obtain ⟨i0,rfl⟩ := hi
      by_cases hj : j∈Set.range e
      · obtain ⟨j0,rfl⟩ := hj
        rw [block_embed_present]
        exact embed_psd _ _ (hA.1 i0 j0)
      · rw [block_embed_absent_right _ _ _ _ _ hj]
        exact Matrix.PosSemidef.zero
    · rw [block_embed_absent_left _ _ _ _ _ hi]
      exact Matrix.PosSemidef.zero
  · intro i j hR
    by_cases hi : i∈Set.range e
    · obtain ⟨i0,rfl⟩ := hi
      by_cases hj : j∈Set.range e
      · obtain ⟨j0,rfl⟩ := hj
        rw [block_embed_present,hA.2 i0 j0 (fun h => hR (he i0 j0 h))]
        simp [embedMatrix]
      · exact block_embed_absent_right _ _ _ _ _ hj
    · exact block_embed_absent_left _ _ _ _ _ hi
theorem support_counterexample_transfer [Nonempty V] [Nonempty W] (R : V→V→Prop) (R' : V'→V'→Prop)
  (e : V ↪ V') (f : W ↪ W') (he : ∀ i j, R i j → R' (e i) (e j))
  (A : Matrix (V×W) (V×W) C) (hA : BlockFamily R A) (hbad : ¬Perron _ A) :
  ∃ A' : Matrix (V'×W') (V'×W') C, BlockFamily R' A' ∧ ¬Perron _ A' :=
  ⟨_,embed_blockFamily R R' e f he A hA,embed_nonperron (productEmbed e f) A hbad⟩
end
end HornPatterns



#print axioms HornPatterns.psd_perron
#print axioms HornPatterns.psd_factor
#print axioms HornPatterns.psd_product_nonnegative_eigen
#print axioms HornPatterns.twoCycle
#print axioms HornPatterns.twoCycle_apply
#print axioms HornPatterns.twoCycle_eigen_nonzero
#print axioms HornPatterns.twoCycle_eigen_real
#print axioms HornPatterns.twoCycle_eigen_neg
#print axioms HornPatterns.eigen_max_modulus
#print axioms HornPatterns.loopless_twoCycle_perron
#print axioms HornPatterns.eigen_triangular
#print axioms HornPatterns.perron_triangular
#print axioms HornPatterns.eigen_reindex
#print axioms HornPatterns.perron_reindex
#print axioms HornPatterns.eigen_zero_only
#print axioms HornPatterns.nonperron_zero_extension
#print axioms HornPatterns.inclusionMatrix
#print axioms HornPatterns.embedMatrix
#print axioms HornPatterns.inclusion_isometry
#print axioms HornPatterns.embed_entry
#print axioms HornPatterns.embed_entry_zero_left
#print axioms HornPatterns.embed_entry_zero_right
#print axioms HornPatterns.embed_psd
#print axioms HornPatterns.embed_charpoly
#print axioms HornPatterns.embed_eigen_forward
#print axioms HornPatterns.embed_eigen_nonzero
#print axioms HornPatterns.embed_nonperron
#print axioms HornPatterns.blockAt
#print axioms HornPatterns.BlockFamily
#print axioms HornPatterns.productEmbed
#print axioms HornPatterns.block_embed_present
#print axioms HornPatterns.block_embed_absent_left
#print axioms HornPatterns.block_embed_absent_right
#print axioms HornPatterns.embed_blockFamily
#print axioms HornPatterns.support_counterexample_transfer
