import PartitionGlobal
namespace IndependentPartitions
open Finset
open scoped BigOperators
variable {X : Type*} [Fintype X] [DecidableEq X]
variable (a : X → X → Prop)

def ProperColoring (q : ℕ) :=
  {f : X → Fin q // ∀ u v, u ≠ v → a u v → f u ≠ f v}
noncomputable instance (q : ℕ) : Fintype (ProperColoring a q) := by
  classical
  unfold ProperColoring
  infer_instance

def colorFiber {q : ℕ} (f : X → Fin q) (c : Fin q) : Finset X :=
  univ.filter (fun u => f u=c)
def colorBlocks {q : ℕ} (f : X → Fin q) : Finset (Finset X) :=
  (univ.image f).image (colorFiber f)

theorem colorBlocks_card_le {q : ℕ} (f : X → Fin q) : (colorBlocks f).card ≤ q := by
  have h : (colorBlocks f).card ≤ (univ.image f).card := card_image_le
  exact h.trans (by simpa using card_le_univ (univ.image f))

theorem colorBlocks_partition {q : ℕ} (f : X → Fin q) :
    IsPartition (colorBlocks f) (colorBlocks f).card := by
  refine ⟨rfl, ?_, ?_, ?_⟩
  · intro D hD
    obtain ⟨c,hc,rfl⟩ := mem_image.mp hD
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hc
    exact ⟨u,by simp [colorFiber]⟩
  · intro u
    refine ⟨colorFiber f (f u),mem_image.mpr ⟨f u,mem_image.mpr ⟨u,mem_univ _,rfl⟩,rfl⟩,?_⟩
    simp [colorFiber]
  · intro D hD E hE hi
    obtain ⟨c,hc,rfl⟩ := mem_image.mp hD
    obtain ⟨d,hd,rfl⟩ := mem_image.mp hE
    obtain ⟨u,hu⟩ := hi
    obtain ⟨h1,h2⟩ := mem_inter.mp hu
    have hc : f u=c := (mem_filter.mp h1).2
    have hd : f u=d := (mem_filter.mp h2).2
    rw [hc.symm.trans hd]

theorem colorBlocks_independent {q : ℕ} (f : ProperColoring a q) :
    ∀ D ∈ colorBlocks f.1, Independent a D := by
  intro D hD
  obtain ⟨c,hc,rfl⟩ := mem_image.mp hD
  intro u hu v hv hne ha
  exact f.2 u v hne ha ((mem_filter.mp hu).2.trans (mem_filter.mp hv).2.symm)

def ColoredPartitions (q : ℕ) :=
  (j : Fin (q+1)) × (P : GraphPart a j.val) × (P.1.1 ↪ Fin q)
noncomputable instance (q : ℕ) : Fintype (ColoredPartitions a q) := by
  classical
  unfold ColoredPartitions
  infer_instance

noncomputable def labelColor {j q : ℕ} (P : GraphPart a j) (f : P.1.1 ↪ Fin q) :
    ProperColoring a q :=
  ⟨fun u => f (oldLabel a P u), by
    intro u v hne ha he
    have h := f.injective he
    have hu := oldLabel_mem a P u
    have hv := oldLabel_mem a P v
    rw [← h] at hv
    exact P.2 _ (oldLabel a P u).2 u hu v hv hne ha⟩

theorem labelColor_blocks {j q : ℕ} (P : GraphPart a j) (f : P.1.1 ↪ Fin q) :
    colorBlocks (labelColor a P f).1 = P.1.1 := by
  ext D
  constructor
  · intro hD
    obtain ⟨c,hc,rfl⟩ := mem_image.mp hD
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hc
    have he : colorFiber (labelColor a P f).1 ((labelColor a P f).1 u) =
        (oldLabel a P u).1 := by
      ext v
      simp only [colorFiber,mem_filter,mem_univ,true_and]
      change f (oldLabel a P v)=f (oldLabel a P u) ↔ _
      constructor
      · intro h
        have h' := f.injective h
        simpa [h'] using oldLabel_mem a P v
      · intro h
        rw [oldLabel_eq a P _ _ h]
    rw [he]
    exact (oldLabel a P u).2
  · intro hD
    obtain ⟨u,hu⟩ := P.1.2.2.1 D hD
    have he : colorFiber (labelColor a P f).1 ((labelColor a P f).1 u) = D := by
      ext v
      simp only [colorFiber,mem_filter,mem_univ,true_and]
      change f (oldLabel a P v)=f (oldLabel a P u) ↔ _
      rw [oldLabel_eq a P ⟨D,hD⟩ u hu]
      constructor
      · intro h
        have he := f.injective h
        simpa [he] using oldLabel_mem a P v
      · intro hv
        rw [oldLabel_eq a P ⟨D,hD⟩ v hv]
    exact mem_image.mpr ⟨(labelColor a P f).1 u,mem_image.mpr ⟨u,mem_univ _,rfl⟩,he⟩

noncomputable def coloringFromParts (q : ℕ) (D : ColoredPartitions a q) : ProperColoring a q :=
  labelColor a D.2.1 D.2.2

theorem coloringFromParts_inj (q : ℕ) : Function.Injective (coloringFromParts a q) := by
  rintro ⟨j,P,f⟩ ⟨j',P',f'⟩ h
  have he : P.1.1 = P'.1.1 := by
    rw [← labelColor_blocks a P f,← labelColor_blocks a P' f']
    exact congrArg (fun g : ProperColoring a q => colorBlocks g.1) h
  have hj : j = j' := Fin.ext (P.1.2.1.symm.trans ((congrArg Finset.card he).trans P'.1.2.1))
  subst j'
  have hp : P = P' := by apply Subtype.ext; apply Subtype.ext; exact he
  subst P'
  have hf : f = f' := by
    apply Function.Embedding.ext
    intro D
    obtain ⟨u,hu⟩ := oldLabel_surjective a P D
    have hh := congrArg (fun g : ProperColoring a q => g.1 u) h
    change f (oldLabel a P u) = f' (oldLabel a P u) at hh
    simpa [hu] using hh
  subst f'
  rfl

noncomputable def partitionFromColor {q : ℕ} (f : ProperColoring a q) :
    GraphPart a (colorBlocks f.1).card :=
  ⟨⟨colorBlocks f.1,colorBlocks_partition f.1⟩,colorBlocks_independent a f⟩

noncomputable def colorsOfBlocks {q : ℕ} (f : ProperColoring a q) :
    (partitionFromColor a f).1.1 ↪ Fin q where
  toFun D := Classical.choose ((mem_image.mp D.2 : ∃ c ∈ univ.image f.1, colorFiber f.1 c = D.1))
  inj' D E h := by
    apply Subtype.ext
    have hD := (Classical.choose_spec ((mem_image.mp D.2 : ∃ c ∈ univ.image f.1, colorFiber f.1 c = D.1))).2
    have hE := (Classical.choose_spec ((mem_image.mp E.2 : ∃ c ∈ univ.image f.1, colorFiber f.1 c = E.1))).2
    exact hD.symm.trans ((congrArg (colorFiber f.1) h).trans hE)

theorem coloringFromParts_surj (q : ℕ) : Function.Surjective (coloringFromParts a q) := by
  intro f
  refine ⟨⟨⟨(colorBlocks f.1).card,Nat.lt_succ_of_le (colorBlocks_card_le f.1)⟩,
    partitionFromColor a f, colorsOfBlocks a f⟩, ?_⟩
  apply Subtype.ext
  funext u
  change colorsOfBlocks a f (oldLabel a (partitionFromColor a f) u) = f.1 u
  let D := oldLabel a (partitionFromColor a f) u
  have hD := (Classical.choose_spec ((mem_image.mp D.2 :
    ∃ c ∈ univ.image f.1, colorFiber f.1 c = D.1))).2
  have hu := oldLabel_mem a (partitionFromColor a f) u
  change u ∈ D.1 at hu
  rw [← hD] at hu
  exact (mem_filter.mp hu).2.symm

noncomputable def coloringPartitionEquiv (q : ℕ) : ColoredPartitions a q ≃ ProperColoring a q :=
  Equiv.ofBijective _ ⟨coloringFromParts_inj a q,coloringFromParts_surj a q⟩

noncomputable def fallingCount (j q : ℕ) : ℕ := Fintype.card (Fin j ↪ Fin q)

omit [Fintype X] in
theorem label_injections_card (j q : ℕ) (P : GraphPart a j) :
    Fintype.card (P.1.1 ↪ Fin q) = fallingCount j q := by
  classical
  let e : P.1.1 ≃ Fin j := (Fintype.equivFin _).trans (finCongr (by rw [Fintype.card_coe,P.1.2.1]))
  exact Fintype.card_congr ⟨fun f => e.symm.toEmbedding.trans f,
    fun f => e.toEmbedding.trans f,
    by intro f; ext x; simp,by intro f; ext x; simp⟩

theorem properColoring_count (q : ℕ) :
    Fintype.card (ProperColoring a q) =
      ∑ j : Fin (q+1), Fintype.card (GraphPart a j.val) * fallingCount j.val q := by
  rw [← Fintype.card_congr (coloringPartitionEquiv a q)]
  rw [show Fintype.card (ColoredPartitions a q) =
    Fintype.card ((j : Fin (q+1)) × (P : GraphPart a j.val) × (P.1.1 ↪ Fin q)) by rfl]
  rw [Fintype.card_sigma]
  simp_rw [Fintype.card_sigma,label_injections_card]
  simp

theorem all_finite_coloring_inequality (r q : ℕ) (hr : 0 < r) (hsym : Symmetric a)
    (hmax : ∀ T : Finset X, Independent a T → T.card ≤ r)
    (sz : Fin r → ℕ) (hbal : Balanced sz) (hsz : ∑ c,sz c=Fintype.card X) :
    Fintype.card (ProperColoring a q) ≤ Fintype.card (ProperColoring (cliqueAdj sz) q) := by
  rw [properColoring_count,properColoring_count]
  apply sum_le_sum
  intro j hj
  exact Nat.mul_le_mul_right _ (all_finite_partition_coefficients a r j.val hr hsym hmax sz hbal hsz)

section CliqueColors
variable {C : Type*} [Fintype C] [DecidableEq C]
variable (sz : C → ℕ)
def cliqueColorEquiv (q : ℕ) :
    ProperColoring (cliqueAdj sz) q ≃ ((i : C) → Fin (sz i) ↪ Fin q) where
  toFun f i := ⟨fun j => f.1 ⟨i,j⟩,by
    intro j k he
    by_contra hn
    exact f.2 ⟨i,j⟩ ⟨i,k⟩ (fun hh => hn (by injection hh)) rfl he⟩
  invFun f := ⟨fun u => f u.1 u.2,by
    rintro ⟨i,j⟩ ⟨i',j'⟩ hne hsame h
    change i=i' at hsame
    subst i'
    have hh := (f i).injective h
    change j=j' at hh
    exact hne (by rw [hh])⟩
  left_inv f := by apply Subtype.ext; funext x; rcases x with ⟨i,j⟩; rfl
  right_inv f := by funext i; apply Function.Embedding.ext; intro j; rfl

theorem clique_coloring_formula (q : ℕ) :
    Fintype.card (ProperColoring (cliqueAdj sz) q) = ∏ i, fallingCount (sz i) q := by
  rw [Fintype.card_congr (cliqueColorEquiv sz q),Fintype.card_pi]
  rfl

theorem clique_coloring_positive (q : ℕ) (h : ∀ i, sz i ≤ q) :
    0 < Fintype.card (ProperColoring (cliqueAdj sz) q) := by
  apply Fintype.card_pos_iff.mpr
  exact ⟨(cliqueColorEquiv sz q).symm (fun i => ⟨Fin.castLE (h i),Fin.castLE_injective (h i)⟩)⟩

theorem balanced_clique_feasible (q : ℕ) (hbal : Balanced sz)
    (h : ∑ c,sz c ≤ Fintype.card C*q) : ∀ i, sz i ≤ q := by
  intro i
  by_contra! hn
  have hmin (j : C) : q ≤ sz j := by have hh := hbal i j; omega
  have hrest : ((univ : Finset C).erase i).card*q ≤ ∑ j ∈ univ.erase i, sz j := by
    simpa [mul_comm] using
      (sum_le_sum (fun j (_ : j ∈ univ.erase i) => hmin j) :
        (∑ _j ∈ (univ : Finset C).erase i,q) ≤ ∑ j ∈ univ.erase i,sz j)
  rw [card_erase_of_mem (mem_univ i),card_univ] at hrest
  have he := sum_erase_add (univ : Finset C) sz (mem_univ i)
  have hc : 0 < Fintype.card C := Fintype.card_pos_iff.mpr ⟨i⟩
  have h1 : (Fintype.card C-1)+1=Fintype.card C := by omega
  nlinarith

end CliqueColors

omit [DecidableEq X] in
theorem coloring_necessary_capacity (r q : ℕ)
    (hmax : ∀ T : Finset X, Independent a T → T.card ≤ r)
    (f : ProperColoring a q) : Fintype.card X ≤ q*r := by
  have hc (c : Fin q) : Independent a (colorFiber f.1 c) := by
    intro u hu v hv hne ha
    exact f.2 u v hne ha ((mem_filter.mp hu).2.trans (mem_filter.mp hv).2.symm)
  have hsum : ∑ c : Fin q,(colorFiber f.1 c).card = Fintype.card X := by
    simp only [colorFiber,card_filter]
    rw [sum_comm]
    simp
  have hh := sum_le_sum (fun c (_ : c ∈ univ) => hmax (colorFiber f.1 c) (hc c))
  rw [hsum] at hh
  simpa using hh

theorem coloring_under_capacity_zero (r q : ℕ)
    (hmax : ∀ T : Finset X, Independent a T → T.card ≤ r)
    (h : q*r < Fintype.card X) :
    Fintype.card (ProperColoring a q)=0 := by
  by_contra hn
  have hh : 0 < Fintype.card (ProperColoring a q) := by omega
  obtain ⟨f⟩ := Fintype.card_pos_iff.mp hh
  exact (not_le_of_gt h) (coloring_necessary_capacity a r q hmax f)

theorem exact_coloring_maximum (r q : ℕ) (hr : 0 < r) (hsym : Symmetric a)
    (hmax : ∀ T : Finset X, Independent a T → T.card ≤ r)
    (sz : Fin r → ℕ) (hbal : Balanced sz) (hsz : ∑ c,sz c=Fintype.card X) :
    Fintype.card (ProperColoring a q) ≤ ∏ c, fallingCount (sz c) q := by
  rw [← clique_coloring_formula]
  exact all_finite_coloring_inequality a r q hr hsym hmax sz hbal hsz

end IndependentPartitions

#print axioms IndependentPartitions.colorBlocks_card_le
#print axioms IndependentPartitions.colorBlocks_partition
#print axioms IndependentPartitions.colorBlocks_independent
#print axioms IndependentPartitions.labelColor_blocks
#print axioms IndependentPartitions.coloringFromParts_inj
#print axioms IndependentPartitions.coloringFromParts_surj
#print axioms IndependentPartitions.label_injections_card
#print axioms IndependentPartitions.properColoring_count
#print axioms IndependentPartitions.all_finite_coloring_inequality
#print axioms IndependentPartitions.clique_coloring_formula
#print axioms IndependentPartitions.clique_coloring_positive
#print axioms IndependentPartitions.balanced_clique_feasible
#print axioms IndependentPartitions.coloring_necessary_capacity
#print axioms IndependentPartitions.coloring_under_capacity_zero
#print axioms IndependentPartitions.exact_coloring_maximum
