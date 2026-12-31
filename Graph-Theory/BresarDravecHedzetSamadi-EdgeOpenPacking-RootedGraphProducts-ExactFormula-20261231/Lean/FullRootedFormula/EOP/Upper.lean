import EOP.Pullback

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false

variable {V W : Type*} [Fintype V] [Fintype W]
variable {G : Graph V} {H : Graph W} {r : W}

def AvoidRoot (r : W) (F : Forest H) : Prop := r∉F.sel
def AvoidClosed (r : W) (F : Forest H) : Prop := r∉F.sel ∧ ∀ x∈F.sel, ¬H.Adj r x
def Centered (r : W) (F : Forest H) : Prop := r∈F.sel ∧ F.parent r=r

def Best {X : Type*} {J : Graph X} (P : Forest J → Prop) (k : ℕ) : Prop :=
  (∃ F, P F ∧ F.score=k) ∧ ∀ F, P F → F.score≤k

noncomputable def roleScore (A B C D : ℕ) (F : Forest G) (v : V) : ℕ := by
  classical
  exact if v∉F.sel then A else if F.parent v≠v then B+1 else if F.HasLeaf v then D else C

noncomputable def profile (A B C D : ℕ) (F : Forest G) : ℕ :=
  ∑ v : V, roleScore A B C D F v

theorem erase_isolated {F : Forest H} (_hr : r∈F.sel) (hf : F.parent r=r)
    (hn : ∀ x∈F.sel, ¬H.Adj r x) :
    ∃ E : Forest H, AvoidClosed r E ∧ E.score=F.score := by
  classical
  let E := F.restrict (Finset.univ.erase r)
  refine ⟨E,⟨?_,?_⟩,?_⟩
  · simp [E,Forest.restrict]
  · intro x hx
    have hx' : x∈F.sel := (Finset.mem_inter.mp hx).1
    exact hn x hx'
  · have Hleaves : E.leaves=F.leaves := by
      ext x
      rw [Forest.mem_leaves,Forest.mem_leaves]
      constructor
      · rintro ⟨hx,hp⟩
        obtain ⟨hxF,hxS⟩ := Finset.mem_inter.mp hx
        refine ⟨hxF,?_⟩
        intro he
        change (if F.parent x∈Finset.univ.erase r then F.parent x else x)≠x at hp
        simp [he] at hp
      · rintro ⟨hx,hp⟩
        have hx' : x≠r := fun he => hp (he ▸ hf)
        have hpr : F.parent x≠r := by
          intro he
          have hadj := F.parent_adj hx hp
          rw [he] at hadj
          exact hn x hx (H.symm hadj)
        refine ⟨Finset.mem_inter.mpr ⟨hx,by simp [hx']⟩,?_⟩
        change (if F.parent x∈Finset.univ.erase r then F.parent x else x)≠x
        simp [hpr,hp]
    simp [Forest.score,Hleaves]

theorem copy_leaf_root_isolated (F : Forest (rootedProduct G H r)) (v : V)
    (hv : v∈(baseForest F).leaves) :
    (copyForest F v).parent r=r ∧
      ∀ x∈(copyForest F v).sel, ¬H.Adj r x := by
  obtain ⟨hs,w,hw,hp⟩ := (base_leaf F v).1 hv
  have hnot : ¬∃ k : W, copyEmbedding v k = F.parent (copyEmbedding v r) := by
    rintro ⟨k,hk⟩
    change (v,k)=F.parent (v,r) at hk
    rw [hp] at hk
    exact hw (congrArg Prod.fst hk)
  refine ⟨?_,?_⟩
  · change F.pulledParent (copyEmbedding v) r = r
    unfold Forest.pulledParent
    rw [dif_neg hnot]
  · intro x hx he
    have hx' := (copy_mem F v x).1 hx
    have he' := (copy_adj (G:=G) (r:=r) v r x).2 he
    have hn : F.parent (v,r) ≠ (v,r) := by
      rw [hp]; intro hh; exact hw (congrArg Prod.fst hh).symm
    have hq := F.leaf_unique_neighbor hs hx' hn he'
    rw [hp] at hq
    exact hw (congrArg Prod.fst hq)

theorem copy_centered (F : Forest (rootedProduct G H r)) (v : V)
    (hv : v∈(baseForest F).sel) (hc : (baseForest F).HasLeaf v) :
    Centered r (copyForest F v) := by
  have hs := (base_mem F v).1 hv
  obtain ⟨w,hw,he,hne⟩ := hc
  have hwF := (base_mem F w).1 hw
  have hp : F.parent (w,r)=(v,r) :=
    (F.pulled_ne_iff (e := rootEmbedding r) hne).1 he
  have hf := F.parent_fix (w,r) hwF
  rw [hp] at hf
  exact ⟨(copy_mem F v r).2 hs,F.pulled_eq (e := copyEmbedding v) hf⟩

theorem local_upper (F : Forest (rootedProduct G H r)) (v : V)
    {A B C D : ℕ} (hA : Best (AvoidRoot (H:=H) r) A)
    (hB : Best (AvoidClosed (H:=H) r) B)
    (hC : Best (fun _ : Forest H => True) C)
    (hD : Best (Centered (H:=H) r) D) :
    (copyForest F v).score+(baseForest F).leafWeight v ≤ roleScore A B C D (baseForest F) v := by
  classical
  by_cases hsel : v∈(baseForest F).sel
  · by_cases hp : (baseForest F).parent v≠v
    · have hleaf := (Forest.mem_leaves (baseForest F)).2 ⟨hsel,hp⟩
      obtain ⟨hf,hn⟩ := copy_leaf_root_isolated F v hleaf
      have hr : r∈(copyForest F v).sel := (copy_mem F v r).2 ((base_mem F v).1 hsel)
      obtain ⟨E,hE,he⟩ := erase_isolated hr hf hn
      have H := hB.2 E hE
      simp [roleScore,Forest.leafWeight,hsel,hp]
      omega
    · by_cases hc : (baseForest F).HasLeaf v
      · have H := hD.2 (copyForest F v) (copy_centered F v hsel hc)
        simpa [roleScore,Forest.leafWeight,hsel,hp,hc] using H
      · have H := hC.2 (copyForest F v) trivial
        simpa [roleScore,Forest.leafWeight,hsel,hp,hc] using H
  · have hr : AvoidRoot r (copyForest F v) := fun hh => hsel ((base_mem F v).2 ((copy_mem F v r).1 hh))
    have H := hA.2 (copyForest F v) hr
    simpa [roleScore,Forest.leafWeight,hsel] using H

theorem product_upper (F : Forest (rootedProduct G H r))
    {A B C D : ℕ} (hA : Best (AvoidRoot (H:=H) r) A)
    (hB : Best (AvoidClosed (H:=H) r) B)
    (hC : Best (fun _ : Forest H => True) C)
    (hD : Best (Centered (H:=H) r) D) :
    F.score ≤ profile A B C D (baseForest F) := by
  rw [score_decomp,profile]
  exact Finset.sum_le_sum fun v _ => local_upper F v hA hB hC hD

end EOP

#print axioms EOP.erase_isolated
#print axioms EOP.copy_leaf_root_isolated
#print axioms EOP.copy_centered
#print axioms EOP.local_upper
#print axioms EOP.product_upper
