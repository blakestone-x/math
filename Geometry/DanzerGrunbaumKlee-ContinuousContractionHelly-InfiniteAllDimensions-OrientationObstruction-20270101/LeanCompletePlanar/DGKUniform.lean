import DGKCircle
namespace DGK
open Set Metric Classical
open scoped RealInnerProductSpace
noncomputable section

def candidate (j : ℕ) : Sphere ℂ := normalize ((j:ℂ)+Complex.I) (by intro h; have H := congrArg Complex.im h; simp at H)

theorem candidate_im_pos (j : ℕ) : 0<(candidate j:ℂ).im := by
  change 0<((‖(j:ℂ)+Complex.I‖⁻¹ : ℝ) • ((j:ℂ)+Complex.I)).im
  rw [Complex.smul_im]
  simp only [Complex.add_im,Complex.natCast_im,Complex.I_im,zero_add,smul_eq_mul,mul_one]
  exact inv_pos.mpr (norm_pos_iff.mpr (by intro h; have H := congrArg Complex.im h; simp at H))

theorem candidate_inj : Function.Injective candidate := by
  intro i j he
  have hI := congrArg (fun z : Sphere ℂ => (z:ℂ).im) he
  have hR := congrArg (fun z : Sphere ℂ => (z:ℂ).re) he
  change ((‖(i:ℂ)+Complex.I‖⁻¹ : ℝ) • ((i:ℂ)+Complex.I)).im = ((‖(j:ℂ)+Complex.I‖⁻¹ : ℝ) • ((j:ℂ)+Complex.I)).im at hI
  change ((‖(i:ℂ)+Complex.I‖⁻¹ : ℝ) • ((i:ℂ)+Complex.I)).re = ((‖(j:ℂ)+Complex.I‖⁻¹ : ℝ) • ((j:ℂ)+Complex.I)).re at hR
  simp only [Complex.smul_im,Complex.smul_re,Complex.add_im,Complex.add_re,Complex.natCast_im,Complex.natCast_re,Complex.I_im,Complex.I_re,zero_add,add_zero,smul_eq_mul,mul_one] at hI hR
  have hpos : 0<‖(i:ℂ)+Complex.I‖⁻¹ := inv_pos.mpr (norm_pos_iff.mpr (by intro h; have H := congrArg Complex.im h; simp at H))
  rw [← hI] at hR
  exact_mod_cast (mul_left_cancel₀ hpos.ne' hR)

theorem candidate_not_antipodal (i j : ℕ) : (candidate i:ℂ) ≠ -(candidate j:ℂ) := by
  intro h
  have hI := congrArg Complex.im h
  simp only [Complex.neg_im] at hI
  linarith [candidate_im_pos i,candidate_im_pos j]

theorem perp_zero_unit {n v : Sphere ℂ} (h : perp (n:ℂ) (v:ℂ)=0) :
    (v:ℂ)=(n:ℂ) ∨ (v:ℂ)=-(n:ℂ) := by
  have he : (v:ℂ)=⟪(n:ℂ),(v:ℂ)⟫ • (n:ℂ) := sub_eq_zero.mp h
  have H := congrArg norm he
  rw [sphere_norm,Complex.real_smul,norm_mul,Complex.norm_real,sphere_norm,mul_one] at H
  have HH : ⟪(n:ℂ),(v:ℂ)⟫=1 ∨ ⟪(n:ℂ),(v:ℂ)⟫= -1 := by
    have Hsq := congrArg (fun t : ℝ => t^2) H
    change (1:ℝ)^2=|⟪(n:ℂ),(v:ℂ)⟫|^2 at Hsq
    rw [sq_abs] at Hsq
    exact sq_eq_one_iff.mp (by simpa using Hsq.symm)
  rcases HH with hh|hh
  · exact Or.inl (by simpa [hh] using he)
  · exact Or.inr (by simpa [hh] using he)

theorem candidate_pair_positive {i j : ℕ} (hne : i≠j) (v : Sphere ℂ) :
    0<max ‖perp (candidate i:ℂ) (v:ℂ)‖ ‖perp (candidate j:ℂ) (v:ℂ)‖ := by
  by_contra hn
  have hI : perp (candidate i:ℂ) (v:ℂ)=0 := by
    apply norm_eq_zero.mp
    exact le_antisymm ((le_max_left _ _).trans (le_of_not_gt hn)) (norm_nonneg _)
  have hJ : perp (candidate j:ℂ) (v:ℂ)=0 := by
    apply norm_eq_zero.mp
    exact le_antisymm ((le_max_right _ _).trans (le_of_not_gt hn)) (norm_nonneg _)
  rcases perp_zero_unit hI with hi|hi <;> rcases perp_zero_unit hJ with hj|hj
  · exact hne (candidate_inj (Subtype.ext (hi.symm.trans hj)))
  · exact candidate_not_antipodal i j (hi.symm.trans hj)
  · exact candidate_not_antipodal j i (hj.symm.trans hi)
  · exact hne (candidate_inj (Subtype.ext (neg_injective (hi.symm.trans hj))))

theorem pair_uniform {i j : ℕ} (hne : i≠j) :
    ∃ c>0,∀ v : Sphere ℂ,c≤max ‖perp (candidate i:ℂ) (v:ℂ)‖ ‖perp (candidate j:ℂ) (v:ℂ)‖ := by
  let f : Sphere ℂ→ℝ := fun v => max ‖perp (candidate i:ℂ) (v:ℂ)‖ ‖perp (candidate j:ℂ) (v:ℂ)‖
  have hf : Continuous f := by dsimp [f,perp,parallel]; fun_prop
  letI : CompactSpace (Sphere ℂ) := isCompact_iff_compactSpace.mp (isCompact_sphere (0:ℂ) 1)
  have hn : (range f).Nonempty := ⟨f (candidate 0),mem_range_self _⟩
  have hc : IsCompact (range f) := isCompact_range hf
  obtain ⟨v,hv⟩ := hc.sInf_mem hn
  refine ⟨sInf (range f),?_ ,fun u => csInf_le hc.bddBelow (mem_range_self _)⟩
  rw [← hv]
  exact candidate_pair_positive hne v

theorem uniform_candidate_scale (N : ℕ) :
    ∃ l : ℝ,0<l ∧ l≤1/2 ∧
      ∀ i j : Fin N,i≠j → ∀ v : Sphere ℂ,
        l≤max ‖perp (candidate i:ℂ) (v:ℂ)‖ ‖perp (candidate j:ℂ) (v:ℂ)‖ := by
  let T := (Finset.univ : Finset (Fin N×Fin N)).filter (fun p => p.1≠p.2)
  have H : ∀ p : T,∃ c>0,∀ v : Sphere ℂ,
      c≤max ‖perp (candidate p.1.1:ℂ) (v:ℂ)‖ ‖perp (candidate p.1.2:ℂ) (v:ℂ)‖ := by
    intro p
    exact pair_uniform (fun h => (Finset.mem_filter.mp p.property).2 (Fin.ext h))
  choose c hc hbound using H
  let R : Finset ℝ := insert (1/2) (Finset.univ.image c)
  have hR : R.Nonempty := Finset.insert_nonempty _ _
  refine ⟨R.min' hR,?_,Finset.min'_le _ _ (Finset.mem_insert_self _ _),?_⟩
  · have hm := Finset.min'_mem R hR
    rcases Finset.mem_insert.mp hm with hh|hh
    · rw [hh]; norm_num
    · obtain ⟨p,_,hp⟩ := Finset.mem_image.mp hh
      exact hp ▸ hc p
  · intro i j hij v
    let p : T := ⟨(i,j),by simp [T,hij]⟩
    exact (Finset.min'_le R (c p) (Finset.mem_insert_of_mem (Finset.mem_image_of_mem c (Finset.mem_univ p)))).trans (hbound p v)

theorem perp_smul {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (n v : E) (r : ℝ) : perp n (r•v)=r•perp n v := by
  simp only [perp,parallel,real_inner_smul_right,smul_sub,mul_smul]

theorem perp_mul_real (n v : ℂ) (r : ℝ) : perp n ((r:ℂ)*v)=(r:ℂ)*perp n v := by
  exact perp_smul n v r

theorem uniform_finite_scale (k : ℕ) :
    ∃ l : ℝ,0<l ∧ l≤1/2 ∧ ∀ (ι : Type) [Fintype ι], Fintype.card ι≤k → ∀ P : ι→ℂ,
      ∃ n : Sphere ℂ,∀ i j,l*‖P i-P j‖≤‖perp (n:ℂ) (P i-P j)‖ := by
  obtain ⟨l,hl,hl',hsep⟩ := uniform_candidate_scale (k*k+1)
  refine ⟨l,hl,hl',?_⟩
  intro ι inst hcard P
  by_contra hex
  have H : ∀ n : Fin (k*k+1),∃ p : ι×ι,‖perp (candidate n:ℂ) (P p.1-P p.2)‖<l*‖P p.1-P p.2‖ := by
    intro n
    have hn : ¬∀ i j,l*‖P i-P j‖≤‖perp (candidate n:ℂ) (P i-P j)‖ := fun h => hex ⟨candidate n,h⟩
    push Not at hn
    obtain ⟨i,j,hij⟩ := hn
    exact ⟨(i,j),hij⟩
  choose bad hb using H
  have hinj : Function.Injective bad := by
    intro i j hij
    by_contra hne
    let z := P (bad i).1-P (bad i).2
    have hz : z≠0 := by intro h; have H := hb i; change ‖perp (candidate i:ℂ) z‖<l*‖z‖ at H; rw [h] at H; simp [perp,parallel] at H
    let u := normalize z hz
    have hI : ‖perp (candidate i:ℂ) (u:ℂ)‖<l := by
      change ‖perp (candidate i:ℂ) (((‖z‖⁻¹:ℝ):ℂ)*z)‖<l
      rw [perp_mul_real,norm_mul,Complex.norm_real,Real.norm_of_nonneg (by positivity)]
      rw [← div_eq_inv_mul,(div_lt_iff₀ (norm_pos_iff.mpr hz))]
      exact hb i
    have hJ : ‖perp (candidate j:ℂ) (u:ℂ)‖<l := by
      change ‖perp (candidate j:ℂ) (((‖z‖⁻¹:ℝ):ℂ)*z)‖<l
      rw [perp_mul_real,norm_mul,Complex.norm_real,Real.norm_of_nonneg (by positivity)]
      rw [← div_eq_inv_mul,(div_lt_iff₀ (norm_pos_iff.mpr hz))]
      have H := hb j
      rw [← hij] at H
      exact H
    exact (not_lt_of_ge (hsep i j hne u)) (max_lt hI hJ)
  have HC := Fintype.card_le_of_injective bad hinj
  rw [Fintype.card_fin,Fintype.card_prod] at HC
  have := Nat.mul_le_mul hcard hcard
  omega
end
end DGK

#print axioms DGK.candidate
#print axioms DGK.candidate_im_pos
#print axioms DGK.candidate_inj
#print axioms DGK.candidate_not_antipodal
#print axioms DGK.perp_zero_unit
#print axioms DGK.candidate_pair_positive
#print axioms DGK.pair_uniform
#print axioms DGK.uniform_candidate_scale
#print axioms DGK.perp_smul
#print axioms DGK.perp_mul_real
#print axioms DGK.uniform_finite_scale
