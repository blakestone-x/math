import QRAC.Cube
namespace QRAC
set_option linter.unusedSectionVars false
open Finset
variable {ι:Type*} [Fintype ι] [DecidableEq ι]

def reps (i:ι):Finset (Word ι) := univ.filter (fun y=>y i=false)

@[simp] theorem mem_reps (i:ι) (y:Word ι) : y∈reps i ↔ y i=false := by simp [reps]

def canon (i:ι) (y:Word ι) : Word ι := Function.update y i false

theorem canon_reps (i:ι) (y:Word ι) : canon i y∈reps i := by simp [canon]
theorem canon_fixed (i:ι) (y:Word ι) (h:y∈reps i) : canon i y=y := by
  funext j; by_cases hj:j=i
  · subst j; simpa [canon] using ((mem_reps i y).mp h).symm
  · simp [canon,Function.update_of_ne hj]

theorem canon_flip (i:ι) (y:Word ι) : canon i (flip i y)=canon i y := by
  funext j
  by_cases hj:j=i
  · subst j; simp [canon]
  · simp [canon,flip,Function.update_of_ne hj]

def edge (i:ι) (y:Word ι) : Finset (Word ι) := {y,flip i y}

theorem edge_card (i:ι) (y:Word ι) : (edge i y).card=2 := by
  apply Finset.card_pair
  intro h
  have h' := congrFun h i
  simp [flip] at h'

theorem canon_of_edge (i:ι) (y z:Word ι) (h:y∈reps i) (hz:z∈edge i y) : canon i z=y := by
  rcases Finset.mem_insert.mp hz with rfl|hz
  · exact canon_fixed _ _ h
  · have he:=Finset.mem_singleton.mp hz
    rw [he,canon_flip,canon_fixed i y h]

theorem same_direction_disjoint (i:ι) (y z:Word ι) (hy:y∈reps i) (hz:z∈reps i) (h:y≠z) :
    Disjoint (edge i y) (edge i z) := by
  apply Finset.disjoint_left.mpr
  intro w hw h'
  exact h ((canon_of_edge i y w hy hw).symm.trans (canon_of_edge i z w hz h'))

theorem reps_card_double (i:ι) : 2*(reps i).card=Fintype.card (Word ι) := by
  let R:Finset (Word ι) := univ.filter (fun y=>¬y i=false)
  have he : (reps i).card=R.card := by
    apply Finset.card_bij (fun y _=>flip i y)
    · intro y hy
      have h: y i=false:=(mem_reps i y).mp hy
      simp [R,flip,h]
    · intro y _ z _ h
      exact (flip_involution i).injective h
    · intro y hy
      have h:y i=true := by simp [R] at hy; exact hy
      exact ⟨flip i y,by simp [flip,h],flip_involution i y⟩
  have hsum := Finset.card_filter_add_card_filter_not (s:=(univ:Finset (Word ι))) (fun y=>y i=false)
  change (reps i).card+R.card=univ.card at hsum
  rw [←he,Finset.card_univ] at hsum
  omega

def good (i:ι) (F:Finset (Word ι)) := reps i \ F.image (canon i)

theorem good_disjoint (i:ι) (F:Finset (Word ι)) (y:Word ι) (hy:y∈good i F) :
    Disjoint (edge i y) F := by
  have hy':=Finset.mem_sdiff.mp hy
  apply Finset.disjoint_left.mpr
  intro z hz hzF
  apply hy'.2
  exact Finset.mem_image.mpr ⟨z,hzF,canon_of_edge i y z hy'.1 hz⟩

theorem good_card (i:ι) (F:Finset (Word ι)) : (reps i).card ≤ (good i F).card+F.card := by
  have h:=Finset.card_sdiff_add_card (reps i) (F.image (canon i))
  have hi:=Finset.card_image_le (s:=F) (f:=canon i)
  have hu:reps i ⊆ reps i ∪ F.image (canon i) := Finset.subset_union_left
  have huc:=Finset.card_le_card hu
  unfold good
  omega

def used (s:Finset ι) (P:ι→Finset (Word ι)) : Finset (Word ι) :=
  s.biUnion (fun i=>(P i).biUnion (edge i))

def Packed (s:Finset ι) (P:ι→Finset (Word ι)) (m:ℕ):Prop :=
  (∀ i∈s,(P i).card=m ∧ P i⊆reps i) ∧
  ∀ i∈s,∀ j∈s,∀ y∈P i,∀ z∈P j,i≠j ∨ y≠z → Disjoint (edge i y) (edge j z)

theorem used_card (s:Finset ι) (P:ι→Finset (Word ι)) (m:ℕ) (h:Packed s P m) :
    (used s P).card≤2*m*s.card := by
  unfold used
  apply le_trans Finset.card_biUnion_le
  calc
    ∑ i∈s,((P i).biUnion (edge i)).card ≤ ∑ i∈s,2*m := by
      apply Finset.sum_le_sum
      intro i hi
      apply le_trans Finset.card_biUnion_le
      simp [edge_card,(h.1 i hi).1,mul_comm]
    _ = 2*m*s.card := by simp [mul_comm]

theorem edge_subset_used (s:Finset ι) (P:ι→Finset (Word ι)) (i:ι) (hi:i∈s)
    (y:Word ι) (hy:y∈P i) : edge i y ⊆ used s P := by
  intro z hz
  exact Finset.mem_biUnion.mpr ⟨i,hi,Finset.mem_biUnion.mpr ⟨y,hy,hz⟩⟩

theorem packed_extend (s:Finset ι) (P:ι→Finset (Word ι)) (m:ℕ) (h:Packed s P m)
    (i:ι) (hi:i∉s) (hsize:2*m*Fintype.card ι≤(reps i).card) :
    ∃ P':ι→Finset (Word ι),Packed (insert i s) P' m := by
  let F:=used s P
  have hF := used_card s P m h
  have hgood:=good_card i F
  have hs:s.card<Fintype.card ι := by
    rw [←Finset.card_univ]
    apply Finset.card_lt_card
    exact Finset.ssubset_iff_subset_ne.mpr ⟨Finset.subset_univ _,fun he=>hi (he ▸ Finset.mem_univ i)⟩
  have hz:2*m*(s.card+1)≤2*m*Fintype.card ι:=Nat.mul_le_mul_left _ (by omega)
  have hcan:m≤(good i F).card := by
    change F.card≤2*m*s.card at hF
    rw [Nat.mul_succ] at hz
    omega
  obtain ⟨T,hT,hTc⟩:=Finset.exists_subset_card_eq hcan
  let P':ι→Finset (Word ι):=Function.update P i T
  refine ⟨P',?_,?_⟩
  · intro j hj
    rcases Finset.mem_insert.mp hj with rfl|hj
    · rw [show P' j=T from Function.update_self _ _ _]
      exact ⟨hTc,fun y hy=>(Finset.mem_sdiff.mp (hT hy)).1⟩
    · have hji:j≠i:=by intro e; subst j; contradiction
      simpa [P',Function.update_of_ne hji] using h.1 j hj
  · intro j hj l hl y hy z hz' hneq
    by_cases hji:j=i <;> by_cases hli:l=i
    · subst j; subst l
      have hyT:y∈T:=by simpa [P'] using hy
      have hzT:z∈T:=by simpa [P'] using hz'
      exact same_direction_disjoint i y z (Finset.mem_sdiff.mp (hT hyT)).1
        (Finset.mem_sdiff.mp (hT hzT)).1 (by tauto)
    · subst j
      have hyT:y∈T:=by simpa [P'] using hy
      have hl':l∈s:=(Finset.mem_insert.mp hl).resolve_left hli
      have hzP:z∈P l:=by simpa [P',Function.update_of_ne hli] using hz'
      exact (good_disjoint i F y (hT hyT)).mono_right (edge_subset_used s P l hl' z hzP)
    · subst l
      have hzT:z∈T:=by simpa [P'] using hz'
      have hj':j∈s:=(Finset.mem_insert.mp hj).resolve_left hji
      have hyP:y∈P j:=by simpa [P',Function.update_of_ne hji] using hy
      exact ((good_disjoint i F z (hT hzT)).mono_right (edge_subset_used s P j hj' y hyP)).symm
    · have hj':j∈s:=(Finset.mem_insert.mp hj).resolve_left hji
      have hl':l∈s:=(Finset.mem_insert.mp hl).resolve_left hli
      have hyP:y∈P j:=by simpa [P',Function.update_of_ne hji] using hy
      have hzP:z∈P l:=by simpa [P',Function.update_of_ne hli] using hz'
      exact h.2 j hj' l hl' y hyP z hzP hneq

theorem source_packed_edges (m:ℕ)
    (hsize:4*m*Fintype.card ι≤2^Fintype.card ι) :
    ∃ P:ι→Finset (Word ι),Packed (univ:Finset ι) P m := by
  have hb:∀ i:ι,2*m*Fintype.card ι≤(reps i).card := by
    intro i
    have h:=reps_card_double i
    rw [card_words] at h
    nlinarith
  suffices h:∀ s:Finset ι,∃ P, Packed s P m from h univ
  intro s
  induction s using Finset.induction_on with
  | empty => exact ⟨fun _=>∅,by simp [Packed]⟩
  | @insert i s hi ih =>
    obtain ⟨P,hP⟩:=ih
    exact packed_extend s P m hP i hi (hb i)

theorem packed_size_eventual (k:ℕ) (hk:7≤k) :
    4*2^(k/2-1)*k≤2^k := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    by_cases h:k=7
    · subst k; decide
    · by_cases h':k=8
      · subst k; decide
      · have h9:9≤k:=by omega
        have hi:=ih (k-2) (by omega) (by omega)
        have hexp:k/2-1=(k-2)/2-1+1:=by omega
        have hpow:2^k=2^(k-2)*4 := by
          rw [show k=k-2+2 by omega,pow_add];norm_num
        rw [hexp,pow_succ,hpow]
        have hmul:=Nat.mul_le_mul_right 4 hi
        have hh: k≤2*(k-2):=by omega
        have hh':=Nat.mul_le_mul_left (4*2^((k-2)/2-1)*2) hh
        nlinarith

theorem source_packed_main (k:ℕ) (hk:7≤k) :
    ∃ P:Fin k→Finset (Word (Fin k)),Packed (univ:Finset (Fin k)) P (2^(k/2-1)) := by
  apply source_packed_edges
  simpa using packed_size_eventual k hk

/-- Index every designated disjoint edge by its direction and a basis label. -/
theorem packed_indexed (k m:ℕ) (hpack:∃ P:Fin k→Finset (Word (Fin k)),
    Packed (univ:Finset (Fin k)) P m) :
    ∃ w:Fin k→Fin m→Bool→Word (Fin k),
      (∀ j v,w j v false j=false ∧ w j v true=flip j (w j v false)) ∧
      Function.Injective (fun a:Fin k × Fin m × Bool=>w a.1 a.2.1 a.2.2) := by
  classical
  obtain ⟨P,hP⟩:=hpack
  let e (j:Fin k):Fin m ≃ P j := (Finset.equivFinOfCardEq (hP.1 j (Finset.mem_univ j)).1).symm
  let z (j:Fin k) (v:Fin m):Word (Fin k):=e j v
  have hz (j:Fin k) (v:Fin m):z j v∈P j := (e j v).property
  have hfalse (j:Fin k) (v:Fin m):z j v j=false :=
    (mem_reps _ _).mp ((hP.1 j (Finset.mem_univ j)).2 (hz j v))
  let w (j:Fin k) (v:Fin m) (s:Bool):Word (Fin k):=if s then flip j (z j v) else z j v
  refine ⟨w,fun j v=>by simp [w,hfalse],?_⟩
  rintro ⟨j,v,s⟩ ⟨j',v',s'⟩ he
  change w j v s=w j' v' s' at he
  have hmem (i:Fin k) (u:Fin m) (t:Bool):w i u t∈edge i (z i u) := by cases t <;> simp [w,edge]
  have hj : j=j' ∧ z j v=z j' v' := by
    by_contra hh
    have hdis:=hP.2 j (Finset.mem_univ j) j' (Finset.mem_univ j') (z j v) (hz j v)
      (z j' v') (hz j' v') (by tauto)
    exact (Finset.disjoint_left.mp hdis (hmem j v s)) (he ▸ hmem j' v' s')
  obtain ⟨rfl,hz'⟩:=hj
  have hv:v=v' := (e j).injective (Subtype.ext hz')
  subst v'
  have hs:s=s' := by
    have hh: w j v s j=s := by cases s <;> simp [w,flip,hfalse]
    have hh': w j v s' j=s' := by cases s' <;> simp [w,flip,hfalse]
    rw [←hh,←hh',he]
  subst s'
  rfl

theorem source_indexed_main (k:ℕ) (hk:7≤k) :
    ∃ w:Fin k→Fin (2^(k/2-1))→Bool→Word (Fin k),
      (∀ j v,w j v false j=false ∧ w j v true=flip j (w j v false)) ∧
      Function.Injective (fun a:Fin k × Fin (2^(k/2-1)) × Bool=>w a.1 a.2.1 a.2.2) :=
  packed_indexed k _ (source_packed_main k hk)

end QRAC

#print axioms QRAC.mem_reps
#print axioms QRAC.canon_reps
#print axioms QRAC.canon_fixed
#print axioms QRAC.canon_flip
#print axioms QRAC.edge_card
#print axioms QRAC.canon_of_edge
#print axioms QRAC.same_direction_disjoint
#print axioms QRAC.reps_card_double
#print axioms QRAC.good_disjoint
#print axioms QRAC.good_card
#print axioms QRAC.used_card
#print axioms QRAC.edge_subset_used
#print axioms QRAC.packed_extend
#print axioms QRAC.source_packed_edges
#print axioms QRAC.packed_size_eventual
#print axioms QRAC.source_packed_main
#print axioms QRAC.packed_indexed
#print axioms QRAC.source_indexed_main
