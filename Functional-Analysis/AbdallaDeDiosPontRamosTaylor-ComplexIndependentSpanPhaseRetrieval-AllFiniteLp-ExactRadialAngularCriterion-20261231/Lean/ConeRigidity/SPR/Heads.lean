import SPR.Cone
namespace SPR
open Complex
open scoped BigOperators ComplexConjugate
noncomputable def heads {n : ℕ} (z : Fin n→V) (S : Fin n→Set ℂ) (i : Fin n) : Set V :=
  {v | ∃ x∈S i,v=x • z i}
noncomputable def headSum {n : ℕ} (z : Fin n→V) (x : Fin n→ℂ) : V := ∑ i,x i • z i

theorem headSum_replace {n : ℕ} (z : Fin n→V) (x : Fin n→ℂ) (i : Fin n) (a : ℂ) :
    headSum z (Function.update x i a)=headSum z x+(a-x i) • z i := by
  classical
  unfold headSum
  rw [←Finset.sum_erase_add _ _ (Finset.mem_univ i),←Finset.sum_erase_add _ _ (Finset.mem_univ i)]
  have h : (∑ j ∈ Finset.univ.erase i,Function.update x i a j • z j)=
      ∑ j ∈ Finset.univ.erase i,x j • z j := by
    apply Finset.sum_congr rfl
    intro j hj
    rw [Function.update_of_ne (Finset.mem_erase.mp hj).1]
  rw [h,Function.update_self,sub_smul]
  abel

theorem source_head_pair_orthogonal {n : ℕ} (z : Fin n→V) (S : Fin n→Set ℂ)
    (hne : ∀ i,(S i).Nonempty)
    (hcone : ∀ x : Fin n→ℂ,(∀ i,x i∈S i)→quad (headSum z x)=0)
    (i j : Fin n) (hij : i≠j) :
    ∀ u∈Submodule.span ℝ (diffs (heads z S i)),
      ∀ v∈Submodule.span ℝ (diffs (heads z S j)),bil u v=0 := by
  classical
  choose x hx using hne
  let r := headSum z x-x i • z i-x j • z j
  apply source_cone_orthogonality _ _ r
  intro u hu v hv
  obtain ⟨a,ha,rfl⟩ := hu
  obtain ⟨b,hb,rfl⟩ := hv
  have hmem (k : Fin n) : Function.update (Function.update x i a) j b k∈S k := by
    by_cases hj : k=j
    · subst k; simpa using hb
    · rw [Function.update_of_ne hj]
      by_cases hi : k=i
      · subst k; simpa using ha
      · rw [Function.update_of_ne hi]; exact hx k
  have h := hcone _ hmem
  rw [headSum_replace,headSum_replace,Function.update_of_ne (Ne.symm hij),sub_smul,sub_smul] at h
  convert h using 1
  unfold r
  abel_nf

theorem herm_of_bil_I_left (z w : V) (h : bil z w=0) (hI : bil (I • z) w=0) : herm z w=0 := by
  have h' : herm (I • z) w=I*herm z w := by
    simpa using herm_smul z w I 1
  unfold bil at h hI
  rw [h',Complex.I_mul_re] at hI
  exact Complex.ext (by simpa using h) (by simpa using neg_eq_zero.mp hI)

theorem herm_orthogonal_of_full_one (z w : V) (U W : Submodule ℝ V)
    (h : ∀ u∈U,∀ v∈W,bil u v=0) (hz : z∈U) (hIz : I • z∈U)
    (x : ℂ) (hx : x≠0) (hw : x • w∈W) :
    herm z w=0 := by
  have h0 := herm_of_bil_I_left z (x • w) (h _ hz _ hw) (h _ hIz _ hw)
  have h1 : herm z (x • w)=conj x*herm z w := by simpa using herm_smul z w 1 x
  rw [h1] at h0
  exact (mul_eq_zero.mp h0).resolve_left (by simpa using hx)

theorem source_pair_hermitian {n : ℕ} (z : Fin n→V) (S : Fin n→Set ℂ)
    (hne : ∀ i,∃ x∈S i,x≠0)
    (hc : ∀ i,centered (heads z S i))
    (hang : ∀ i j : Fin n,i≠j→
      (z i∈Submodule.span ℝ (diffs (heads z S i)) ∧ I • z i∈Submodule.span ℝ (diffs (heads z S i))) ∨
      (z j∈Submodule.span ℝ (diffs (heads z S j)) ∧ I • z j∈Submodule.span ℝ (diffs (heads z S j))))
    (hcone : ∀ x : Fin n→ℂ,(∀ i,x i∈S i)→quad (headSum z x)=0)
    (i j : Fin n) (hij : i≠j) : herm (z i) (z j)=0 := by
  have hs (k : Fin n) : (S k).Nonempty := by obtain ⟨x,hx,_⟩ := hne k; exact ⟨x,hx⟩
  rcases hang i j hij with hi|hj
  · obtain ⟨x,hx,hx0⟩ := hne j
    exact herm_orthogonal_of_full_one _ _ _ _ (source_head_pair_orthogonal z S hs hcone i j hij) hi.1 hi.2 x hx0
      (hc j ⟨x,hx,rfl⟩)
  · obtain ⟨x,hx,hx0⟩ := hne i
    have h := herm_orthogonal_of_full_one _ _ _ _ (source_head_pair_orthogonal z S hs hcone j i hij.symm) hj.1 hj.2 x hx0
      (hc i ⟨x,hx,rfl⟩)
    rw [herm_symm,h,map_zero]

end SPR

#print axioms SPR.headSum_replace
#print axioms SPR.source_head_pair_orthogonal
#print axioms SPR.herm_of_bil_I_left
#print axioms SPR.herm_orthogonal_of_full_one
#print axioms SPR.source_pair_hermitian
