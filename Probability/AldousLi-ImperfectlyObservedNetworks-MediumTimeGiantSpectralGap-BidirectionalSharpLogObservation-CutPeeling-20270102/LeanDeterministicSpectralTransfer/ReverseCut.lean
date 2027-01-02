import CenteredCut

noncomputable section

namespace AldousLi
open Finset
variable {V : Type*} [DecidableEq V] [Fintype V]

theorem intersection_lower (A U : Finset V) (s : ℕ)
    (hu : Fintype.card V≤U.card+s) :
    A.card≤(A∩U).card+s := by
  have hs : (A\U).card≤(complement U).card := Finset.card_le_card (by
    intro x hx
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,(Finset.mem_sdiff.mp hx).2⟩)
  have h1 := card_complement U
  have h2 := Finset.card_sdiff_add_card_inter A U
  omega

theorem reverse_intersections (A U : Finset V) (s R : ℕ)
    (hs : 2*s≤R) (hR : 3*R≤Fintype.card V)
    (ha : R≤A.card) (ha' : 2*A.card≤Fintype.card V+R)
    (hu : Fintype.card V≤U.card+s) :
    2*A.card≤4*(A∩U).card ∧ A.card≤4*(complement A∩U).card := by
  have h1 := intersection_lower A U s hu
  have h2 := intersection_lower (complement A) U s hu
  have h3 := card_complement A
  omega

theorem cut_partition (A U : Finset V) :
    U\(A∩U)=complement A∩U := by
  ext x
  simp [complement]
  tauto

theorem cut_partition_rev (A U : Finset V) :
    U\(complement A∩U)=A∩U := by
  ext x
  simp [complement]
  tauto

theorem intersection_card_sum (A U : Finset V) :
    (A∩U).card+(complement A∩U).card=U.card := by
  have hd : Disjoint (A∩U) (complement A∩U) := by
    rw [Finset.disjoint_left]
    intro x hx hy
    have ha := (Finset.mem_inter.mp hx).1
    exact (Finset.mem_sdiff.mp (Finset.mem_inter.mp hy).1).2 ha
  have he : (A∩U)∪(complement A∩U)=U := by
    ext x
    simp [complement]
    tauto
  calc
    _ = ((A∩U)∪(complement A∩U)).card := (Finset.card_union_of_disjoint hd).symm
    _ = U.card := congrArg Finset.card he

theorem observed_cut_large (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (hsym : ∀ a b,w a b=w b a)
    (A U : Finset V) (s R : ℕ) (g : ℝ)
    (hg : 0≤g) (hRpos : 0<R)
    (hs : 2*s≤R) (hR : 3*R≤Fintype.card V)
    (ha : R≤A.card) (ha' : 2*A.card≤Fintype.card V+R)
    (hu : Fintype.card V≤U.card+s)
    (hex : Expands w U (g/2)) :
    g*(A.card:ℝ)/8≤cut w A (complement A) := by
  obtain ⟨h1,h2⟩ := reverse_intersections A U s R hs hR ha ha' hu
  have hcard := intersection_card_sum A U
  have hpos1 : 0<(A∩U).card := by omega
  have hpos2 : 0<(complement A∩U).card := by omega
  have hmono := cut_mono w hw (Finset.inter_subset_left : A∩U⊆A)
    (Finset.inter_subset_left : complement A∩U⊆complement A)
  by_cases hh : (A∩U).card≤(complement A∩U).card
  · have hhalf : 2*(A∩U).card≤U.card := by omega
    have hc := hex (A∩U) Finset.inter_subset_right hpos1 hhalf
    rw [cut_partition] at hc
    have hl : (A.card:ℝ)≤4*((A∩U).card:ℝ) := by exact_mod_cast (show A.card≤4*(A∩U).card by omega)
    nlinarith [mul_le_mul_of_nonneg_left hl hg]
  · have hhalf : 2*(complement A∩U).card≤U.card := by omega
    have hc := hex (complement A∩U) Finset.inter_subset_right hpos2 hhalf
    rw [cut_partition_rev,cut_swap w hsym] at hc
    have hl : (A.card:ℝ)≤4*((complement A∩U).card:ℝ) := by exact_mod_cast h2
    nlinarith [mul_le_mul_of_nonneg_left hl hg]

theorem reverse_deterministic_certificate (w : V→V→ℝ) (hw : ∀ a b,0≤w a b)
    (s R : ℕ) (g : ℝ) (hg : 0≤g) (hRpos : 0<R)
    (hs : 2*s≤R) (hR : 3*R≤Fintype.card V)
    (hn : ¬∃ W : Finset V, Fintype.card V-R+1≤W.card ∧ Expands w W (g/32)) :
    ∃ A : Finset V, R≤A.card ∧ cut w A (complement A)≤g*(A.card:ℝ)/32 ∧
      ∀ v : V→V→ℝ, (∀ a b,0≤v a b) → (∀ a b,v a b=v b a) →
      (∃ U : Finset V,Fintype.card V≤U.card+s ∧ GapAtLeast v U g) →
      g*(A.card:ℝ)/8≤cut v A (complement A) := by
  obtain ⟨A,ha,ha',hc⟩ := reverse_fixed_cut w hw (g/32) (by positivity) R hRpos hn (by omega)
  refine ⟨A,ha,by linarith,?_⟩
  rintro v hv hsym ⟨U,hu,hex⟩
  exact observed_cut_large v hv hsym A U s R g hg hRpos hs hR ha ha' hu (gap_expansion v hsym U g hg hex)

end AldousLi

#print axioms AldousLi.intersection_lower
#print axioms AldousLi.reverse_intersections
#print axioms AldousLi.cut_partition
#print axioms AldousLi.cut_partition_rev
#print axioms AldousLi.intersection_card_sum
#print axioms AldousLi.observed_cut_large
#print axioms AldousLi.reverse_deterministic_certificate
