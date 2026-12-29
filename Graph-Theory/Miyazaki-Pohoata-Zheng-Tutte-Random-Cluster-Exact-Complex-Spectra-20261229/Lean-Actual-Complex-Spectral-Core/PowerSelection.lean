import Coverage
namespace Tutte
open Complex Matrix Finset
open scoped BigOperators

theorem distinct_powers5 (x:ℂ) (hx:x≠0) (h:∀ d:ℕ,0<d→d≤4→x^d≠1) :
    Function.Injective (fun i:Fin 5=>x^(i.val+3)) := by
  intro i j he
  apply Fin.ext
  by_contra hn
  have aux (a b:Fin 5) (hab:a.val<b.val) (he:x^(a.val+3)=x^(b.val+3)):False := by
    let d:=b.val-a.val
    have hpow:x^d=1:=by
      apply mul_left_cancel₀ (pow_ne_zero (a.val+3) hx)
      rw [←pow_add,show a.val+3+d=b.val+3 by dsimp [d]; omega,mul_one,he]
    exact h d (by dsimp [d]; omega) (by dsimp [d]; omega) hpow
  rcases lt_or_gt_of_ne hn with hh|hh
  · exact aux i j hh he
  · exact aux j i hh he.symm

theorem high_order_case (x y:ℂ) (hx:x≠0) (hx1:x≠1) (hQ:(x-1)*(y-1)≠0)
    (hn:normSq x=1) (h:∀ d:ℕ,0<d→d≤4→x^d≠1) :
    ∃ k:ℕ,3≤k ∧ Lox (P (geom x k) y) := by
  classical
  let f : Fin 5 ↪ ℂ := ⟨fun i=>x^(i.val+3),distinct_powers5 x hx h⟩
  let Z:Finset ℂ:=Finset.univ.map f
  have hZ:Z.card=5:=by simp [Z]
  let U:Finset ℂ:=(Z.erase 1).erase (1-(x-1)*(y-1))
  have hU:2<U.card:=by
    have h1:=pred_card_le_card_erase (s:=Z) (a:=1)
    have h2:=pred_card_le_card_erase (s:=Z.erase 1) (a:=1-(x-1)*(y-1))
    dsimp [U]; omega
  obtain ⟨a,b,c,ha,hb,hc,hab,hac,hbc⟩:=two_lt_card_iff.mp hU
  have aux (z:ℂ) (hz:z∈U) :
      ∃ i:Fin 5,z=x^(i.val+3) ∧ z≠1 ∧ z+(x-1)*(y-1)-1≠0 := by
    have h1:=mem_erase.mp hz
    have h2:=mem_erase.mp h1.2
    obtain ⟨i,_,hi⟩:=mem_map.mp h2.2
    refine ⟨i,hi.symm,h2.1,?_⟩
    intro he
    apply h1.1
    linear_combination he
  obtain ⟨i,rfl,hi,hsi⟩:=aux a ha
  obtain ⟨j,rfl,hj,hsj⟩:=aux b hb
  obtain ⟨l,rfl,hl,hsl⟩:=aux c hc
  have hlox:=exists_lox_three_powers x y (i.val+3) (j.val+3) (l.val+3)
    hx1 hQ hn hi hj hl hsi hsj hsl hab hac hbc
  rcases hlox with hh|hh|hh
  · exact ⟨i.val+3,by omega,hh⟩
  · exact ⟨j.val+3,by omega,hh⟩
  · exact ⟨l.val+3,by omega,hh⟩

theorem geom3 (x:ℂ):geom x 3=x^2+x+1:=by simp [geom]; ring
theorem geom4 (x:ℂ):geom x 4=x^3+x^2+x+1:=by simp [geom]; ring
theorem geom5 (x:ℂ):geom x 5=x^4+x^3+x^2+x+1:=by simp [geom]; ring

theorem readout_exists (x y:ℂ) (hxy:¬((x=0 ∨ x=-1) ∧ y=0)) :
    ∃ k:ℕ,3≤k ∧ geom x k≠0 ∧ geom x k+y-1≠0 := by
  by_cases hx:x=0
  · subst x
    have hy:y≠0:=fun h=>hxy ⟨Or.inl rfl,h⟩
    exact ⟨3,by decide,by norm_num [geom3],by simpa [geom3] using hy⟩
  by_cases hx1:x=-1
  · subst x
    have hy:y≠0:=fun h=>hxy ⟨Or.inr rfl,h⟩
    exact ⟨3,by decide,by norm_num [geom3],by norm_num [geom3]; exact hy⟩
  have h34:geom x 3≠geom x 4:=by
    rw [geom3,geom4]
    intro he
    have hh:x^3=0:=by linear_combination -he
    exact pow_ne_zero _ hx hh
  have h45:geom x 4≠geom x 5:=by
    rw [geom4,geom5]
    intro he
    have hh:x^4=0:=by linear_combination -he
    exact pow_ne_zero _ hx hh
  have h35:geom x 3≠geom x 5:=by
    rw [geom3,geom5]
    intro he
    have hh:x^3*(x+1)=0:=by linear_combination -he
    rcases mul_eq_zero.mp hh with hh|hh
    · exact pow_ne_zero _ hx hh
    · apply hx1; linear_combination hh
  by_cases h3:geom x 3=0
  · have h4:geom x 4≠0:=fun h=>h34 (h3.trans h.symm)
    have h5:geom x 5≠0:=fun h=>h35 (h3.trans h.symm)
    by_cases t4:geom x 4+y-1=0
    · refine ⟨5,by decide,h5,?_⟩
      intro t5; apply h45; linear_combination t4-t5
    · exact ⟨4,by decide,h4,t4⟩
  · by_cases t3:geom x 3+y-1=0
    · by_cases h4:geom x 4=0
      · refine ⟨5,by decide,fun h=>h45 (h4.trans h.symm),?_⟩
        intro t5; apply h35; linear_combination t3-t5
      · refine ⟨4,by decide,h4,?_⟩
        intro t4; apply h34; linear_combination t3-t4
    · exact ⟨3,by decide,h3,t3⟩

end Tutte

#print axioms Tutte.distinct_powers5
#print axioms Tutte.high_order_case
#print axioms Tutte.geom3
#print axioms Tutte.geom4
#print axioms Tutte.geom5
#print axioms Tutte.readout_exists
