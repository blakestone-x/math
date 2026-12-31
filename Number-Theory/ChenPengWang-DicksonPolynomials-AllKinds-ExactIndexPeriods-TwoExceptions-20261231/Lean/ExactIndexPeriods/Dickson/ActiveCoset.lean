import Dickson.Global
namespace Dickson
open scoped BigOperators
variable {E : Type*} [Field E]

theorem inactive_square (a k u : E) (hi : ¬RootActive a k u) :
    u^2=(1-k)*a := by
  by_cases h : u*u=a
  · simp only [RootActive,h,if_true,not_or,not_not] at hi
    rw [pow_two,h,hi.1,sub_zero,one_mul]
  · simpa only [RootActive,h,if_false,not_not] using hi

theorem coset_index_injective {n : ℕ} (x g : Eˣ) (hg : orderOf g=n+1) :
    Function.Injective (fun i : Fin (n+1) => ((x*g^i.val : Eˣ) : E)) := by
  intro i j he
  have h := mul_left_cancel (Units.ext he)
  apply Fin.ext
  apply Nat.ModEq.eq_of_lt_of_lt _ i.isLt j.isLt
  have heq := pow_eq_pow_iff_modEq.mp h
  simpa only [hg] using heq

theorem inactive_count [DecidableEq E] {n : ℕ} (a k : E) (x g : Eˣ) (hg : orderOf g=n+1)
    (T : Finset (Fin (n+1))) (hTmem : ∀ i, i∈T ↔ ¬RootActive a k (↑(x*g^i.val : Eˣ))) :
    T.card≤ if (2:E)=0 then 1 else 2 := by
  classical
  let f := fun i : Fin (n+1) => ((x*g^i.val : Eˣ) : E)
  have hI := coset_index_injective x g hg
  by_cases hT : T.Nonempty
  · obtain ⟨i,hi⟩ := hT
    have hia := inactive_square a k (f i) ((hTmem i).mp hi)
    have hsub : T.image f⊆{f i,-f i} := by
      intro y hy
      obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp hy
      have hja := inactive_square a k (f j) ((hTmem j).mp hj)
      simpa using (sq_eq_sq_iff_eq_or_eq_neg.mp (hja.trans hia.symm))
    have hc := Finset.card_le_card hsub
    rw [Finset.card_image_of_injective _ hI] at hc
    by_cases h2 : (2:E)=0
    · rw [if_pos h2]
      have he : -f i=f i := by
        have hz : f i+f i=0 := by calc
          _ = 2*f i := by ring
          _ = 0 := by rw [h2,zero_mul]
        exact eq_of_sub_eq_zero (by linear_combination -hz)
      simpa [he] using hc
    · rw [if_neg h2]
      exact hc.trans Finset.card_le_two
  · have he := Finset.not_nonempty_iff_eq_empty.mp hT
    simp [he]

theorem source_active_coset [DecidableEq E] {n : ℕ} (a k : E) (x g : Eˣ) (hg : orderOf g=n+1)
    (hn : 2*(if (2:E)=0 then 1 else 2)<n+1) (t : ℕ) :
    (∀ i : Fin (n+1),RootActive a k (↑(x*g^i.val : Eˣ)) → (x*g^i.val)^t=1) ↔
      x^t=1 ∧ g^t=1 := by
  classical
  let S := (Finset.univ : Finset (Fin (n+1))).filter (fun i=>RootActive a k (↑(x*g^i.val : Eˣ)))
  have hc := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin (n+1)))) (fun i=>RootActive a k (↑(x*g^i.val : Eˣ)))
  rw [Finset.card_univ,Fintype.card_fin] at hc
  have hd := inactive_count a k x g hg ((Finset.univ : Finset (Fin (n+1))).filter (fun i=>¬RootActive a k (↑(x*g^i.val : Eˣ)))) (by simp)
  change S.card+_=_ at hc
  have hs : n+1<2*S.card := by omega
  rw [←source_coset_period g x (hg ▸ pow_orderOf_eq_one g) S hs t]
  simp [S]


#print axioms Dickson.inactive_square
#print axioms Dickson.coset_index_injective
#print axioms Dickson.inactive_count
#print axioms Dickson.source_active_coset

end Dickson
