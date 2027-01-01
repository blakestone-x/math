import SimpleBound
open CD Subgroup Finset
namespace Solvability
noncomputable section
open scoped Classical
variable {G S : Type} [Group G] [Finite G] [Group S] [Finite S]

theorem minimal (ns : ¬IsSolvable G) :
    ∃ K : Subgroup G, ¬IsSolvable K ∧ ∀ H : Subgroup K, H ≠ ⊤ → IsSolvable H := by
  let T := (pool (Subgroup G)).filter fun H : Subgroup G => ¬IsSolvable H
  have ne : T.Nonempty := by
    refine ⟨⊤,mem_filter.mpr ⟨in_pool _,fun _ => ns ?_⟩⟩
    exact solvable_of_surjective (MonoidHom.range_eq_top.mp (range_subtype ⊤))
  obtain ⟨K,hK,small⟩ := T.exists_min_image (fun H => Nat.card ↥H) ne
  refine ⟨K,(mem_filter.mp hK).2,?_⟩
  intro H h
  by_contra bad
  let V := H.map K.subtype
  have nv : ¬ IsSolvable V := by
    intro _
    let f := K.subtype.comp H.subtype
    let g := f.codRestrict V (fun x => ⟨x,x.property,rfl⟩)
    exact bad (solvable_of_solvable_injective (f := g) fun _ _ e =>
      Subtype.ext (Subtype.ext (congrArg (fun z : V => (z:G)) e)))
  have le := small V (mem_filter.mpr ⟨in_pool _,nv⟩)
  unfold V at le
  rw [card_map_of_injective K.subtype_injective] at le
  exact h (H.card_eq_iff_eq_top.mp (le_antisymm H.card_le_card_group le))

theorem simple_quotient (ns : ¬IsSolvable G) (mi : ∀ H : Subgroup G, H ≠ ⊤ → IsSolvable H) :
    ∃ (S : Type) (_ : Group S) (_ : Finite S) (_ : IsSimpleGroup S) (f : G →* S),
      Function.Surjective f ∧ ¬IsSolvable S := by
  let T := (pool (Subgroup G)).filter fun H => H.Normal ∧ H ≠ ⊤
  have nt : Nontrivial G := by
    by_contra h
    haveI := not_nontrivial_iff_subsingleton.mp h
    exact ns (isSolvable_of_comm fun _ _ => Subsingleton.elim _ _)
  have ne : T.Nonempty := ⟨⊥,mem_filter.mpr ⟨in_pool _,inferInstance,bot_ne_top⟩⟩
  obtain ⟨N,hN,big⟩ := T.exists_max_image (fun H => Nat.card ↥H) ne
  obtain ⟨nm,pr⟩ := (mem_filter.mp hN).2
  haveI := nm
  let f := QuotientGroup.mk' N
  have hf := QuotientGroup.mk'_surjective N
  have kn : f.ker = N := QuotientGroup.ker_mk' N
  have no : ¬IsSolvable (G ⧸ N) := by
    intro _
    haveI := mi N pr
    exact ns (solvable_of_ker_le_range N.subtype f (by rw [kn,N.range_subtype]))
  haveI : Nontrivial (G ⧸ N) := Finite.one_lt_card_iff_nontrivial.mp (one_lt_index_of_ne_top pr)
  haveI : IsSimpleGroup (G ⧸ N) := by
    constructor
    intro H hn
    by_cases t : H = ⊤
    · exact .inr t
    have out : H.comap f ≠ ⊤ := fun e => t (comap_injective hf (e.trans (comap_top f).symm))
    have ge := big _ (mem_filter.mpr ⟨in_pool _,hn.comap f,out⟩)
    have eq := eq_of_le_of_card_ge (kn.ge.trans (ker_le_comap f H)) ge
    exact .inl (comap_injective hf (eq.symm.trans kn.symm))
  exact ⟨G ⧸ N,inferInstance,inferInstance,inferInstance,f,hf,no⟩

theorem section_count [IsSimpleGroup S] (K : Subgroup G) (f : K →* S)
    (hf : Function.Surjective f) : total S ≤ delta G + 2 := by
  let F := fun H : Subgroup S => (H.comap f).map K.subtype
  have inj : Function.Injective F := (Subgroup.map_injective K.subtype_injective).comp
    (comap_injective hf)
  letI := Fintype.ofFinite (Subgroup S)
  have sub : univ.image F ⊆ insert (F ⊥) (insert K (misses ⊤)) := by
    intro U h
    obtain ⟨H,_,rfl⟩ := mem_image.mp h
    by_cases b : H = ⊥
    · exact mem_insert.mpr (.inl (congrArg F b))
    refine mem_insert.mpr (.inr (mem_insert.mpr ?_))
    refine or_iff_not_imp_left.mpr fun ne => mem_misses.mpr ⟨le_top,fun mx => ?_⟩
    obtain ⟨B,ub,bk,_,normal⟩ := normal_step mx (lt_of_le_of_ne (map_subtype_le _) ne)
    let V := B.subgroupOf K
    have le : H.comap f ≤ V := map_le_iff_le_comap.mp ub
    have kt : f.ker ≤ V := (ker_le_comap f H).trans le
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal _ (normal.map f hf) with s|s
    · have lo : H ≤ V.map f := (map_comap_eq_self_of_surjective hf H).ge.trans (map_mono le)
      exact b (bot_unique (lo.trans s.le))
    have e : V = ⊤ := (comap_map_eq_self kt).symm.trans ((congrArg (Subgroup.comap f) s).trans (comap_top _))
    exact bk.2 (subgroupOf_eq_top.mp e)
  have h := (Finset.card_le_card sub).trans (card_insert_le _ _)
  have h' := card_insert_le K (misses ⊤)
  rw [card_image_of_injective _ inj,card_univ,← Nat.card_eq_fintype_card] at h
  rw [misses_top] at h'
  unfold total
  omega

theorem nonsolvable (ns : ¬IsSolvable G) : 57 ≤ delta G := by
  obtain ⟨K,nk,mi⟩ := minimal ns
  obtain ⟨S,g,s,i,f,hf,no⟩ := simple_quotient nk mi
  have h := section_count K f hf
  have := simple_lower no
  omega
end
end Solvability
