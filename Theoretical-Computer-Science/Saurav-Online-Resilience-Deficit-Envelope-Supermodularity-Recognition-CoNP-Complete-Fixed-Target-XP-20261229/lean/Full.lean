import Mathlib.Tactic
namespace DeficitEnvelopeFormal
open Finset
variable {J R : Type*} [DecidableEq J] [Fintype R] [DecidableEq R]

def neigh (adj : J → R → Prop) [DecidableRel adj] (A : Finset J) : Finset R :=
  Finset.univ.filter (fun r => ∃ j∈A, adj j r)

omit [DecidableEq J] [DecidableEq R] in
theorem neigh_mono (adj : J → R → Prop) [DecidableRel adj] {A B : Finset J}
    (h : A ⊆ B) : neigh adj A ⊆ neigh adj B := by
  intro r hr
  simp only [neigh,mem_filter,mem_univ,true_and] at hr ⊢
  obtain ⟨j,hj,ha⟩ := hr
  exact ⟨j,h hj,ha⟩

theorem neigh_union (adj : J → R → Prop) [DecidableRel adj] (A B : Finset J) :
    neigh adj (A∪B) = neigh adj A ∪ neigh adj B := by
  ext r
  simp only [neigh,mem_filter,mem_univ,true_and,mem_union]
  constructor
  · rintro ⟨j,hj,ha⟩
    rcases hj with h | h
    · exact Or.inl ⟨j,h,ha⟩
    · exact Or.inr ⟨j,h,ha⟩
  · rintro (⟨j,hj,ha⟩|⟨j,hj,ha⟩)
    · exact ⟨j,Or.inl hj,ha⟩
    · exact ⟨j,Or.inr hj,ha⟩

def raw (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) (A : Finset J) : ℤ :=
  k+A.card-(neigh adj A).card

def deficit (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) (A : Finset J) : ℕ :=
  if A=∅ then 0 else (raw adj k A).toNat

def envelope (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) (A : Finset J) : ℕ :=
  A.powerset.sup (deficit adj k)

omit [DecidableEq R] in
theorem envelope_mono (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) {A B : Finset J} (h : A⊆B) :
    envelope adj k A ≤ envelope adj k B := by
  unfold envelope
  apply Finset.sup_mono
  intro s hs
  exact mem_powerset.mpr ((mem_powerset.mp hs).trans h)

omit [DecidableEq R] in
theorem deficit_le (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) {A B : Finset J} (h : A⊆B) :
    deficit adj k A ≤ envelope adj k B := by
  exact Finset.le_sup (f := deficit adj k) (mem_powerset.mpr h)

omit [DecidableEq R] in
theorem envelope_empty (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) :
    envelope adj k ∅=0 := by simp [envelope,deficit]

omit [DecidableEq R] in
theorem envelope_attained (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) (A : Finset J) :
    ∃ B⊆A, envelope adj k A=deficit adj k B := by
  have hn : A.powerset.Nonempty := ⟨∅,mem_powerset.mpr (empty_subset _)⟩
  obtain ⟨B,hB,hmax⟩ := Finset.exists_max_image A.powerset (deficit adj k) hn
  refine ⟨B,mem_powerset.mp hB,le_antisymm ?_ (deficit_le adj k (mem_powerset.mp hB))⟩
  exact Finset.sup_le hmax

omit [DecidableEq R] in
theorem raw_le (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) {A B : Finset J}
    (h : A⊆B) (hn : A≠∅) : raw adj k A ≤ envelope adj k B := by
  have hd := deficit_le adj k h
  simp only [deficit,if_neg hn] at hd
  omega

omit [DecidableEq R] in
theorem attained_positive (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) (A : Finset J)
    (hp : 0<envelope adj k A) :
    ∃ P⊆A, P≠∅ ∧ raw adj k P=(envelope adj k A : ℤ) := by
  obtain ⟨P,hP,he⟩ := envelope_attained adj k A
  have hn : P≠∅ := by intro h; subst P; simp [deficit] at he; omega
  simp only [deficit,if_neg hn] at he
  exact ⟨P,hP,hn,by omega⟩

theorem raw_disjoint (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) (A B : Finset J)
    (hd : Disjoint A B) :
    raw adj k (A∪B) = raw adj k A+raw adj k B-k+(neigh adj A∩neigh adj B).card := by
  have h1 := Finset.card_union_of_disjoint hd
  have h2 := Finset.card_union_add_card_inter (neigh adj A) (neigh adj B)
  unfold raw
  rw [neigh_union,h1]
  omega

theorem raw_supermodular (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) (A B : Finset J) :
    raw adj k A+raw adj k B ≤ raw adj k (A∪B)+raw adj k (A∩B) := by
  have h1 := Finset.card_union_add_card_inter A B
  have h2 := Finset.card_union_add_card_inter (neigh adj A) (neigh adj B)
  have hi : neigh adj (A∩B) ⊆ neigh adj A ∩ neigh adj B := by
    intro r hr
    exact mem_inter.mpr ⟨neigh_mono adj inter_subset_left hr,neigh_mono adj inter_subset_right hr⟩
  have hh := card_le_card hi
  unfold raw
  rw [neigh_union]
  omega

def supermodular (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) : Prop :=
  ∀ A B : Finset J, envelope adj k A+envelope adj k B ≤
    envelope adj k (A∪B)+envelope adj k (A∩B)

theorem small_overlap_violation (adj : J → R → Prop) [DecidableRel adj] (k : ℤ)
    (P Q : Finset J) (hd : Disjoint P Q) (hp : P≠∅) (hq : Q≠∅)
    (hrp : 0<raw adj k P) (hrq : 0<raw adj k Q)
    (ho : ((neigh adj P∩neigh adj Q).card:ℤ)<k) :
    envelope adj k (P∪Q) < envelope adj k P+envelope adj k Q := by
  have hP := raw_le adj k (Subset.refl P) hp
  have hQ := raw_le adj k (Subset.refl Q) hq
  have hposP : 0<envelope adj k P := by omega
  have hposQ : 0<envelope adj k Q := by omega
  obtain ⟨S,hs,he⟩ := envelope_attained adj k (P∪Q)
  rw [he]
  by_cases hSP : S⊆P
  · exact (deficit_le adj k hSP).trans_lt (by omega)
  by_cases hSQ : S⊆Q
  · exact (deficit_le adj k hSQ).trans_lt (by omega)
  have h1 : S∩P≠∅ := by
    intro h
    apply hSQ
    intro a ha
    rcases mem_union.mp (hs ha) with hp'|hq'
    · have hm : a ∈ S∩P := mem_inter.mpr ⟨ha,hp'⟩
      rw [h] at hm
      exact (Finset.notMem_empty _ hm).elim
    · exact hq'
  have h2 : S∩Q≠∅ := by
    intro h
    apply hSP
    intro a ha
    rcases mem_union.mp (hs ha) with hp'|hq'
    · exact hp'
    · have hm : a ∈ S∩Q := mem_inter.mpr ⟨ha,hq'⟩
      rw [h] at hm
      exact (Finset.notMem_empty _ hm).elim
  have hSN : S≠∅ := fun h => h1 (by simp [h])
  have hd' : Disjoint (S∩P) (S∩Q) := hd.mono inter_subset_right inter_subset_right
  have hsplit : S∩P ∪ S∩Q = S := by
    ext a
    simp only [mem_union,mem_inter]
    exact ⟨fun h => h.elim And.left And.left,fun h => (mem_union.mp (hs h)).elim (fun hp => Or.inl ⟨h,hp⟩) (fun hq => Or.inr ⟨h,hq⟩)⟩
  have hraw := raw_disjoint adj k (S∩P) (S∩Q) hd'
  rw [hsplit] at hraw
  have hleft := raw_le adj k (show S∩P⊆P from inter_subset_right) h1
  have hright := raw_le adj k (show S∩Q⊆Q from inter_subset_right) h2
  have hov : neigh adj (S∩P)∩neigh adj (S∩Q)⊆neigh adj P∩neigh adj Q := by
    intro a ha
    exact mem_inter.mpr ⟨neigh_mono adj inter_subset_right (mem_inter.mp ha).1,
      neigh_mono adj inter_subset_right (mem_inter.mp ha).2⟩
  have hcard := card_le_card hov
  simp only [deficit,if_neg hSN]
  omega

theorem violation_has_small_overlap (adj : J → R → Prop) [DecidableRel adj] (k : ℤ)
    (A B : Finset J) (hv : envelope adj k (A∪B)+envelope adj k (A∩B) <
      envelope adj k A+envelope adj k B) :
    ∃ P Q : Finset J, Disjoint P Q ∧ P≠∅ ∧ Q≠∅ ∧
      0<raw adj k P ∧ 0<raw adj k Q ∧ ((neigh adj P∩neigh adj Q).card:ℤ)<k := by
  have hAu := envelope_mono adj k (show A⊆A∪B from subset_union_left)
  have hBu := envelope_mono adj k (show B⊆A∪B from subset_union_right)
  have hp : 0<envelope adj k A := by omega
  have hq : 0<envelope adj k B := by omega
  obtain ⟨P,hPA,hP,heP⟩ := attained_positive adj k A hp
  obtain ⟨Q,hQB,hQ,heQ⟩ := attained_positive adj k B hq
  have hu : P∪Q⊆A∪B := Finset.union_subset_union hPA hQB
  have hi : P∩Q⊆A∩B := by
    intro x hx
    exact mem_inter.mpr ⟨hPA (mem_inter.mp hx).1,hQB (mem_inter.mp hx).2⟩
  have hnu : P∪Q≠∅ := by
    intro h
    apply hP
    exact Finset.eq_empty_iff_forall_notMem.mpr (fun x hx => by
      have hm : x∈P∪Q := mem_union_left _ hx
      rw [h] at hm
      exact Finset.notMem_empty _ hm)
  have hrawU := raw_le adj k hu hnu
  have hd : Disjoint P Q := by
    by_contra hn
    have hne : P∩Q≠∅ := fun h => hn (Finset.disjoint_iff_inter_eq_empty.mpr h)
    have hrawI := raw_le adj k hi hne
    have hs := raw_supermodular adj k P Q
    omega
  have hr := raw_disjoint adj k P Q hd
  refine ⟨P,Q,hd,hP,hQ,by omega,by omega,?_⟩
  omega

theorem exact_small_overlap (adj : J → R → Prop) [DecidableRel adj] (k : ℤ) :
    ¬supermodular adj k ↔ ∃ P Q : Finset J, Disjoint P Q ∧ P≠∅ ∧ Q≠∅ ∧
      0<raw adj k P ∧ 0<raw adj k Q ∧ ((neigh adj P∩neigh adj Q).card:ℤ)<k := by
  constructor
  · intro h
    unfold supermodular at h
    push Not at h
    obtain ⟨A,B,hv⟩ := h
    exact violation_has_small_overlap adj k A B hv
  · rintro ⟨P,Q,hd,hp,hq,hrp,hrq,ho⟩ hs
    have hv := small_overlap_violation adj k P Q hd hp hq hrp hrq ho
    have hh := hs P Q
    rw [Finset.disjoint_iff_inter_eq_empty.mp hd,envelope_empty,add_zero] at hh
    omega

end DeficitEnvelopeFormal
#print axioms DeficitEnvelopeFormal.neigh_mono
#print axioms DeficitEnvelopeFormal.neigh_union
#print axioms DeficitEnvelopeFormal.envelope_mono
#print axioms DeficitEnvelopeFormal.deficit_le
#print axioms DeficitEnvelopeFormal.envelope_empty
#print axioms DeficitEnvelopeFormal.envelope_attained
#print axioms DeficitEnvelopeFormal.raw_le
#print axioms DeficitEnvelopeFormal.attained_positive
#print axioms DeficitEnvelopeFormal.raw_disjoint
#print axioms DeficitEnvelopeFormal.raw_supermodular
#print axioms DeficitEnvelopeFormal.small_overlap_violation
#print axioms DeficitEnvelopeFormal.violation_has_small_overlap
#print axioms DeficitEnvelopeFormal.exact_small_overlap
