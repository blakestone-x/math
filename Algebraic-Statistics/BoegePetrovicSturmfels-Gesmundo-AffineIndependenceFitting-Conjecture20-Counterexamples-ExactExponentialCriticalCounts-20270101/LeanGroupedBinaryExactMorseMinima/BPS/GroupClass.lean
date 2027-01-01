import BPS.Scalar
open scoped BigOperators
namespace BPS
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def activeCount (x : ι→ℝ) : ℕ := by classical exact (Finset.univ.filter (fun j=>x j≠0)).card

theorem active_product_erased (t u : ℝ) (x : ι→ℝ) (i : ι)
    (h : ∀j,x j=0 ∨ q (x j)=u) (hi : x i≠0) :
    (∏ j∈Finset.univ.erase i,H t (x j) (x j) (x j)/N (x j) (x j) (x j)) =
      (R t u)^(activeCount x-1) := by
  classical
  let S : Finset ι := Finset.univ.filter (fun j=>x j≠0)
  have hm : i∈S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hi⟩
  have hsplit :
      (∏ j∈Finset.univ.erase i,H t (x j) (x j) (x j)/N (x j) (x j) (x j)) =
      ∏ j∈S.erase i,H t (x j) (x j) (x j)/N (x j) (x j) (x j) := by
    symm
    apply Finset.prod_subset
    · intro j hj; exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hj).1,Finset.mem_univ _⟩
    · intro j hj hnot
      have hz : x j=0 := by
        by_contra! H
        exact hnot (Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hj).1,Finset.mem_filter.mpr ⟨Finset.mem_univ _,H⟩⟩)
      simp [hz,H,N,q]
  rw [hsplit]
  have hlocal (j : ι) (hj : j∈S.erase i) : H t (x j) (x j) (x j)/N (x j) (x j) (x j)=R t u := by
    have hq := (h j).resolve_left ((Finset.mem_filter.mp (Finset.mem_erase.mp hj).2).2)
    have hH : H t (x j) (x j) (x j)=Hq t (q (x j)) := by unfold H Hq q; ring
    have hN : N (x j) (x j) (x j)=q (x j)^3 := by unfold N; ring
    rw [hH,hN,hq,R]
  rw [Finset.prod_congr rfl hlocal,Finset.prod_const,Finset.card_erase_of_mem hm]
  rfl

theorem exact_group_characterization {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3)
    (x y z : ι→ℝ) :
    groupStationary t x y z ↔
      (x=y ∧ y=z) ∧ ((∀j,x j=0) ∨
        ∃u : ℝ,1<u ∧ (∃i,x i≠0) ∧ (∀j,x j=0 ∨ q (x j)=u) ∧
            u^2=2*t*(R t u)^(activeCount x-1)) := by
  classical
  have ht0 : 0<t := by linarith
  constructor
  · intro hs
    have he := group_all_equal ht0 ht2 x y z hs
    refine ⟨⟨funext (fun i=>(he i).1),funext (fun i=>(he i).2)⟩,?_⟩
    by_cases H : ∀j,x j=0
    · exact Or.inl H
    · push Not at H
      obtain ⟨i,hi⟩ := H
      let u := q (x i)
      have hu : 1<u := by unfold u q; nlinarith [sq_pos_of_ne_zero hi]
      have hm : ∀j,x j=0 ∨ q (x j)=u := by
        intro j; by_cases hj : x j=0
        · exact Or.inl hj
        · right; unfold u q; linarith [all_active_magnitudes_equal ht ht2 x y z hs i j hi hj]
      have hxy : y=x := funext (fun j=>(he j).1.symm)
      have hxz : z=x := funext (fun j=>((he j).1.trans (he j).2).symm)
      rw [hxy,hxz] at hs
      have h1 := (hs i).1
      have hq2 : q (x i)^2=2*effective t x x x i := by
        have h : x i*(q (x i)^2-2*effective t x x x i)=0 := by nlinarith
        exact sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_left hi)
      refine Or.inr ⟨u,hu,⟨i,hi⟩,hm,?_⟩
      unfold u
      rw [hq2,effective,active_product_erased t (q (x i)) x i hm hi]
      ring
  · rintro ⟨⟨rfl,rfl⟩,h⟩
    intro i
    rcases h with hz|⟨u,hu,hn,hm,hs⟩
    · simp [tripleStationary,hz i,q]
    · by_cases hi : x i=0
      · simp [tripleStationary,hi,q]
      · have hq := (hm i).resolve_left hi
        have he : q (x i)^2=2*effective t x x x i := by
          rw [hq,effective,active_product_erased t u x i hm hi]
          linarith
        have h1 : x i*q (x i)*q (x i)=effective t x x x i*(x i+x i) := by
          calc
            _ = x i*(q (x i))^2 := by ring
            _ = _ := by rw [he]; ring
        exact ⟨h1,h1,h1⟩

end BPS

#print axioms BPS.active_product_erased
#print axioms BPS.exact_group_characterization
