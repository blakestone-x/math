import Saturation
namespace Roommates
open Finset
variable {V : Type*} {c s : ℕ} [Fintype V] {G : Instance V c}

def SelectedPair (G : Instance V c) (m : Fin 2→V→Option (Fin c)) : Prop :=
  (∀ h,Stable G (m h)) ∧ ∀ v r,m 0 v=some r→m 1 v=some r→False

def RankPair (G : Instance V c) (p : Fin 2→V→Fin c) : Prop :=
  (∀ h,Perfect G (p h)) ∧
  (∀ h v r,¬(r<p h v ∧ r.rev<p h (G.nbr v r))) ∧
  ∀ v,p 0 v≠p 1 v

omit [Fintype V] in
theorem selected_ranks (m : Fin 2→V→Option (Fin c)) (hm : SelectedPair G m) :
    ∃ p : Fin 2→V→Fin c, RankPair G p := by
  classical
  choose p hp hms hstab using fun h=>stable_rank (m h) (hm.1 h)
  refine ⟨p,⟨hp,hstab,?_⟩⟩
  intro v he
  exact hm.2 v (p 0 v) (hms 0 v) (he ▸ hms 1 v)

def labelTop (p : Fin 2→V→Fin c) (s : ℕ) (v : V) : Finset (Fin 2) :=
  univ.filter (fun h=>(p h v).val<s)

def labelBottom (p : Fin 2→V→Fin c) (s : ℕ) (v : V) : Finset (Fin 2) :=
  univ.filter (fun h=>c-s≤(p h v).val)

omit [Fintype V] in theorem label_disjoint (p : Fin 2→V→Fin c) (hcs : 2*s≤c) (v : V) :
    Disjoint (labelTop p s v) (labelBottom p s v) := by
  apply Finset.disjoint_left.2
  intro h ht hb
  simp [labelTop,labelBottom] at ht hb
  omega

omit [Fintype V] in theorem reciprocal_rank (p : V→Fin c) (hp : Perfect G p) (v : V) (r : Fin c) :
    r=p v ↔ r.rev=p (G.nbr v r) := by
  constructor
  · rintro rfl
    exact (hp v).symm
  · intro he
    have hh:=hp (G.nbr v r)
    rw [←he,Fin.rev_rev,G.back] at hh
    exact hh.symm

theorem rank_transfer_inclusive (p : V→Fin c) (hp : Perfect G p)
    (hs : ∀ v r,¬(r<p v ∧ r.rev<p (G.nbr v r))) (v : V) (r : Fin c) :
    (p v≤r) ↔ r.rev≤p (G.nbr v r) := by
  have hsat:=pointwise_saturation p hp hs v r
  have hmatch:=reciprocal_rank p hp v r
  split_ifs at hsat <;> omega

theorem rank_transfer_strict (p : V→Fin c) (hp : Perfect G p)
    (hs : ∀ v r,¬(r<p v ∧ r.rev<p (G.nbr v r))) (v : V) (r : Fin c) :
    (p v<r) ↔ r.rev<p (G.nbr v r) := by
  have hsat:=pointwise_saturation p hp hs v r
  have hmatch:=reciprocal_rank p hp v r
  split_ifs at hsat <;> omega

theorem selected_outer_transfer (p : Fin 2→V→Fin c) (H : RankPair G p) (v : V) (r : Fin c) :
    labelTop p (r.val+1) v=labelBottom p (r.val+1) (G.nbr v r) := by
  ext h
  simp only [labelTop,labelBottom,mem_filter,mem_univ,true_and]
  have hh:=rank_transfer_inclusive (p h) (H.1 h) (H.2.1 h) v r
  rw [Fin.le_def,Fin.le_def,Fin.val_rev] at hh
  omega

theorem selected_middle_transfer (p : Fin 2→V→Fin c) (H : RankPair G p) (v : V) (r : Fin c) :
    labelTop p r.val v=labelBottom p r.val (G.nbr v r) := by
  ext h
  simp only [labelTop,labelBottom,mem_filter,mem_univ,true_and]
  have hh:=rank_transfer_strict (p h) (H.1 h) (H.2.1 h) v r
  rw [Fin.lt_def,Fin.lt_def,Fin.val_rev] at hh
  have hr:=r.isLt
  omega

omit [Fintype V] in theorem label_nonempty (p : Fin 2→V→Fin c) (H : RankPair G p) (hcs : c=2*s+1) (v : V) :
    ¬(labelTop p s v=∅ ∧ labelBottom p s v=∅) := by
  rintro ⟨ht,hb⟩
  have htop (h : Fin 2) : ¬(p h v).val<s := by
    intro hh
    have hm : h∈labelTop p s v := by simp [labelTop,hh]
    rw [ht] at hm
    contradiction
  have hbottom (h : Fin 2) : ¬c-s≤(p h v).val := by
    intro hh
    have hm : h∈labelBottom p s v := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hh⟩
    rw [hb] at hm
    contradiction
  apply H.2.2 v
  apply Fin.ext
  have h0:=htop 0; have h1:=htop 1; have h2:=hbottom 0; have h3:=hbottom 1
  omega

end Roommates
#print axioms Roommates.SelectedPair
#print axioms Roommates.RankPair
#print axioms Roommates.selected_ranks
#print axioms Roommates.labelTop
#print axioms Roommates.labelBottom
#print axioms Roommates.label_disjoint
#print axioms Roommates.reciprocal_rank
#print axioms Roommates.rank_transfer_inclusive
#print axioms Roommates.rank_transfer_strict
#print axioms Roommates.selected_outer_transfer
#print axioms Roommates.selected_middle_transfer
#print axioms Roommates.label_nonempty
