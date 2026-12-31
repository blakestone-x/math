import EOP.Optimum

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] {G : Graph V}

noncomputable def alpha (G : Graph V) : ℕ := by
  classical
  exact (Finset.univ.filter (independent G)).sup Finset.card

theorem alpha_bound {S : Finset V} (h : independent G S) : S.card≤alpha G := by
  classical
  exact Finset.le_sup (f:=Finset.card) (show S∈Finset.univ.filter (independent G) from by simp [h])

theorem alpha_attained (G : Graph V) : ∃ S : Finset V, independent G S ∧ S.card=alpha G := by
  classical
  have hn : (Finset.univ.filter (independent G)).Nonempty := ⟨∅,by simp [independent]⟩
  obtain ⟨S,hS,h⟩ := Finset.exists_mem_eq_sup _ hn Finset.card
  exact ⟨S,(Finset.mem_filter.mp hS).2,h.symm⟩

def independentForest (S : Finset V) (h : independent G S) : Forest G where
  sel := S
  parent := id
  parent_mem := fun _ hx => hx
  parent_fix := fun _ _ => rfl
  edge_iff := by
    intro x hx y hy
    have hn := h x hx y hy
    simp [hn]

noncomputable def centers (F : Forest G) : Finset V := by
  classical
  exact F.sel.filter fun x => F.parent x=x

noncomputable def isolated (F : Forest G) : Finset V := by
  classical
  exact (centers F).filter fun x => ¬F.HasLeaf x

theorem mem_centers (F : Forest G) (x : V) :
    x∈centers F ↔ x∈F.sel ∧ F.parent x=x := by
  classical
  simp [centers]

theorem mem_isolated (F : Forest G) (x : V) :
    x∈isolated F ↔ x∈F.sel ∧ F.parent x=x ∧ ¬F.HasLeaf x := by
  classical
  simp [isolated,mem_centers,and_assoc]

theorem centers_independent (F : Forest G) : independent G (centers F) := by
  intro x hx y hy he
  obtain ⟨hx,hxf⟩ := (mem_centers F x).1 hx
  obtain ⟨hy,hyf⟩ := (mem_centers F y).1 hy
  rcases (F.edge_iff x hx y hy).1 he with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact h1 (hxf.symm.trans h2)
  · exact h1 (hyf.symm.trans h2)

theorem leaves_independent (F : Forest G) : independent G F.leaves := by
  intro x hx y hy he
  obtain ⟨hx,hxf⟩ := (Forest.mem_leaves F).1 hx
  obtain ⟨hy,hyf⟩ := (Forest.mem_leaves F).1 hy
  rcases (F.edge_iff x hx y hy).1 he with ⟨_,h⟩ | ⟨_,h⟩
  · have H := F.parent_fix x hx
    rw [h] at H
    exact hyf H
  · have H := F.parent_fix y hy
    rw [h] at H
    exact hxf H

theorem leaves_isolated_independent (F : Forest G) : independent G (F.leaves ∪ isolated F) := by
  classical
  intro x hx y hy
  rcases Finset.mem_union.mp hx with hx|hx <;> rcases Finset.mem_union.mp hy with hy|hy
  · exact leaves_independent F x hx y hy
  · obtain ⟨hy,hyf,hyn⟩ := (mem_isolated F y).1 hy
    exact fun he => F.singleton_no_neighbor hy ((Forest.mem_leaves F).1 hx).1 hyf hyn (G.symm he)
  · obtain ⟨hx,hxf,hxn⟩ := (mem_isolated F x).1 hx
    exact F.singleton_no_neighbor hx ((Forest.mem_leaves F).1 hy).1 hxf hxn
  · obtain ⟨hx,hxf,hxn⟩ := (mem_isolated F x).1 hx
    exact F.singleton_no_neighbor hx ((mem_isolated F y).1 hy).1 hxf hxn

theorem independent_profile (S : Finset V) (h : independent G S) (a b c d : ℕ)
    (hac : a≤c) :
    profile a b c d (independentForest S h) = Fintype.card V*a+(c-a)*S.card := by
  classical
  unfold profile
  have H (x : V) : roleScore a b c d (independentForest S h) x =
      a+(if x∈S then c-a else 0) := by
    have hn : ¬(independentForest S h).HasLeaf x := by
      rintro ⟨y,_,he,hne⟩
      exact hne he
    have hp : (independentForest S h).parent x=x := rfl
    have hsel : (independentForest S h).sel=S := rfl
    by_cases hx : x∈S <;> simp [roleScore,hsel,hp,hx,hn]; omega
  simp_rw [H,Finset.sum_add_distrib]
  rw [← Finset.sum_filter]
  simp [Finset.sum_const]
  ring

theorem profile_case_AgtB (G : Graph V) (a b c d : ℕ)
    (hba : b<a) (hac : a≤c) (hdc : d≤c) :
    profileMax G a b c d = Fintype.card V*a+(c-a)*alpha G := by
  classical
  obtain ⟨F,hF⟩ := profileMax_attained G a b c d
  have hup (v : V) : roleScore a b c d F v ≤ a+(if v∈centers F then c-a else 0) := by
    by_cases hs : v∈F.sel
    · by_cases hp : F.parent v=v
      · by_cases ht : F.HasLeaf v <;> simp [roleScore,mem_centers,hs,hp,ht] <;> omega
      · simp [roleScore,mem_centers,hs,hp]
        omega
    · simp [roleScore,mem_centers,hs]
  have H := Finset.sum_le_sum (s:=Finset.univ) (fun v _ => hup v)
  change profile a b c d F ≤ _ at H
  rw [hF] at H
  have hh : ∑ v : V, (a+(if v∈centers F then c-a else 0)) =
      Fintype.card V*a+(c-a)*(centers F).card := by
    rw [Finset.sum_add_distrib,← Finset.sum_filter]
    simp [Finset.sum_const]
    ring
  rw [hh] at H
  have hα := alpha_bound (centers_independent F)
  apply le_antisymm
  · exact H.trans (by gcongr)
  · obtain ⟨S,hS,he⟩ := alpha_attained G
    have hs := profileMax_bound (independentForest S hS) a b c d
    rw [independent_profile S hS _ _ _ _ hac,he] at hs
    exact hs

theorem profile_case_zero (G : Graph V) (a : ℕ) :
    profileMax G a a a a = Fintype.card V*a+rho G := by
  classical
  have hs (F : Forest G) : profile a a a a F=Fintype.card V*a+F.score := by
    unfold profile
    have H (v : V) : roleScore a a a a F v = a+F.leafWeight v := by
      by_cases he : v∈F.sel
      · by_cases hp : F.parent v=v <;> simp [roleScore,Forest.leafWeight,he,hp]
      · simp [roleScore,Forest.leafWeight,he]
    simp_rw [H,Finset.sum_add_distrib,← Forest.score_sum]
    simp [Finset.sum_const]
  obtain ⟨F,hF⟩ := profileMax_attained G a a a a
  obtain ⟨E,_,he⟩ := (rho_best G).1
  have H := profileMax_bound E a a a a
  rw [hs,he] at H
  rw [← hF,hs] at H ⊢
  have hle := (rho_best G).2 F trivial
  omega

theorem profile_case_one_zero (G : Graph V) (a : ℕ) :
    profileMax G a a (a+1) a = Fintype.card V*a+alpha G := by
  classical
  have hs (F : Forest G) : profile a a (a+1) a F =
      Fintype.card V*a+(F.leaves ∪ isolated F).card := by
    unfold profile
    have H (v : V) : roleScore a a (a+1) a F v =
        a+(if v∈F.leaves∪isolated F then 1 else 0) := by
      by_cases hs : v∈F.sel
      · by_cases hp : F.parent v=v
        · by_cases ht : F.HasLeaf v <;> simp [roleScore,Forest.mem_leaves,mem_isolated,hs,hp,ht]
        · simp [roleScore,Forest.mem_leaves,mem_isolated,hs,hp]
      · simp [roleScore,Forest.mem_leaves,mem_isolated,hs]
    simp_rw [H,Finset.sum_add_distrib]
    rw [← Finset.card_filter]
    have he : (Finset.univ.filter fun v => v∈F.leaves∪isolated F)=F.leaves∪isolated F := by ext v; simp
    rw [he]
    simp [Finset.sum_const]
  obtain ⟨F,hF⟩ := profileMax_attained G a a (a+1) a
  have hα := alpha_bound (leaves_isolated_independent F)
  obtain ⟨S,hS,he⟩ := alpha_attained G
  have H := profileMax_bound (independentForest S hS) a a (a+1) a
  rw [independent_profile S hS _ _ _ _ (by omega),he] at H
  rw [← hF,hs] at H ⊢
  simp only [show a+1-a=1 by omega,one_mul] at H
  omega

noncomputable def sigma (G : Graph V) : ℕ :=
  Finset.univ.sup (fun F : Forest G => F.sel.card)

theorem profile_case_one_one (G : Graph V) (a : ℕ) :
    profileMax G a a (a+1) (a+1) = Fintype.card V*a+sigma G := by
  classical
  have hs (F : Forest G) : profile a a (a+1) (a+1) F = Fintype.card V*a+F.sel.card := by
    unfold profile
    have H (v : V) : roleScore a a (a+1) (a+1) F v = a+(if v∈F.sel then 1 else 0) := by
      by_cases hv : v∈F.sel <;> simp [roleScore,hv]
    simp_rw [H,Finset.sum_add_distrib]
    rw [← Finset.card_filter]
    have he : (Finset.univ.filter fun v => v∈F.sel)=F.sel := by ext v; simp
    rw [he]
    simp [Finset.sum_const]
  obtain ⟨F,hF⟩ := profileMax_attained G a a (a+1) (a+1)
  have hle : F.sel.card≤sigma G := Finset.le_sup (f := fun F : Forest G => F.sel.card) (Finset.mem_univ F)
  have hn : (Finset.univ : Finset (Forest G)).Nonempty := ⟨Forest.empty G,Finset.mem_univ _⟩
  obtain ⟨E,_,he⟩ := Finset.exists_mem_eq_sup _ hn (fun F : Forest G => F.sel.card)
  have H := profileMax_bound E a a (a+1) (a+1)
  rw [hs,← he] at H
  rw [← hF,hs] at H ⊢
  change Fintype.card V*a+sigma G ≤ _ at H
  omega

end EOP

#print axioms EOP.alpha_bound
#print axioms EOP.alpha_attained
#print axioms EOP.mem_centers
#print axioms EOP.mem_isolated
#print axioms EOP.centers_independent
#print axioms EOP.leaves_independent
#print axioms EOP.leaves_isolated_independent
#print axioms EOP.independent_profile
#print axioms EOP.profile_case_AgtB
#print axioms EOP.profile_case_zero
#print axioms EOP.profile_case_one_zero
#print axioms EOP.profile_case_one_one
