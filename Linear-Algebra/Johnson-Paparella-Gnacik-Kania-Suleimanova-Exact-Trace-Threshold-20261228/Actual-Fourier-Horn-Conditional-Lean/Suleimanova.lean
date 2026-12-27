import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Convex.DoublyStochasticMatrix
import Mathlib.Tactic

noncomputable section
open scoped BigOperators
namespace Suleimanova

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem sum_partition (f : ι → ℝ) (A : Finset ι) :
    (∑ i ∈ A, f i) + ∑ i ∈ Aᶜ, f i = ∑ i, f i :=
  Finset.sum_add_sum_compl A f

omit [Fintype ι] in
theorem sum_lower_with_extreme (A : Finset ι) (b : ι → ℝ) (u : ι)
    (hu : u ∈ A) (t : ℝ) (ht : ∀ i ∈ A, t ≤ b i) :
    b u + ((A.card : ℝ)-1)*t ≤ ∑ i ∈ A, b i := by
  have h := Finset.sum_le_sum (s:=A.erase u) (f:=fun _ => t)
    (g:=b) (fun i hi => ht i (Finset.mem_of_mem_erase hi))
  rw [Finset.sum_const, nsmul_eq_mul, Finset.card_erase_of_mem hu] at h
  have hp : 0 < A.card := Finset.card_pos.mpr ⟨u,hu⟩
  rw [Nat.cast_sub (by omega : 1 ≤ A.card)] at h
  norm_num at h
  have he := Finset.sum_erase_add A b hu
  linarith

omit [Fintype ι] in
theorem sum_upper_with_extreme (A : Finset ι) (b : ι → ℝ) (u : ι)
    (hu : u ∈ A) (t : ℝ) (ht : ∀ i ∈ A, b i ≤ t) :
    (∑ i ∈ A, b i) ≤ b u + ((A.card : ℝ)-1)*t := by
  have h := sum_lower_with_extreme A (fun i => -b i) u hu (-t)
    (fun i hi => by linarith [ht i hi])
  simp only [Finset.sum_neg_distrib] at h
  linarith

theorem split_excess_bound (b : ι → ℝ) (A : Finset ι) (u v : ι)
    (hu : u ∈ A) (hv : v ∈ Aᶜ) (t : ℝ)
    (hA : ∀ i ∈ A, t ≤ b i) (hB : ∀ i ∈ Aᶜ, b i ≤ t) :
    (min (A.card : ℝ) (Aᶜ.card : ℝ))*(b u-b v) ≤
      (Aᶜ.card : ℝ)*(∑ i ∈ A, b i) - (A.card : ℝ)*(∑ i ∈ Aᶜ, b i) := by
  have hl := sum_lower_with_extreme A b u hu t hA
  have hr := sum_upper_with_extreme Aᶜ b v hv t hB
  have h1 : 0 ≤ b u - t := sub_nonneg.mpr (hA u hu)
  have h2 : 0 ≤ t - b v := sub_nonneg.mpr (hB v hv)
  have h3 := mul_le_mul_of_nonneg_right (min_le_right (A.card : ℝ) (Aᶜ.card : ℝ)) h1
  have h4 := mul_le_mul_of_nonneg_right (min_le_left (A.card : ℝ) (Aᶜ.card : ℝ)) h2
  have h5 := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg (α:=ℝ) Aᶜ.card)
  have h6 := mul_le_mul_of_nonneg_left hr (Nat.cast_nonneg (α:=ℝ) A.card)
  nlinarith

def majorized (x b : ι → ℝ) : Prop :=
  (∑ i, x i) = ∑ i, b i ∧
  ∀ A : Finset ι, ∃ B : Finset ι, B.card=A.card ∧
    (∑ i ∈ A, x i) ≤ ∑ i ∈ B, b i

theorem near_mean_subset (x : ι → ℝ) (A : Finset ι) (μ R : ℝ)
    (hs : (∑ i, x i) = (Fintype.card ι : ℝ)*μ)
    (hx : ∀ i, |x i - μ| ≤ R) :
    (∑ i ∈ A, x i) - (A.card : ℝ)*μ ≤ min (A.card : ℝ) (Aᶜ.card : ℝ)*R := by
  have h1 := Finset.sum_le_sum (s:=A) (f:=x) (g:=fun _ => μ+R)
    (fun i _ => by linarith [(abs_le.mp (hx i)).2])
  have h2 := Finset.sum_le_sum (s:=Aᶜ) (f:=fun _ => μ-R) (g:=x)
    (fun i _ => by linarith [(abs_le.mp (hx i)).1])
  rw [Finset.sum_const,nsmul_eq_mul] at h1 h2
  have hp := sum_partition x A
  have hc : (A.card : ℝ)+(Aᶜ.card : ℝ) = Fintype.card ι := by
    exact_mod_cast (Finset.card_add_card_compl A)
  rw [hs,← hc] at hp
  rcases le_total A.card Aᶜ.card with h|h
  · rw [min_eq_left (by exact_mod_cast h)]
    linarith
  · rw [min_eq_right (by exact_mod_cast h)]
    nlinarith

theorem exists_top_set (b : ι → ℝ) (A : Finset ι) :
    ∃ B : Finset ι, B.card=A.card ∧ ∀ i ∈ B, ∀ j ∈ Bᶜ, b j ≤ b i := by
  let S := Finset.univ.filter (fun B : Finset ι => B.card=A.card)
  have hS : S.Nonempty := ⟨A,by simp [S]⟩
  obtain ⟨B,hB,hmax⟩ := S.exists_max_image (fun B => ∑ i ∈ B, b i) hS
  have hc : B.card=A.card := by simpa [S] using hB
  refine ⟨B,hc,?_⟩
  intro i hi j hj
  have hj' : j ∉ B := by simpa using hj
  let C := insert j (B.erase i)
  have hn : j ∉ B.erase i := fun h => hj' (Finset.mem_of_mem_erase h)
  have hC : C ∈ S := by
    simp [S,C,Finset.card_insert_of_notMem hn,Finset.card_erase_of_mem hi,hc]
    have hp : 0 < B.card := Finset.card_pos.mpr ⟨i,hi⟩
    omega
  have h := hmax C hC
  rw [show C=insert j (B.erase i) from rfl,Finset.sum_insert hn] at h
  have he := Finset.sum_erase_add B b hi
  linarith

theorem near_mean_majorization (x b : ι → ℝ) (u v : ι)
    (hmax : ∀ i, b i ≤ b u) (hmin : ∀ i, b v ≤ b i)
    (hs : (∑ i, x i) = ∑ i, b i)
    (hx : ∀ i, |x i - (∑ j, b j)/(Fintype.card ι : ℝ)| ≤
        (b u-b v)/(Fintype.card ι : ℝ)) :
    majorized x b := by
  classical
  let μ := (∑ j, b j)/(Fintype.card ι : ℝ)
  let R := b u-b v
  have hN : 0 < (Fintype.card ι : ℝ) := by
    haveI : Nonempty ι := ⟨u⟩
    exact_mod_cast Fintype.card_pos
  have hμ : (Fintype.card ι : ℝ)*μ = ∑ j, b j := by
    dsimp [μ]
    field_simp
  refine ⟨hs,?_⟩
  intro A
  by_cases hA : A.Nonempty
  · by_cases hAc : Aᶜ.Nonempty
    · obtain ⟨B,hB,hsep⟩ := exists_top_set b A
      have hBn : B.Nonempty := Finset.card_pos.mp (hB ▸ Finset.card_pos.mpr hA)
      have hBc : Bᶜ.Nonempty := by
        apply Finset.card_pos.mp
        rw [Finset.card_compl,hB,← Finset.card_compl]
        exact Finset.card_pos.mpr hAc
      obtain ⟨i,hi,hi_max⟩ := B.exists_max_image b hBn
      obtain ⟨j,hj,hj_min⟩ := Bᶜ.exists_min_image b hBc
      obtain ⟨k,hk,hk_max⟩ := Bᶜ.exists_max_image b hBc
      have hiu : b i=b u := by
        apply le_antisymm (hmax i)
        by_cases hu : u ∈ B
        · exact hi_max u hu
        · exact hsep i hi u (by simpa)
      have hjv : b j=b v := by
        apply le_antisymm _ (hmin j)
        by_cases hv : v ∈ B
        · exact hsep v hv j hj
        · exact hj_min v (by simpa)
      have he := split_excess_bound b B i j hi hj (b k)
        (fun l hl => hsep l hl k hk) hk_max
      rw [hiu,hjv] at he
      have hxA := near_mean_subset x A μ (R/(Fintype.card ι : ℝ))
        (hs.trans hμ.symm) hx
      have hcA : (A.card : ℝ)+(Aᶜ.card : ℝ)=Fintype.card ι := by
        exact_mod_cast Finset.card_add_card_compl A
      have hcB : (B.card : ℝ)+(Bᶜ.card : ℝ)=Fintype.card ι := by
        exact_mod_cast Finset.card_add_card_compl B
      have hBc' : Bᶜ.card=Aᶜ.card := by simp [Finset.card_compl,hB]
      have hp := sum_partition b B
      rw [←hμ] at hp
      rw [hB,hBc'] at he
      have he' : (Fintype.card ι : ℝ)*((∑ i ∈ B, b i)-(A.card : ℝ)*μ) ≥
          min (A.card : ℝ) (Aᶜ.card : ℝ)*R := by
        dsimp [R]
        rw [← hcA]
        rw [← hcA] at hp
        nlinarith
      have hx' := mul_le_mul_of_nonneg_left hxA hN.le
      have hm : (Fintype.card ι : ℝ)*(min (A.card : ℝ) (Aᶜ.card : ℝ)*(R/(Fintype.card ι : ℝ))) =
          min (A.card : ℝ) (Aᶜ.card : ℝ)*R := by field_simp
      rw [hm] at hx'
      refine ⟨B,hB,?_⟩
      by_contra! hbad
      have hpos := mul_pos hN (sub_pos.mpr hbad)
      nlinarith
    · have hAc' : Aᶜ=∅ := Finset.not_nonempty_iff_eq_empty.mp hAc
      have hAu : A=Finset.univ := by simpa using congrArg (fun s : Finset ι => sᶜ) hAc'
      subst A
      exact ⟨Finset.univ,rfl,hs.le⟩
  · have hAe : A=∅ := Finset.not_nonempty_iff_eq_empty.mp hA
    subst A
    exact ⟨∅,rfl,by simp⟩

theorem odd_zero_sum_square_bound (v : ι → ℝ) (t : ℝ) (k : ℕ)
    (hcard : Fintype.card ι=2*k+1) (ht : 0≤t)
    (hcap : ∀ i, |v i|≤t) (hz : (∑ i, v i)=0) :
    (∑ i, (v i)^2) ≤ (2*(k : ℝ))*t^2 := by
  classical
  let P := Finset.univ.filter (fun i => 0≤v i)
  have hP (i : ι) (hi : i∈P) : 0≤v i := by simpa [P] using hi
  have hN (i : ι) (hi : i∈Pᶜ) : v i≤0 := by
    have hn : ¬0≤v i := by simpa [P] using hi
    linarith
  have ha : ∑ i∈P, |v i| = ∑ i∈P, v i :=
    Finset.sum_congr rfl (fun i hi => abs_of_nonneg (hP i hi))
  have hb : ∑ i∈Pᶜ, |v i| = -(∑ i∈Pᶜ, v i) := by
    rw [← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl (fun i hi => abs_of_nonpos (hN i hi))
  have he := sum_partition v P
  rw [hz] at he
  have ha' : (∑ i∈P, |v i|) = ∑ i∈Pᶜ, |v i| := by linarith
  have hp : (∑ i∈P, |v i|) ≤ (P.card : ℝ)*t := by
    simpa using Finset.sum_le_sum (s:=P) (fun i _ => hcap i)
  have hn : (∑ i∈Pᶜ, |v i|) ≤ (Pᶜ.card : ℝ)*t := by
    simpa using Finset.sum_le_sum (s:=Pᶜ) (fun i _ => hcap i)
  have hc := Finset.card_add_card_compl P
  rw [hcard] at hc
  have hk : P.card≤k ∨ Pᶜ.card≤k := by omega
  have hsmall : (∑ i, |v i|) ≤ 2*(k : ℝ)*t := by
    have hs := sum_partition (fun i => |v i|) P
    rcases hk with hk|hk
    · have hmul := mul_le_mul_of_nonneg_right (show (P.card : ℝ)≤k by exact_mod_cast hk) ht
      linarith
    · have hmul := mul_le_mul_of_nonneg_right (show (Pᶜ.card : ℝ)≤k by exact_mod_cast hk) ht
      linarith
  have hsq : (∑ i, (v i)^2) ≤ ∑ i, t*|v i| := by
    apply Finset.sum_le_sum
    intro i hi
    have hh := mul_le_mul_of_nonneg_right (hcap i) (abs_nonneg (v i))
    rw [← pow_two, sq_abs] at hh
    exact hh
  rw [← Finset.mul_sum] at hsq
  have hm := mul_le_mul_of_nonneg_left hsmall ht
  nlinarith

theorem rank_one_odd_diagonal_obstruction (v : ι → ℝ) (a : ℝ) (k : ℕ)
    (hcard : Fintype.card ι=2*k+1) (hz : (∑ i, v i)=0)
    (hnorm : (∑ i, (v i)^2)=1)
    (hdiag : ∀ i, 0 ≤ (1:ℝ)/(Fintype.card ι : ℝ) - a*(v i)^2) :
    a ≤ (2*(k:ℝ))/(Fintype.card ι : ℝ) := by
  classical
  have hN : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast (show 0<Fintype.card ι by omega)
  by_cases ha : a≤0
  · exact ha.trans (div_nonneg (by positivity) hN.le)
  have hapos : 0<a := lt_of_not_ge ha
  have hne : (Finset.univ : Finset ι).Nonempty := by
    apply Finset.card_pos.mp
    simp
    omega
  obtain ⟨i,hi,hmax⟩ := Finset.univ.exists_max_image (fun i => |v i|) hne
  have h := odd_zero_sum_square_bound v |v i| k hcard (abs_nonneg _) (fun j => hmax j (Finset.mem_univ _)) hz
  rw [hnorm,sq_abs] at h
  have hmul := mul_le_mul_of_nonneg_left h hapos.le
  have hd := hdiag i
  have hd' := mul_le_mul_of_nonneg_left (show a*(v i)^2 ≤ 1/(Fintype.card ι : ℝ) by linarith) (show 0≤2*(k:ℝ) by positivity)
  have he : 2*(k:ℝ)*(1/(Fintype.card ι : ℝ)) = (2*(k:ℝ))/(Fintype.card ι : ℝ) := by ring
  rw [he] at hd'
  nlinarith

section Matrices
open Matrix

theorem psd_entry_le_diag_average (B : Matrix ι ι ℝ) (hB : B.PosSemidef) (i j : ι) :
    2*B i j ≤ B i i + B j j := by
  let x : ι → ℝ := Pi.single i 1 - Pi.single j 1
  have h := hB.dotProduct_mulVec_nonneg x
  have hs : B j i = B i j := by simpa using hB.1.apply i j
  simp only [x,star_trivial,Matrix.mulVec_sub,Matrix.mulVec_single_one,sub_dotProduct,
    dotProduct_sub,single_dotProduct,one_mul,Matrix.col_apply] at h
  linarith

def fromCenteredPSD (B : Matrix ι ι ℝ) : Matrix ι ι ℝ :=
  fun i j => 1/(Fintype.card ι : ℝ)-B i j

theorem fromCenteredPSD_nonneg (B : Matrix ι ι ℝ) (hB : B.PosSemidef)
    (hdiag : ∀ i, B i i ≤ 1/(Fintype.card ι : ℝ)) :
    ∀ i j, 0≤fromCenteredPSD B i j := by
  intro i j
  dsimp [fromCenteredPSD]
  linarith [psd_entry_le_diag_average B hB i j,hdiag i,hdiag j]

omit [DecidableEq ι] in
theorem fromCenteredPSD_symm (B : Matrix ι ι ℝ) (hB : B.PosSemidef) :
    (fromCenteredPSD B).IsHermitian := by
  apply Matrix.IsHermitian.ext_iff.mpr
  intro i j
  have he := hB.1.apply i j
  simpa [fromCenteredPSD] using congrArg (fun z : ℝ => 1/(Fintype.card ι : ℝ)-z) he

omit [DecidableEq ι] in
theorem fromCenteredPSD_rowSum (B : Matrix ι ι ℝ) [Nonempty ι]
    (hB : B *ᵥ (fun _ => (1:ℝ)) = 0) (i : ι) :
    ∑ j, fromCenteredPSD B i j = 1 := by
  have h := congrFun hB i
  simp [Matrix.mulVec,dotProduct] at h
  simp only [fromCenteredPSD,Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  rw [h,sub_zero]
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  field_simp

omit [DecidableEq ι] in
theorem fromCenteredPSD_colSum (B : Matrix ι ι ℝ) [Nonempty ι]
    (hB : B.PosSemidef) (h0 : B *ᵥ (fun _ => (1:ℝ)) = 0) (j : ι) :
    ∑ i, fromCenteredPSD B i j = 1 := by
  have he := fromCenteredPSD_symm B hB
  rw [← fromCenteredPSD_rowSum B h0 j]
  apply Finset.sum_congr rfl
  intro i hi
  simpa using he.apply j i

omit [DecidableEq ι] in
theorem fromCenteredPSD_eigen (B : Matrix ι ι ℝ) (v : ι → ℝ) (a : ℝ)
    (hz : (∑ i, v i)=0) (hv : B *ᵥ v=a • v) :
    fromCenteredPSD B *ᵥ v=(-a) • v := by
  funext i
  have hi := congrFun hv i
  simp only [Matrix.mulVec,dotProduct,Pi.smul_apply,smul_eq_mul] at hi ⊢
  simp only [fromCenteredPSD,sub_mul,Finset.sum_sub_distrib,← Finset.mul_sum,hz,mul_zero,zero_sub,hi]
  ring

theorem fromCenteredPSD_stochastic (B : Matrix ι ι ℝ) [Nonempty ι]
    (hB : B.PosSemidef) (h0 : B *ᵥ (fun _ => (1:ℝ)) = 0)
    (hdiag : ∀ i, B i i ≤ 1/(Fintype.card ι : ℝ)) :
    fromCenteredPSD B ∈ doublyStochastic ℝ ι := by
  exact mem_doublyStochastic_iff_sum.mpr ⟨fromCenteredPSD_nonneg B hB hdiag,
    fromCenteredPSD_rowSum B h0,fromCenteredPSD_colSum B hB h0⟩

theorem fromCenteredPSD_positive (B : Matrix ι ι ℝ) (hB : B.PosSemidef)
    (hdiag : ∀ i, B i i < 1/(Fintype.card ι : ℝ)) :
    ∀ i j, 0<fromCenteredPSD B i j := by
  intro i j
  dsimp [fromCenteredPSD]
  linarith [psd_entry_le_diag_average B hB i j,hdiag i,hdiag j]

def evenMix (C D : Matrix ι ι ℝ) : Matrix (ι ⊕ ι) (ι ⊕ ι) ℝ :=
  (1/2:ℝ) • Matrix.fromBlocks (C+D) (C-D) (C-D) (C+D)

def splitDiag (C D : Matrix ι ι ℝ) : Matrix (ι ⊕ ι) (ι ⊕ ι) ℝ :=
  Matrix.fromBlocks C 0 0 D

def splitT : Matrix (ι ⊕ ι) (ι ⊕ ι) ℝ :=
  Matrix.fromBlocks 1 1 1 (-1)

omit [Fintype ι] in
theorem splitT_star : (splitT (ι:=ι))ᴴ = splitT := by
  rw [splitT,Matrix.fromBlocks_conjTranspose]
  simp

theorem evenMix_congr (C D : Matrix ι ι ℝ) :
    evenMix C D = (1/2:ℝ) • (splitTᴴ * splitDiag C D * splitT) := by
  rw [splitT_star]
  simp [evenMix,splitT,splitDiag,Matrix.fromBlocks_multiply,sub_eq_add_neg]

omit [DecidableEq ι] in
theorem splitDiag_psd (C D : Matrix ι ι ℝ) (hC : C.PosSemidef) (hD : D.PosSemidef) :
    (splitDiag C D).PosSemidef := by
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
  · change (splitDiag C D)ᴴ = splitDiag C D
    rw [splitDiag,Matrix.fromBlocks_conjTranspose,hC.1.eq,hD.1.eq]
    simp
  · intro x
    rw [show x = Sum.elim (x ∘ Sum.inl) (x ∘ Sum.inr) from by funext i; cases i <;> rfl]
    simp only [splitDiag,Matrix.fromBlocks_mulVec,Matrix.zero_mulVec,add_zero,zero_add]
    simp only [dotProduct,Fintype.sum_sum_type,Pi.star_apply,Sum.elim_inl,Sum.elim_inr]
    simp only [star_trivial]
    exact add_nonneg (hC.dotProduct_mulVec_nonneg _) (hD.dotProduct_mulVec_nonneg _)

theorem evenMix_psd (C D : Matrix ι ι ℝ) (hC : C.PosSemidef) (hD : D.PosSemidef) :
    (evenMix C D).PosSemidef := by
  rw [evenMix_congr]
  exact ((splitDiag_psd C D hC hD).conjTranspose_mul_mul_same splitT).smul (by norm_num)

omit [Fintype ι] [DecidableEq ι] in
theorem evenMix_diagonal (C D : Matrix ι ι ℝ) (S : ℝ)
    (hd : ∀ i, C i i + D i i = S) (p : ι ⊕ ι) : evenMix C D p p=S/2 := by
  cases p <;> simp [evenMix,hd] <;> ring

omit [DecidableEq ι] in
theorem evenMix_left_eigen (C D : Matrix ι ι ℝ) (v : ι → ℝ) (a : ℝ)
    (hv : C *ᵥ v=a • v) :
    evenMix C D *ᵥ (Sum.elim v v) = a • (Sum.elim v v) := by
  simp only [evenMix,Matrix.smul_mulVec,Matrix.fromBlocks_mulVec,Matrix.add_mulVec,Matrix.sub_mulVec]
  funext i
  cases i <;> simp [smul_eq_mul,hv] <;> ring

omit [DecidableEq ι] in
theorem evenMix_right_eigen (C D : Matrix ι ι ℝ) (v : ι → ℝ) (a : ℝ)
    (hv : D *ᵥ v=a • v) :
    evenMix C D *ᵥ (Sum.elim v (-v)) = a • (Sum.elim v (-v)) := by
  simp only [evenMix,Matrix.smul_mulVec,Matrix.fromBlocks_mulVec,Matrix.add_mulVec,Matrix.sub_mulVec]
  funext i
  cases i <;> simp [smul_eq_mul,Matrix.mulVec_neg,hv] <;> ring

omit [DecidableEq ι] in
theorem evenMix_kernel (C D : Matrix ι ι ℝ)
    (hC : C *ᵥ (fun _ => (1:ℝ)) = 0) :
    evenMix C D *ᵥ (fun _ => (1:ℝ)) = 0 := by
  have he := evenMix_left_eigen C D (fun _ => (1:ℝ)) 0 (by simpa using hC)
  have hsum : Sum.elim (fun _ : ι => (1:ℝ)) (fun _ : ι => (1:ℝ)) =
      (fun _ => (1:ℝ)) := by funext i; cases i <;> rfl
  simpa [hsum] using he

theorem splitT_sq :
    (splitT (ι:=ι))*splitT = (2:ℝ) • 1 := by
  unfold splitT
  rw [Matrix.fromBlocks_multiply,← Matrix.fromBlocks_one,Matrix.fromBlocks_smul]
  simp [two_smul]

theorem evenMix_charpoly (C D : Matrix ι ι ℝ) :
    (evenMix C D).charpoly = C.charpoly * D.charpoly := by
  rw [evenMix_congr,splitT_star,← Matrix.smul_mul,Matrix.charpoly_mul_comm]
  rw [Matrix.mul_smul,← Matrix.mul_assoc,splitT_sq,Matrix.smul_mul,smul_smul]
  norm_num [splitDiag, Matrix.charpoly_fromBlocks_zero₁₂]

theorem evenMix_stochastic (C D : Matrix ι ι ℝ) [Nonempty ι]
    (hC : C.PosSemidef) (hD : D.PosSemidef)
    (h0 : C *ᵥ (fun _ => (1:ℝ)) = 0)
    (S : ℝ) (hS : S≤1/(Fintype.card ι : ℝ))
    (hd : ∀ i, C i i + D i i=S) :
    fromCenteredPSD (evenMix C D) ∈ doublyStochastic ℝ (ι ⊕ ι) := by
  apply fromCenteredPSD_stochastic _ (evenMix_psd C D hC hD) (evenMix_kernel C D h0)
  intro p
  rw [evenMix_diagonal C D S hd p,Fintype.card_sum,Nat.cast_add]
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have he : (1:ℝ)/((Fintype.card ι : ℝ)+(Fintype.card ι : ℝ)) =
      (1/(Fintype.card ι : ℝ))/2 := by field_simp; ring
  rw [he]
  linarith

def oddV : ι ⊕ Unit → ℝ := Sum.elim (fun _ => 1) (fun _ => -(Fintype.card ι : ℝ))

def oddEmbed (C : Matrix ι ι ℝ) : Matrix (ι ⊕ Unit) (ι ⊕ Unit) ℝ :=
  Matrix.fromBlocks C 0 0 0

def oddLift (C : Matrix ι ι ℝ) (a : ℝ) : Matrix (ι ⊕ Unit) (ι ⊕ Unit) ℝ :=
  oddEmbed C + (a/((Fintype.card ι : ℝ)*(Fintype.card ι+1))) • Matrix.vecMulVec oddV oddV

omit [DecidableEq ι] in
theorem oddV_sum : (∑ i : ι ⊕ Unit, oddV i)=0 := by
  simp [oddV,Fintype.sum_sum_type]

omit [DecidableEq ι] in
theorem oddV_norm : (∑ i : ι ⊕ Unit, (oddV i)^2)=
    (Fintype.card ι : ℝ)*(Fintype.card ι+1) := by
  simp [oddV,Fintype.sum_sum_type]
  ring

omit [DecidableEq ι] in
theorem oddEmbed_psd (C : Matrix ι ι ℝ) (hC : C.PosSemidef) :
    (oddEmbed C).PosSemidef := by
  apply Matrix.PosSemidef.of_dotProduct_mulVec_nonneg
  · change (oddEmbed C)ᴴ=oddEmbed C
    rw [oddEmbed,Matrix.fromBlocks_conjTranspose,hC.1.eq]
    simp
  · intro x
    rw [show x = Sum.elim (x ∘ Sum.inl) (x ∘ Sum.inr) from by funext i; cases i <;> rfl]
    simp [oddEmbed,Matrix.fromBlocks_mulVec,dotProduct,Fintype.sum_sum_type]
    exact hC.dotProduct_mulVec_nonneg _

omit [DecidableEq ι] in
theorem oddLift_psd (C : Matrix ι ι ℝ) (hC : C.PosSemidef) (a : ℝ) (ha : 0≤a) :
    (oddLift C a).PosSemidef := by
  apply (oddEmbed_psd C hC).add
  apply Matrix.PosSemidef.smul
  · simpa using Matrix.posSemidef_vecMulVec_self_star (oddV (ι:=ι))
  · apply div_nonneg ha
    positivity

omit [DecidableEq ι] in
theorem oddLift_diagonal_left (C : Matrix ι ι ℝ) [Nonempty ι] (a S : ℝ)
    (hc : ∀ i, C i i=(S-a)/(Fintype.card ι : ℝ)) (i : ι) :
    oddLift C a (Sum.inl i) (Sum.inl i) =
      S/(Fintype.card ι : ℝ)-a/((Fintype.card ι : ℝ)+1) := by
  simp [oddLift,oddEmbed,oddV,hc,Matrix.vecMulVec_apply]
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hn1 : (Fintype.card ι : ℝ)+1 ≠ 0 := by positivity
  field_simp
  ring

omit [DecidableEq ι] in
theorem oddLift_diagonal_right (C : Matrix ι ι ℝ) [Nonempty ι] (a : ℝ) :
    oddLift C a (Sum.inr ()) (Sum.inr ()) =
      a*(Fintype.card ι : ℝ)/((Fintype.card ι : ℝ)+1) := by
  simp [oddLift,oddEmbed,oddV,Matrix.vecMulVec_apply]
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hn1 : (Fintype.card ι : ℝ)+1 ≠ 0 := by positivity
  field_simp

omit [DecidableEq ι] in
theorem oddLift_kernel (C : Matrix ι ι ℝ) (a : ℝ)
    (hC : C *ᵥ (fun _ => (1:ℝ))=0) :
    oddLift C a *ᵥ (fun _ => (1:ℝ))=0 := by
  rw [oddLift,Matrix.add_mulVec,Matrix.smul_mulVec]
  have h1 : oddEmbed C *ᵥ (fun _ => (1:ℝ))=0 := by
    have hsum : Sum.elim (fun _ : ι => (1:ℝ)) (fun _ : Unit => (1:ℝ)) =
        (fun _ => (1:ℝ)) := by funext i; cases i <;> rfl
    rw [← hsum]
    simp only [oddEmbed,Matrix.fromBlocks_mulVec,Matrix.zero_mulVec,add_zero]
    change Sum.elim (C *ᵥ (fun _ => (1:ℝ))) (0:Unit→ℝ)=0
    rw [hC]
    funext i
    cases i <;> rfl
  have h2 : Matrix.vecMulVec (oddV (ι:=ι)) (oddV (ι:=ι)) *ᵥ (fun _ => (1:ℝ))=0 := by
    funext i
    simp only [Matrix.mulVec,dotProduct,Matrix.vecMulVec_apply,mul_one,Pi.zero_apply,← Finset.mul_sum]
    rw [oddV_sum (ι:=ι),mul_zero]
  rw [h1,h2]
  simp

theorem oddLift_stochastic (C : Matrix ι ι ℝ) [Nonempty ι]
    (hC : C.PosSemidef) (h0 : C *ᵥ (fun _ => (1:ℝ))=0)
    (a S : ℝ) (ha : 0≤a) (hmin : (Fintype.card ι : ℝ)*a≤S)
    (hS : S≤(Fintype.card ι : ℝ)/((Fintype.card ι : ℝ)+1))
    (hc : ∀ i, C i i=(S-a)/(Fintype.card ι : ℝ)) :
    fromCenteredPSD (oddLift C a) ∈ doublyStochastic ℝ (ι ⊕ Unit) := by
  apply fromCenteredPSD_stochastic _ (oddLift_psd C hC a ha) (oddLift_kernel C a h0)
  have hn : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast Fintype.card_pos
  have hn1 : 0 < (Fintype.card ι : ℝ)+1 := by positivity
  have hs1 : S/(Fintype.card ι : ℝ)≤1/((Fintype.card ι : ℝ)+1) := by
    apply (div_le_iff₀ hn).mpr
    simpa [mul_comm,div_eq_mul_inv] using hS
  rw [Fintype.card_sum,Fintype.card_unit,Nat.cast_add,Nat.cast_one]
  intro p
  cases p with
  | inl i =>
    rw [oddLift_diagonal_left C a S hc i]
    linarith [div_nonneg ha hn1.le]
  | inr i =>
    cases i
    rw [oddLift_diagonal_right C a]
    apply div_le_div_of_nonneg_right _ hn1.le
    have hSone : S≤1 := hS.trans (by
      apply (div_le_iff₀ hn1).mpr
      linarith)
    linarith

omit [DecidableEq ι] in
theorem rankOne_mulVec (u v : ι → ℝ) :
    Matrix.vecMulVec u u *ᵥ v = (∑ j, u j*v j) • u := by
  funext i
  simp only [Matrix.mulVec,dotProduct,Matrix.vecMulVec_apply,Pi.smul_apply,smul_eq_mul]
  rw [mul_comm]
  simp_rw [mul_assoc,← Finset.mul_sum]

omit [DecidableEq ι] in
theorem oddLift_new_eigen (C : Matrix ι ι ℝ) [Nonempty ι] (a : ℝ)
    (hC : C *ᵥ (fun _ => (1:ℝ))=0) :
    oddLift C a *ᵥ oddV = a • oddV := by
  have h1 : oddEmbed C *ᵥ oddV=0 := by
    simp only [oddV,oddEmbed,Matrix.fromBlocks_mulVec,Matrix.zero_mulVec,add_zero]
    change Sum.elim (C *ᵥ (fun _ => (1:ℝ))) (0:Unit→ℝ)=0
    rw [hC]
    funext i
    cases i <;> rfl
  rw [oddLift,Matrix.add_mulVec,Matrix.smul_mulVec,h1,zero_add,rankOne_mulVec]
  simp_rw [← pow_two]
  rw [oddV_norm,smul_smul]
  have hn : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hn1 : (Fintype.card ι : ℝ)+1 ≠ 0 := by positivity
  rw [div_mul_cancel₀ a (mul_ne_zero hn hn1)]

omit [DecidableEq ι] in
theorem oddLift_old_eigen (C : Matrix ι ι ℝ) (a b : ℝ) (z : ι → ℝ)
    (hz : (∑ i, z i)=0) (hc : C *ᵥ z=b • z) :
    oddLift C a *ᵥ Sum.elim z (0:Unit→ℝ) = b • Sum.elim z (0:Unit→ℝ) := by
  have h1 : oddEmbed C *ᵥ Sum.elim z (0:Unit→ℝ) = b • Sum.elim z (0:Unit→ℝ) := by
    simp only [oddEmbed,Matrix.fromBlocks_mulVec,Matrix.zero_mulVec,add_zero]
    change Sum.elim (C *ᵥ z) (0:Unit→ℝ) = _
    rw [hc]
    funext i
    cases i <;> simp
  rw [oddLift,Matrix.add_mulVec,Matrix.smul_mulVec,h1]
  have h2 : Matrix.vecMulVec (oddV (ι:=ι)) (oddV (ι:=ι)) *ᵥ Sum.elim z (0:Unit→ℝ)=0 := by
    funext i
    simp only [Matrix.mulVec,dotProduct,Matrix.vecMulVec_apply,Pi.zero_apply]
    simp_rw [mul_assoc,← Finset.mul_sum]
    simp [oddV,Fintype.sum_sum_type,hz]
  rw [h2,smul_zero,add_zero]

theorem actual_rank_one_odd_obstruction (v : ι → ℝ) (a : ℝ) (k : ℕ)
    (hc : Fintype.card ι=2*k+1) (hz : (∑ i, v i)=0)
    (hn : (∑ i, (v i)^2)=1)
    (hA : fromCenteredPSD (a • Matrix.vecMulVec v v) ∈ doublyStochastic ℝ ι) :
    a≤(2*(k:ℝ))/(Fintype.card ι : ℝ) := by
  apply rank_one_odd_diagonal_obstruction v a k hc hz hn
  intro i
  have h := nonneg_of_mem_doublyStochastic hA (i:=i) (j:=i)
  simpa [fromCenteredPSD,Matrix.vecMulVec_apply,smul_eq_mul,pow_two,mul_assoc] using h

abbrev OddIndex (k : ℕ) := (Fin k ⊕ Fin k) ⊕ Unit

def boundaryV (k : ℕ) : OddIndex k → ℝ :=
  Sum.elim (Sum.elim (fun _ => 1) (fun _ => -1)) (fun _ => 0)

theorem boundaryV_sum (k : ℕ) : ∑ i, boundaryV k i=0 := by
  simp [boundaryV,Fintype.sum_sum_type]

theorem boundaryV_norm (k : ℕ) : ∑ i, (boundaryV k i)^2=2*(k:ℝ) := by
  simp [boundaryV,Fintype.sum_sum_type]
  ring

theorem boundaryV_cap (k : ℕ) (i : OddIndex k) : |boundaryV k i|≤1 := by
  rcases i with (i|i)|i <;> simp [boundaryV]

def boundaryPSD (k : ℕ) : Matrix (OddIndex k) (OddIndex k) ℝ :=
  (1/(2*(k:ℝ)+1)) • Matrix.vecMulVec (boundaryV k) (boundaryV k)

theorem boundaryPSD_psd (k : ℕ) : (boundaryPSD k).PosSemidef := by
  apply Matrix.PosSemidef.smul
  · simpa using Matrix.posSemidef_vecMulVec_self_star (boundaryV k)
  · positivity

theorem boundaryPSD_kernel (k : ℕ) : boundaryPSD k *ᵥ (fun _ => (1:ℝ))=0 := by
  rw [boundaryPSD,Matrix.smul_mulVec]
  funext i
  simp only [Matrix.mulVec,dotProduct,Matrix.vecMulVec_apply,mul_one,Pi.smul_apply,smul_eq_mul,Pi.zero_apply,← Finset.mul_sum]
  rw [boundaryV_sum,mul_zero,mul_zero]

theorem boundaryPSD_eigen (k : ℕ) :
    boundaryPSD k *ᵥ boundaryV k=(2*(k:ℝ)/(2*(k:ℝ)+1)) • boundaryV k := by
  rw [boundaryPSD,Matrix.smul_mulVec,rankOne_mulVec]
  simp_rw [← pow_two]
  rw [boundaryV_norm,smul_smul]
  congr 1
  ring

theorem boundaryStochastic (k : ℕ) :
    fromCenteredPSD (boundaryPSD k) ∈ doublyStochastic ℝ (OddIndex k) := by
  apply fromCenteredPSD_stochastic _ (boundaryPSD_psd k) (boundaryPSD_kernel k)
  intro i
  have h : (boundaryV k i)^2 ≤ 1 := by
    have h := boundaryV_cap k i
    have h' := sq_nonneg (boundaryV k i)
    nlinarith [(abs_le.mp h).1,(abs_le.mp h).2,
      mul_nonneg (sub_nonneg.mpr (abs_le.mp h).2) (by linarith [(abs_le.mp h).1] : 0≤1+boundaryV k i)]
  simp only [boundaryPSD,Matrix.smul_apply,Matrix.vecMulVec_apply,smul_eq_mul,← pow_two,
    Fintype.card_sum,Fintype.card_fin,Fintype.card_unit,Nat.cast_add,Nat.cast_one]
  have hpos : 0≤1/(2*(k:ℝ)+1) := by positivity
  have he : (2*(k:ℝ)+1)=(k:ℝ)+(k:ℝ)+1 := by ring
  rw [← he]
  simpa using mul_le_mul_of_nonneg_left h hpos

theorem boundaryStochastic_eigen (k : ℕ) :
    fromCenteredPSD (boundaryPSD k) *ᵥ boundaryV k =
      (- (2*(k:ℝ)/(2*(k:ℝ)+1))) • boundaryV k :=
  fromCenteredPSD_eigen _ _ _ (boundaryV_sum k) (boundaryPSD_eigen k)

theorem boundaryStochastic_zero_eigen (k : ℕ) (z : OddIndex k → ℝ)
    (hz : (∑ i,z i)=0) (hv : (∑ i,boundaryV k i*z i)=0) :
    fromCenteredPSD (boundaryPSD k) *ᵥ z=0 := by
  have he : boundaryPSD k *ᵥ z=0 := by
    rw [boundaryPSD,Matrix.smul_mulVec,rankOne_mulVec,hv,zero_smul,smul_zero]
  simpa using fromCenteredPSD_eigen (boundaryPSD k) z 0 hz (by simpa using he)

end Matrices
section Fourier
variable {l : ℕ}

theorem pair_gap_bound (a b : ℕ → ℝ) (l : ℕ)
    (h : ∀ k<l, a (k+1) ≤ b k) :
    (∑ k ∈ Finset.range l, (a k-b k)) ≤ a 0-a l := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [Finset.sum_range_succ]
    have hi := ih (fun k hk => h k (by omega))
    linarith [h l (by omega)]

theorem fourier_pair_diagonal (a b m θ : ℝ) (hm : m≠0) :
    2/m*(a*(Real.cos θ)^2+b*(Real.sin θ)^2) =
    (a+b)/m + (a-b)/m*Real.cos (2*θ) := by
  rw [Real.cos_two_mul]
  have h : (Real.sin θ)^2 = 1-(Real.cos θ)^2 := by linarith [Real.sin_sq_add_cos_sq θ]
  rw [h]
  field_simp
  ring

def angle (m j k : ℕ) : ℝ := 2*Real.pi*((k+1:ℕ):ℝ)*(j:ℝ)/(m:ℝ)

def fourierDiag (a b : ℕ → ℝ) (l m j : ℕ) (nyquist : ℝ) : ℝ :=
  (∑ k ∈ Finset.range l, 2/(m:ℝ)*(a k*(Real.cos (angle m j k))^2 +
      b k*(Real.sin (angle m j k))^2)) + nyquist/(m:ℝ)

theorem fourier_diagonal_deviation (a b : ℕ → ℝ) (l m j : ℕ) (nyquist R : ℝ)
    (hm : 0<m) (hgap : ∀ k<l, b k≤a k)
    (hR : (∑ k ∈ Finset.range l, (a k-b k)) ≤ R) :
    |fourierDiag a b l m j nyquist -
      ((∑ k ∈ Finset.range l, (a k+b k))+nyquist)/(m:ℝ)| ≤ R/(m:ℝ) := by
  have hm' : 0<(m:ℝ) := by exact_mod_cast hm
  unfold fourierDiag
  simp_rw [fourier_pair_diagonal _ _ _ _ hm'.ne']
  rw [Finset.sum_add_distrib,← Finset.sum_div,add_div]
  have he :
      (∑ k ∈ Finset.range l, (a k+b k))/(m:ℝ) +
        (∑ k ∈ Finset.range l, (a k-b k)/(m:ℝ)*Real.cos (2*angle m j k)) +
        nyquist/(m:ℝ) -
        ((∑ k ∈ Finset.range l, (a k+b k))/(m:ℝ)+nyquist/(m:ℝ)) =
        ∑ k ∈ Finset.range l, (a k-b k)/(m:ℝ)*Real.cos (2*angle m j k) := by ring
  rw [he]
  calc
    _ ≤ ∑ k ∈ Finset.range l, |(a k-b k)/(m:ℝ)*Real.cos (2*angle m j k)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ k ∈ Finset.range l, (a k-b k)/(m:ℝ) := by
      apply Finset.sum_le_sum
      intro k hk
      have ha : 0 ≤ (a k-b k)/(m:ℝ) := div_nonneg (sub_nonneg.mpr (hgap k (Finset.mem_range.mp hk))) hm'.le
      rw [abs_mul,abs_of_nonneg ha]
      calc
        _ ≤ (a k-b k)/(m:ℝ)*1 := mul_le_mul_of_nonneg_left (Real.abs_cos_le_one _) ha
        _ = _ := mul_one _
    _ ≤ R/(m:ℝ) := by rw [← Finset.sum_div]; exact div_le_div_of_nonneg_right hR hm'.le

end Fourier
end Suleimanova

#print axioms Suleimanova.sum_partition
#print axioms Suleimanova.sum_lower_with_extreme
#print axioms Suleimanova.sum_upper_with_extreme
#print axioms Suleimanova.split_excess_bound
#print axioms Suleimanova.near_mean_subset
#print axioms Suleimanova.exists_top_set
#print axioms Suleimanova.near_mean_majorization
#print axioms Suleimanova.odd_zero_sum_square_bound
#print axioms Suleimanova.rank_one_odd_diagonal_obstruction
#print axioms Suleimanova.psd_entry_le_diag_average
#print axioms Suleimanova.fromCenteredPSD_nonneg
#print axioms Suleimanova.fromCenteredPSD_symm
#print axioms Suleimanova.fromCenteredPSD_rowSum
#print axioms Suleimanova.fromCenteredPSD_colSum
#print axioms Suleimanova.fromCenteredPSD_eigen
#print axioms Suleimanova.fromCenteredPSD_stochastic
#print axioms Suleimanova.fromCenteredPSD_positive
#print axioms Suleimanova.splitT_star
#print axioms Suleimanova.evenMix_congr
#print axioms Suleimanova.splitDiag_psd
#print axioms Suleimanova.evenMix_psd
#print axioms Suleimanova.evenMix_diagonal
#print axioms Suleimanova.evenMix_left_eigen
#print axioms Suleimanova.evenMix_right_eigen
#print axioms Suleimanova.evenMix_kernel
#print axioms Suleimanova.splitT_sq
#print axioms Suleimanova.evenMix_charpoly
#print axioms Suleimanova.evenMix_stochastic
#print axioms Suleimanova.oddV_sum
#print axioms Suleimanova.oddV_norm
#print axioms Suleimanova.oddEmbed_psd
#print axioms Suleimanova.oddLift_psd
#print axioms Suleimanova.oddLift_diagonal_left
#print axioms Suleimanova.oddLift_diagonal_right
#print axioms Suleimanova.oddLift_kernel
#print axioms Suleimanova.oddLift_stochastic
#print axioms Suleimanova.rankOne_mulVec
#print axioms Suleimanova.oddLift_new_eigen
#print axioms Suleimanova.oddLift_old_eigen
#print axioms Suleimanova.actual_rank_one_odd_obstruction
#print axioms Suleimanova.boundaryV_sum
#print axioms Suleimanova.boundaryV_norm
#print axioms Suleimanova.boundaryV_cap
#print axioms Suleimanova.boundaryPSD_psd
#print axioms Suleimanova.boundaryPSD_kernel
#print axioms Suleimanova.boundaryPSD_eigen
#print axioms Suleimanova.boundaryStochastic
#print axioms Suleimanova.boundaryStochastic_eigen
#print axioms Suleimanova.boundaryStochastic_zero_eigen
#print axioms Suleimanova.pair_gap_bound
#print axioms Suleimanova.fourier_pair_diagonal
#print axioms Suleimanova.fourier_diagonal_deviation
