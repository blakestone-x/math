import PalSampleProb
namespace Palindrome
open scoped BigOperators

def mirrorVal (n:ℕ) (i:Fin n):ℕ:=min i.val (n-1-i.val)

def mirrorSet (n:ℕ) (W:Finset (Fin n)):Finset ℕ:=W.image (mirrorVal n)

def MirrorLeft (n:ℕ) (i:Fin n):Prop:=i.val ≤ n-1-i.val

theorem mirror_left_injective (n:ℕ) (W:Finset (Fin n)) (hW:∀i∈W,MirrorLeft n i):
    (mirrorSet n W).card=W.card:=by
  unfold mirrorSet
  apply Finset.card_image_of_injOn
  intro i hi j hj he
  have H1:=hW i hi; have H2:=hW j hj
  unfold MirrorLeft at H1 H2
  dsimp [mirrorVal] at he
  rw [min_eq_left H1,min_eq_left H2] at he
  exact Fin.ext he

theorem mirror_right_injective (n:ℕ) (W:Finset (Fin n)) (hW:∀i∈W,¬MirrorLeft n i):
    (mirrorSet n W).card=W.card:=by
  unfold mirrorSet
  apply Finset.card_image_of_injOn
  intro i hi j hj he
  have H1:=hW i hi; have H2:=hW j hj
  unfold MirrorLeft at H1 H2
  have hi':=i.isLt; have hj':=j.isLt
  dsimp [mirrorVal] at he
  rw [min_eq_right (by omega),min_eq_right (by omega)] at he
  apply Fin.ext
  omega

theorem mirror_card_lower (n:ℕ) (W:Finset (Fin n)):
    W.card ≤ 2*(mirrorSet n W).card:=by
  classical
  let A:=W.filter (MirrorLeft n)
  let B:=W.filter (fun i=>¬MirrorLeft n i)
  have HA:(mirrorSet n A).card=A.card:=mirror_left_injective n A (fun i hi=>(Finset.mem_filter.mp hi).2)
  have HB:(mirrorSet n B).card=B.card:=mirror_right_injective n B (fun i hi=>(Finset.mem_filter.mp hi).2)
  have hA:mirrorSet n A⊆mirrorSet n W:=Finset.image_subset_image (Finset.filter_subset _ _)
  have hB:mirrorSet n B⊆mirrorSet n W:=Finset.image_subset_image (Finset.filter_subset _ _)
  have h1:=Finset.card_le_card hA; have h2:=Finset.card_le_card hB
  rw [HA] at h1; rw [HB] at h2
  have hU:A∪B=W:=by
    ext i
    simp [A,B,←and_or_left,Classical.em]
  have hD:Disjoint A B:=Finset.disjoint_left.mpr (fun i hi hj=>(Finset.mem_filter.mp hj).2 (Finset.mem_filter.mp hi).2)
  have H:=Finset.card_union_of_disjoint hD
  rw [hU] at H
  omega

def fixedIndices (n:ℕ) (W:Finset (Fin n)):Finset (Fin (half n-1)):=
  Finset.univ.filter (fun i=>i.val+1∈mirrorSet n W)

theorem fixedIndices_card (n:ℕ) (W:Finset (Fin n)):
    (mirrorSet n W).card ≤ (fixedIndices n W).card+1:=by
  let S:=fixedIndices n W
  have H:S.image (fun i=>i.val+1)=(mirrorSet n W).erase 0:=by
    ext j
    constructor
    · intro hj
      obtain ⟨i,hi,rfl⟩:=Finset.mem_image.mp hj
      exact Finset.mem_erase.mpr ⟨by omega,(Finset.mem_filter.mp hi).2⟩
    · intro hj
      obtain ⟨hne,hm⟩:=Finset.mem_erase.mp hj
      obtain ⟨i,hi,he⟩:=Finset.mem_image.mp hm
      have H:=mirror_index n i.val i.isLt
      change mirrorVal n i<half n at H
      rw [he] at H
      let k:Fin (half n-1):=⟨j-1,by omega⟩
      have hk:k.val+1=j:=by dsimp [k]; omega
      exact Finset.mem_image.mpr ⟨k,Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [hk]; exact hm⟩,hk⟩
  have HC:((mirrorSet n W).erase 0).card ≤ S.card:=by rw [←H]; exact Finset.card_image_le
  change ((mirrorSet n W).erase 0).card ≤ (fixedIndices n W).card at HC
  by_cases h0:0∈mirrorSet n W
  · rw [Finset.card_erase_of_mem h0] at HC
    omega
  · rw [Finset.erase_eq_of_notMem h0] at HC
    omega

theorem fixedIndices_run_bound (n:ℕ) (W:Finset (Fin n)):
    W.card ≤ 2*((fixedIndices n W).card+1):=by
  have H:=mirror_card_lower n W
  have H':=fixedIndices_card n W
  omega

end Palindrome
#print axioms Palindrome.mirror_left_injective
#print axioms Palindrome.mirror_right_injective
#print axioms Palindrome.mirror_card_lower
#print axioms Palindrome.fixedIndices_card
#print axioms Palindrome.fixedIndices_run_bound
