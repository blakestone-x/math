import OSI.Inverse
open scoped BigOperators
namespace OSI

noncomputable def tailWeight {ι : Type*} [Fintype ι] (w L : ι→ℝ) (t : ℝ) : ℝ := by
  classical
  exact ∑ i ∈ Finset.univ.filter (fun i => t ≤ L i), w i

theorem finite_tail {ι : Type*} [Fintype ι] (good : Finset ι) (w X Y L : ι→ℝ)
    {α β d δ t : ℝ}
    (ha : 0<α) (hb : 0<β) (hd : 0<d) (ht : 0<t) (_hδ : 0 ≤ δ) (_hδ1 : δ<1)
    (hw : ∀ i, 0 ≤ w i) (hTot : ∑ i,w i=1)
    (hg : (∑ i∈good,w i)=1-δ)
    (hx : ∀ i∈good, 0 ≤ X i ∧ X i ≤ α) (hy : ∀ i∈good, 0 ≤ Y i)
    (hL : ∀ i∈good, L i ≤ loss α (X i) (Y i))
    (hX : (∑ i∈good,w i*X i) ≤ d*β) (hY : (∑ i∈good,w i*Y i) ≤ β) :
    tailWeight w L t ≤ δ+min (1-δ) (F α β d t) := by
  classical
  let s := good.filter (fun i => t ≤ L i)
  let p := ∑ i∈s,w i
  have hs : s ⊆ good := Finset.filter_subset ..
  have hp0 : 0 ≤ p := Finset.sum_nonneg fun i _ => hw i
  have hpcap : p ≤ 1-δ := by
    rw [←hg]
    exact Finset.sum_le_sum_of_subset_of_nonneg hs (fun i _ _ => hw i)
  have hpF : p ≤ F α β d t := by
    by_cases hp : p=0
    · rw [hp]; exact (F_positive ha hb hd ht).le
    have hp' : 0<p := lt_of_le_of_ne hp0 (Ne.symm hp)
    have hX' : (∑ i∈s,w i*X i) ≤ d*β :=
      (Finset.sum_le_sum_of_subset_of_nonneg hs fun i hi _ => mul_nonneg (hw i) (hx i hi).1).trans hX
    have hY' : (∑ i∈s,w i*Y i) ≤ β :=
      (Finset.sum_le_sum_of_subset_of_nonneg hs fun i hi _ => mul_nonneg (hw i) (hy i hi)).trans hY
    have hfail : ∀ i∈s, t ≤ loss α (X i) (Y i) := by
      intro i hi; exact ((Finset.mem_filter.mp hi).2).trans (hL i (hs hi))
    exact (exact_inversion ha hb hd hp' ht).1
      (two_budget s w X Y ha hb hd ht (fun i _ => hw i) (fun i hi => hx i (hs hi))
        hfail hX' hY' hp')
  have hdis : Disjoint good goodᶜ := Finset.disjoint_left.mpr fun i hi hj => (Finset.mem_compl.mp hj) hi
  have hbad : (∑ i∈goodᶜ,w i)=δ := by
    have H : (∑ i∈good,w i)+(∑ i∈goodᶜ,w i)=1 := by rw [←Finset.sum_union hdis,Finset.union_compl,hTot]
    linarith
  have hUpper : tailWeight w L t ≤ p+δ := by
    unfold tailWeight
    calc
      _  ≤  ∑ i∈s ∪ goodᶜ,w i := by
        apply Finset.sum_le_sum_of_subset_of_nonneg _ (fun i _ _ => hw i)
        intro i hi
        have ht' := (Finset.mem_filter.mp hi).2
        by_cases hgi : i∈good
        · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hgi,ht'⟩)
        · exact Finset.mem_union_right _ (Finset.mem_compl.mpr hgi)
      _ = p+δ := by
        rw [Finset.sum_union (Finset.disjoint_of_subset_left hs hdis),hbad]
  have hmin := le_min hpcap hpF
  linarith
end OSI

#print axioms OSI.finite_tail
