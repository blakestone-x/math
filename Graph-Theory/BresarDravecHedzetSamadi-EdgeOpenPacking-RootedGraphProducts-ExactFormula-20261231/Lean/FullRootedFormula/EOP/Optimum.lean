import EOP.Lower

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {V W : Type*} [Fintype V] [Fintype W]
variable {G : Graph V} {H : Graph W} {r : W}

theorem Forest.extensional {X : Type*} {J : Graph X} {F E : Forest J}
    (hs : F.sel=E.sel) (hp : F.parent=E.parent) : F=E := by
  cases F; cases E
  congr

instance {X : Type*} [Fintype X] (J : Graph X) : Finite (Forest J) := by
  classical
  exact Finite.of_injective (fun F : Forest J => (F.sel,F.parent)) (fun F E h =>
    Forest.extensional (congrArg Prod.fst h) (congrArg Prod.snd h))

noncomputable instance {X : Type*} [Fintype X] (J : Graph X) : Fintype (Forest J) :=
  Fintype.ofFinite _

noncomputable def optimum {X : Type*} [Fintype X] {J : Graph X} (P : Forest J → Prop) : ℕ := by
  classical
  exact (Finset.univ.filter P).sup Forest.score

theorem optimum_best {X : Type*} [Fintype X] {J : Graph X} (P : Forest J → Prop)
    (h : ∃ F, P F) : Best P (optimum P) := by
  classical
  obtain ⟨F,hF⟩ := h
  have hn : (Finset.univ.filter P : Finset (Forest J)).Nonempty := ⟨F,by simp [hF]⟩
  obtain ⟨E,hE,he⟩ := Finset.exists_mem_eq_sup _ hn Forest.score
  exact ⟨⟨E,(Finset.mem_filter.mp hE).2,he.symm⟩,
    fun F hF => Finset.le_sup (f:=Forest.score) (show F ∈ Finset.univ.filter P from by simp [hF])⟩

noncomputable def rho (G : Graph V) : ℕ := optimum (fun _ : Forest G => True)
noncomputable def A (H : Graph W) (r : W) : ℕ := optimum (AvoidRoot (H:=H) r)
noncomputable def B (H : Graph W) (r : W) : ℕ := optimum (AvoidClosed (H:=H) r)
noncomputable def D (H : Graph W) (r : W) : ℕ := optimum (Centered (H:=H) r)

theorem rho_best (G : Graph V) : Best (fun _ : Forest G => True) (rho G) :=
  optimum_best _ ⟨Forest.empty G,trivial⟩

theorem A_best (H : Graph W) (r : W) : Best (AvoidRoot (H:=H) r) (A H r) :=
  optimum_best _ ⟨Forest.empty H,by simp [AvoidRoot,Forest.empty]⟩

theorem B_best (H : Graph W) (r : W) : Best (AvoidClosed (H:=H) r) (B H r) :=
  optimum_best _ ⟨Forest.empty H,by simp [AvoidClosed,Forest.empty]⟩

theorem D_best (H : Graph W) (r : W) : Best (Centered (H:=H) r) (D H r) := by
  let E := (Forest.empty H).adjoinIsolated r (by simp [Forest.empty]) (by simp [Forest.empty])
  exact optimum_best _ ⟨E,by simp [E,Centered,Forest.adjoinIsolated,Forest.empty]⟩

noncomputable def profileMax (G : Graph V) (a b c d : ℕ) : ℕ :=
  Finset.univ.sup (profile a b c d : Forest G → ℕ)

theorem profileMax_bound (F : Forest G) (a b c d : ℕ) :
    profile a b c d F ≤ profileMax G a b c d := by
  exact Finset.le_sup (Finset.mem_univ F)

theorem profileMax_attained (G : Graph V) (a b c d : ℕ) :
    ∃ F : Forest G, profile a b c d F=profileMax G a b c d := by
  have hn : (Finset.univ : Finset (Forest G)).Nonempty := ⟨Forest.empty G,Finset.mem_univ _⟩
  obtain ⟨F,_,h⟩ := Finset.exists_mem_eq_sup _ hn (profile a b c d)
  exact ⟨F,h.symm⟩

theorem exact_rooted_profile (G : Graph V) (H : Graph W) (r : W) :
    rho (rootedProduct G H r) = profileMax G (A H r) (B H r) (rho H) (D H r) := by
  obtain ⟨P,_,hP⟩ := (rho_best (rootedProduct G H r)).1
  have hup := product_upper P (A_best H r) (B_best H r) (rho_best H) (D_best H r)
  rw [hP] at hup
  have hmax := hup.trans (profileMax_bound (baseForest P) _ _ _ _)
  obtain ⟨F,hF⟩ := profileMax_attained G (A H r) (B H r) (rho H) (D H r)
  obtain ⟨Q,hQ⟩ := product_realizes F (A_best H r) (B_best H r) (rho_best H) (D_best H r)
  have hq := (rho_best (rootedProduct G H r)).2 Q trivial
  rw [hQ,hF] at hq
  exact le_antisymm hmax hq

theorem local_inequalities (H : Graph W) (r : W) :
    B H r ≤ A H r ∧ A H r ≤ rho H ∧ B H r ≤ D H r ∧ D H r ≤ rho H := by
  obtain ⟨FA,hFA,ha⟩ := (A_best H r).1
  obtain ⟨FB,hFB,hb⟩ := (B_best H r).1
  obtain ⟨FD,hFD,hd⟩ := (D_best H r).1
  have hbA := (A_best H r).2 FB hFB.1
  rw [hb] at hbA
  have haC := (rho_best H).2 FA trivial
  rw [ha] at haC
  have hdC := (rho_best H).2 FD trivial
  rw [hd] at hdC
  let E := FB.adjoinIsolated r hFB.1 hFB.2
  have he : Centered r E := by simp [E,Centered,Forest.adjoinIsolated]
  have hEscore : E.score=B H r := (Forest.adjoin_score FB r hFB.1 hFB.2).trans hb
  have hbd := (D_best H r).2 E he
  rw [hEscore] at hbd
  exact ⟨hbA,haC,hbd,hdC⟩

theorem erase_leaf_score (F : Forest H) {r : W} (hr : r∈F.leaves) :
    ∃ E : Forest H, AvoidRoot r E ∧ E.score+1=F.score := by
  classical
  let E := F.restrict (Finset.univ.erase r)
  have hleaf := (Forest.mem_leaves F).1 hr
  refine ⟨E,by simp [AvoidRoot,E,Forest.restrict],?_⟩
  have h : E.leaves = F.leaves.erase r := by
    ext x
    rw [Forest.mem_leaves,Finset.mem_erase,Forest.mem_leaves]
    constructor
    · rintro ⟨hx,hp⟩
      obtain ⟨hxF,hxS⟩ := Finset.mem_inter.mp hx
      have hn := (Finset.mem_erase.mp hxS).1
      refine ⟨hn,hxF,?_⟩
      intro he
      change (if F.parent x∈Finset.univ.erase r then F.parent x else x)≠x at hp
      simp [he] at hp
    · rintro ⟨hn,hx,hp⟩
      have hpr : F.parent x≠r := by
        intro he
        exact F.leaf_not_hasLeaf hleaf.2 ⟨x,hx,he,hn⟩
      refine ⟨Finset.mem_inter.mpr ⟨hx,by simp [hn]⟩,?_⟩
      change (if F.parent x∈Finset.univ.erase r then F.parent x else x)≠x
      simp [hpr,hp]
  rw [Forest.score,h,Finset.card_erase_of_mem hr]
  have H := Finset.card_pos.mpr ⟨r,hr⟩
  change F.leaves.card-1+1=F.leaves.card
  omega

theorem large_root_gain (H : Graph W) (r : W) :
    A H r+2≤rho H → D H r=rho H := by
  intro h
  obtain ⟨F,_,hf⟩ := (rho_best H).1
  have hr : r∈F.sel := by
    by_contra hn
    have H := (A_best H r).2 F hn
    omega
  have hfix : F.parent r=r := by
    by_contra hn
    obtain ⟨E,hE,he⟩ := erase_leaf_score F ((Forest.mem_leaves F).2 ⟨hr,hn⟩)
    have H := (A_best H r).2 E hE
    omega
  have hFD := (D_best H r).2 F ⟨hr,hfix⟩
  have hDC := (local_inequalities H r).2.2.2
  omega

end EOP

#print axioms EOP.Forest.extensional
#print axioms EOP.optimum_best
#print axioms EOP.rho_best
#print axioms EOP.A_best
#print axioms EOP.B_best
#print axioms EOP.D_best
#print axioms EOP.profileMax_bound
#print axioms EOP.profileMax_attained
#print axioms EOP.exact_rooted_profile
#print axioms EOP.local_inequalities
#print axioms EOP.erase_leaf_score
#print axioms EOP.large_root_gain
