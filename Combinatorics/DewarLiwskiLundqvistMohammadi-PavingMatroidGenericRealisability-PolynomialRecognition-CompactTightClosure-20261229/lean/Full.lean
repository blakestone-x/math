import Mathlib.Tactic

namespace TightClosureFormal
open Finset
variable {E V : Type*} [DecidableEq E] [DecidableEq V]

def cover (edges : E→Finset V) (S : Finset E) : Finset V := S.biUnion edges
def slack (edges : E→Finset V) (S : Finset E) : ℤ :=
  (cover edges S).card-(S.card:ℤ)

omit [DecidableEq E] in
theorem cover_mono (edges : E→Finset V) {S T : Finset E} (h : S⊆T) :
    cover edges S⊆cover edges T := by
  intro v hv
  obtain ⟨e,he,hv⟩ := mem_biUnion.mp hv
  exact mem_biUnion.mpr ⟨e,h he,hv⟩

theorem cover_union (edges : E→Finset V) (S T : Finset E) :
    cover edges (S∪T)=cover edges S∪cover edges T := by
  ext v
  simp only [cover,mem_biUnion,mem_union]
  aesop

theorem cover_inter_subset (edges : E→Finset V) (S T : Finset E) :
    cover edges (S∩T)⊆cover edges S∩cover edges T := by
  exact subset_inter (cover_mono edges inter_subset_left) (cover_mono edges inter_subset_right)

theorem slack_submodular (edges : E→Finset V) (S T : Finset E) :
    slack edges (S∪T)+slack edges (S∩T)≤slack edges S+slack edges T := by
  have H := card_union_add_card_inter S T
  have H' := card_union_add_card_inter (cover edges S) (cover edges T)
  have hh := card_le_card (cover_inter_subset edges S T)
  unfold slack
  rw [cover_union]
  omega

def Independent (edges : E→Finset V) (d : ℕ) (B : Finset E) : Prop :=
  ∀ S⊆B,S.Nonempty→(d:ℤ)-1≤slack edges S

def Tight (edges : E→Finset V) (d : ℕ) (B S : Finset E) : Prop :=
  S⊆B ∧ S.Nonempty ∧ slack edges S=(d:ℤ)-1

theorem tight_union_inter (edges : E→Finset V) (d : ℕ) (B S T : Finset E)
    (hi : Independent edges d B) (hs : Tight edges d B S) (ht : Tight edges d B T)
    (hx : (S∩T).Nonempty) :
    Tight edges d B (S∪T) ∧ Tight edges d B (S∩T) := by
  have hu : S∪T⊆B := union_subset hs.1 ht.1
  have hir : S∩T⊆B := inter_subset_left.trans hs.1
  have hun : (S∪T).Nonempty := hs.2.1.mono subset_union_left
  have h1 := hi _ hu hun
  have h2 := hi _ hir hx
  have H := slack_submodular edges S T
  rw [hs.2.2,ht.2.2] at H
  exact ⟨⟨hu,hun,by linarith⟩,⟨hir,hx,by linarith⟩⟩

omit [DecidableEq E] in
theorem singleton_tight (edges : E→Finset V) (d : ℕ) (B : Finset E)
    (hd : ∀ e,(edges e).card=d) (e : E) (he : e∈B) :
    Tight edges d B {e} := by
  refine ⟨singleton_subset_iff.mpr he,singleton_nonempty _,?_⟩
  simp [slack,cover,hd]

def MaxTight (edges : E→Finset V) (d : ℕ) (B S : Finset E) : Prop :=
  Tight edges d B S ∧ ∀ T,Tight edges d B T→S⊆T→T=S

theorem maximal_exists (edges : E→Finset V) (d : ℕ) (B S : Finset E)
    (hs : Tight edges d B S) :
    ∃ T,MaxTight edges d B T ∧ S⊆T := by
  classical
  let fam := B.powerset.filter (fun T=>Tight edges d B T ∧ S⊆T)
  have hS : S∈fam := by simp [fam,hs,hs.1]
  obtain ⟨T,hT,hm⟩ := Finset.exists_max_image fam Finset.card ⟨S,hS⟩
  have hTa := (mem_filter.mp hT).2
  refine ⟨T,⟨hTa.1,?_⟩,hTa.2⟩
  intro U hU hTU
  have hu : U∈fam := by simp [fam,hU,hU.1,hTa.2.trans hTU]
  exact (eq_of_subset_of_card_le hTU (hm U hu)).symm

theorem maximal_inter_eq (edges : E→Finset V) (d : ℕ) (B S T : Finset E)
    (hi : Independent edges d B) (hs : MaxTight edges d B S) (ht : MaxTight edges d B T)
    (hx : (S∩T).Nonempty) : S=T := by
  have H := (tight_union_inter edges d B S T hi hs.1 ht.1 hx).1
  exact (hs.2 _ H subset_union_left).symm.trans (ht.2 _ H subset_union_right)

theorem maximal_cover_overlap (edges : E→Finset V) (d : ℕ) (B S T : Finset E)
    (hi : Independent edges d B) (hs : MaxTight edges d B S) (ht : MaxTight edges d B T)
    (hne : S≠T) : ((cover edges S)∩(cover edges T)).card+2≤d := by
  have hdj : S∩T=∅ := by
    by_contra h
    exact hne (maximal_inter_eq edges d B S T hi hs ht (nonempty_iff_ne_empty.mpr h))
  have he : slack edges (S∪T)=2*((d:ℤ)-1)-(((cover edges S)∩(cover edges T)).card:ℤ) := by
    have h1 := card_union_add_card_inter S T
    have h2 := card_union_add_card_inter (cover edges S) (cover edges T)
    rw [hdj,card_empty,add_zero] at h1
    have hS := hs.1.2.2
    have hT := ht.1.2.2
    unfold slack at *
    rw [cover_union]
    omega
  have hlow := hi _ (union_subset hs.1.1 ht.1.1) (hs.1.2.1.mono subset_union_left)
  rw [he] at hlow
  by_contra hh
  have htight : Tight edges d B (S∪T) :=
    ⟨union_subset hs.1.1 ht.1.1,hs.1.2.1.mono subset_union_left,by omega⟩
  exact hne ((hs.2 _ htight subset_union_left).symm.trans (ht.2 _ htight subset_union_right))

theorem slack_insert (edges : E→Finset V) (T : Finset E) (e : E) (he : e∉T) :
    slack edges (insert e T)=slack edges T+((edges e\cover edges T).card:ℤ)-1 := by
  have H : cover edges (insert e T)=edges e∪cover edges T := by
    ext v
    simp only [cover,mem_biUnion,mem_insert,mem_union]
    aesop
  have hh := card_union_add_card_inter (edges e) (cover edges T)
  have hc := card_sdiff_add_card_inter (s:=edges e) (t:=cover edges T)
  unfold slack
  rw [H,card_insert_of_notMem he]
  omega

theorem closure_witness (edges : E→Finset V) (d : ℕ) (B : Finset E)
    (hd : ∀ e,(edges e).card=d) (hi : Independent edges d B)
    (e : E) (he : e∉B) :
    ¬Independent edges d (insert e B) ↔
      ∃ T,Tight edges d B T ∧ edges e⊆cover edges T := by
  classical
  constructor
  · intro h
    unfold Independent at h
    push Not at h
    obtain ⟨S,hS,hn,hl⟩:=h
    have heS : e∈S := by
      by_contra h'
      have H : S⊆B := by
        intro i hi
        rcases mem_insert.mp (hS hi) with rfl|hh
        · exact False.elim (h' hi)
        · exact hh
      exact (not_lt_of_ge (hi S H hn)) hl
    let T := S.erase e
    have hTB : T⊆B := by
      intro i hi
      have H := mem_erase.mp hi
      rcases mem_insert.mp (hS H.2) with heq|hh
      · exact False.elim (H.1 heq)
      · exact hh
    have hTe : e∉T := notMem_erase _ _
    have hST : insert e T=S := insert_erase heS
    have hTn : T.Nonempty := by
      by_contra H
      have hzero := not_nonempty_iff_eq_empty.mp H
      rw [hzero,insert_empty] at hST
      rw [←hST] at hl
      simp [slack,cover,hd] at hl
    have hTl := hi T hTB hTn
    rw [←hST,slack_insert edges T e hTe] at hl
    have hz : ((edges e\cover edges T).card:ℤ)=0 := by omega
    have hecover : edges e⊆cover edges T := by
      have h0 : (edges e\cover edges T).card=0 := by exact_mod_cast hz
      exact sdiff_eq_empty_iff_subset.mp (card_eq_zero.mp h0)
    exact ⟨T,⟨hTB,hTn,by omega⟩,hecover⟩
  · rintro ⟨T,hT,hcover⟩ h
    have heT : e∉T := fun hh=>he (hT.1 hh)
    have H := h (insert e T) (insert_subset_insert _ hT.1) (by simp)
    rw [slack_insert edges T e heT,hT.2.2,sdiff_eq_empty_iff_subset.mpr hcover,card_empty] at H
    omega

theorem closure_maximal (edges : E→Finset V) (d : ℕ) (B : Finset E)
    (hd : ∀ e,(edges e).card=d) (hi : Independent edges d B)
    (e : E) (he : e∉B) :
    ¬Independent edges d (insert e B) ↔
      ∃ T,MaxTight edges d B T ∧ edges e⊆cover edges T := by
  rw [closure_witness edges d B hd hi e he]
  constructor
  · rintro ⟨T,hT,hc⟩
    obtain ⟨U,hU,hTU⟩ := maximal_exists edges d B T hT
    exact ⟨U,hU,hc.trans (cover_mono edges hTU)⟩
  · rintro ⟨T,hT,hc⟩
    exact ⟨T,hT.1,hc⟩

theorem closure_unique_block (edges : E→Finset V) (d : ℕ) (B : Finset E)
    (hd : ∀ e,(edges e).card=d) (hi : Independent edges d B)
    (e : E) :
    (e∈B ∨ ¬Independent edges d (insert e B)) ↔
      ∃! T,MaxTight edges d B T ∧ edges e⊆cover edges T := by
  constructor
  · intro h
    have H : ∃ T,MaxTight edges d B T ∧ edges e⊆cover edges T := by
      rcases h with he|hn
      · obtain ⟨T,hT,hs⟩ := maximal_exists edges d B {e} (singleton_tight edges d B hd e he)
        have H := cover_mono edges hs
        simp [cover] at H
        exact ⟨T,hT,H⟩
      · by_cases he : e∈B
        · have heq : insert e B=B := insert_eq_of_mem he
          rw [heq] at hn
          exact False.elim (hn hi)
        · exact (closure_maximal edges d B hd hi e he).mp hn
    obtain ⟨T,hT⟩ := H
    refine ⟨T,hT,?_⟩
    intro U hU
    by_contra hh
    have H := maximal_cover_overlap edges d B U T hi hU.1 hT.1 hh
    have H' := card_le_card (subset_inter hU.2 hT.2)
    rw [hd] at H'
    omega
  · rintro ⟨T,hT,_⟩
    by_cases he : e∈B
    · exact Or.inl he
    · exact Or.inr ((closure_maximal edges d B hd hi e he).2 ⟨T,hT⟩)

noncomputable def maxFamily (edges : E→Finset V) (d : ℕ) (B : Finset E) : Finset (Finset E) := by
  classical
  exact B.powerset.filter (MaxTight edges d B)

noncomputable def compactClosure (edges : E→Finset V) (d : ℕ) (B : Finset E) : Finset (Finset V) :=
  (maxFamily edges d B).biUnion fun T=>(cover edges T).powersetCard d

omit [DecidableEq E] in
theorem maxFamily_mem (edges : E→Finset V) (d : ℕ) (B T : Finset E) :
    T∈maxFamily edges d B ↔ MaxTight edges d B T := by
  classical
  unfold maxFamily
  simp only [mem_filter,mem_powerset]
  exact ⟨And.right,fun h=>⟨h.1.1,h⟩⟩

theorem compactClosure_mem (edges : E→Finset V) (d : ℕ) (B : Finset E)
    (hd : ∀ e,(edges e).card=d) (hi : Independent edges d B) (e : E) :
    edges e∈compactClosure edges d B ↔ (e∈B ∨ ¬Independent edges d (insert e B)) := by
  unfold compactClosure
  simp only [mem_biUnion,mem_powersetCard,maxFamily_mem,hd,and_true]
  rw [closure_unique_block edges d B hd hi e]
  exact ⟨fun ⟨T,hT,hc⟩=>by
      have H : e∈B ∨ ¬Independent edges d (insert e B) := by
        by_cases he : e∈B
        · exact Or.inl he
        · exact Or.inr ((closure_maximal edges d B hd hi e he).2 ⟨T,hT,hc⟩)
      exact (closure_unique_block edges d B hd hi e).mp H,
    fun ⟨T,hT,_⟩=>⟨T,hT⟩⟩

theorem compactClosure_card (edges : E→Finset V) (d : ℕ) (B : Finset E)
    (hi : Independent edges d B) :
    (compactClosure edges d B).card=
      ∑ T∈maxFamily edges d B,Nat.choose (cover edges T).card d := by
  unfold compactClosure
  rw [card_biUnion]
  · exact sum_congr rfl fun T _=>card_powersetCard d _
  · intro S hS T hT hne
    apply disjoint_left.mpr
    intro U hU hU'
    have HS := mem_powersetCard.mp hU
    have HT := mem_powersetCard.mp hU'
    have H := maximal_cover_overlap edges d B S T hi ((maxFamily_mem edges d B S).mp hS)
      ((maxFamily_mem edges d B T).mp hT) hne
    have hh := card_le_card (subset_inter HS.1 HT.1)
    omega

end TightClosureFormal
#print axioms TightClosureFormal.cover_mono
#print axioms TightClosureFormal.cover_union
#print axioms TightClosureFormal.cover_inter_subset
#print axioms TightClosureFormal.slack_submodular
#print axioms TightClosureFormal.tight_union_inter
#print axioms TightClosureFormal.singleton_tight
#print axioms TightClosureFormal.maximal_exists
#print axioms TightClosureFormal.maximal_inter_eq
#print axioms TightClosureFormal.maximal_cover_overlap
#print axioms TightClosureFormal.slack_insert
#print axioms TightClosureFormal.closure_witness
#print axioms TightClosureFormal.closure_maximal
#print axioms TightClosureFormal.closure_unique_block
#print axioms TightClosureFormal.maxFamily_mem
#print axioms TightClosureFormal.compactClosure_mem
#print axioms TightClosureFormal.compactClosure_card
