import ResidueCompression



namespace Crossing
open Classical
variable {I:Type*} [Fintype I]
def mixedPH (p:I→Fin 3→ℤ) (h:I→ℤ) (k:Fin 3→ℕ) : Prop :=
  ∀ i j,i≠j→above p h i j∧above p h j i∧
    ¬((h j+2≤h i∨∃ a,p j a+k a≤p i a)∧(h i+2≤h j∨∃ a,p i a+k a≤p j a))
def residueFin (k:ℕ) [NeZero k] (z:ℤ) : Fin k :=
  ⟨(z%(k:ℤ)).toNat,by
    have hk:0<(k:ℤ):=by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne k)
    have H:=Int.emod_lt_of_pos z hk
    omega⟩
theorem residueFin_coe (k:ℕ) [NeZero k] (z:ℤ) :
    ((residueFin k z).val:ℤ)=z%(k:ℤ) := by
  unfold residueFin
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast NeZero.ne k))
theorem fin_one_ne_zero {k:ℕ} [NeZero k] (hk:2≤k) : (1:Fin k)≠0 := by
  intro H
  have H1:=congrArg Fin.val H
  simp [Nat.mod_eq_of_lt (show 1<k by omega)] at H1
theorem fin_succ_ne {k:ℕ} [NeZero k] (hk:2≤k) (s:Fin k) : s≠s+1 := by
  intro H
  exact fin_one_ne_zero hk (add_left_cancel (show s+1=s+0 by simpa using H.symm))
def loResidue {k:ℕ} [NeZero k] (s:Fin k) : ℤ := min (s.val:ℤ) ((s+1).val:ℤ)
def hiResidue {k:ℕ} [NeZero k] (s:Fin k) : ℤ := max (s.val:ℤ) ((s+1).val:ℤ)
theorem lo_lt_hi {k:ℕ} [NeZero k] (hk:2≤k) (s:Fin k) :
    loResidue s<hiResidue s := by
  unfold loResidue hiResidue
  have H:(s.val:ℤ)≠((s+1).val:ℤ):=fun H=>fin_succ_ne hk s (Fin.ext (by exact_mod_cast H))
  rcases lt_or_gt_of_ne H with H|H
  · rw [min_eq_left H.le,max_eq_right H.le]; exact H
  · rw [min_eq_right H.le,max_eq_left H.le]; exact H
theorem selected_residue {k:ℕ} [NeZero k] (s:Fin k) (z:ℤ)
    (h:residueFin k z=s∨residueFin k z=s+1) :
    z%(k:ℤ)=loResidue s∨z%(k:ℤ)=hiResidue s := by
  rw [←residueFin_coe k z]
  rcases h with h|h <;> rw [h] <;> unfold loResidue hiResidue <;>
    rcases le_total (s.val:ℤ) ((s+1).val:ℤ) with H|H <;>
    simp [H]
variable (k:Fin 3→ℕ) [∀ a,NeZero (k a)]
abbrev Choice := ∀ a:Fin 3,Fin (k a)
def selected (p:I→Fin 3→ℤ) (s:Choice k) (i:I) : Prop :=
  ∀ a,residueFin (k a) (p i a)=s a∨residueFin (k a) (p i a)=s a+1
noncomputable def selectedSet (p:I→Fin 3→ℤ) (s:Choice k) : Finset I := Finset.univ.filter (selected k p s)
theorem retained_valid {p:I→Fin 3→ℤ} {h:I→ℤ} (hk:∀ a,2≤k a) (hv:mixedPH p h k) (s:Choice k) :
    valid (fun (i:↥(selectedSet k p s)) a=>residueCompress (k a) (loResidue (s a)) (p i.val a)) (fun i=>h i.val) := by
  intro i j hn
  have hne:i.val≠j.val:=fun H=>hn (Subtype.ext H)
  have H:=hv i.val j.val hne
  have hi:selected k p s i.val:=(Finset.mem_filter.mp i.prop).2
  have hj:selected k p s j.val:=(Finset.mem_filter.mp j.prop).2
  have hconvert {u t:↥(selectedSet k p s)} (H:above p h u.val t.val) :
      above (fun i a=>residueCompress (k a) (loResidue (s a)) (p i.val a)) (fun i=>h i.val) u t := by
    rcases H with H|⟨a,ha⟩
    · exact Or.inl H
    · have hu:selected k p s u.val:=(Finset.mem_filter.mp u.prop).2
      have ht:selected k p s t.val:=(Finset.mem_filter.mp t.prop).2
      exact Or.inr ⟨a,residueCompress_strict (by exact_mod_cast (show 0<k a from by have H:=hk a; omega)) (lo_lt_hi (hk a) (s a))
        (selected_residue _ _ (ht a)) (selected_residue _ _ (hu a)) ha⟩
  have hbig {u t:↥(selectedSet k p s)}
      (H:bigAbove (fun i a=>residueCompress (k a) (loResidue (s a)) (p i.val a)) (fun i=>h i.val) u t) :
      h t.val+2≤h u.val∨∃ a,p t.val a+k a≤p u.val a := by
    rcases H with H|⟨a,ha⟩
    · exact Or.inl H
    · have hu:selected k p s u.val:=(Finset.mem_filter.mp u.prop).2
      have ht:selected k p s t.val:=(Finset.mem_filter.mp t.prop).2
      exact Or.inr ⟨a,residueCompress_gap (by exact_mod_cast (show 0<k a from by have H:=hk a; omega)) (lo_lt_hi (hk a) (s a))
        (selected_residue _ _ (ht a)) (selected_residue _ _ (hu a)) ha⟩
  exact ⟨hconvert H.1,hconvert H.2.1,fun ⟨h1,h2⟩=>H.2.2 ⟨hbig h1,hbig h2⟩⟩
theorem retained_card {p:I→Fin 3→ℤ} {h:I→ℤ} (hk:∀ a,2≤k a) (hv:mixedPH p h k) (s:Choice k) :
    (selectedSet k p s).card≤8 := by simpa using valid_d3_card (retained_valid k hk hv s)
omit [Fintype I] in theorem choice_count_for_member (p:I→Fin 3→ℤ) (hk:∀ a,2≤k a) (i:I) :
    (Finset.univ.filter (fun s:Choice k=>selected k p s i)).card=8 := by
  have Hset:Finset.univ.filter (fun s:Choice k=>selected k p s i)=
     Fintype.piFinset (fun a=>({residueFin (k a) (p i a),residueFin (k a) (p i a)-1}:Finset (Fin (k a)))) := by
    ext s
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Fintype.mem_piFinset,Finset.mem_insert,Finset.mem_singleton,selected]
    constructor
    · intro H a
      rcases H a with H|H
      · exact Or.inl H.symm
      · exact Or.inr (eq_sub_of_add_eq H.symm)
    · intro H a
      rcases H a with H|H
      · exact Or.inl H.symm
      · exact Or.inr (by rw [H,sub_add_cancel])
  rw [Hset,Fintype.card_piFinset]
  have Hcard (a:Fin 3):({residueFin (k a) (p i a),residueFin (k a) (p i a)-1}:Finset (Fin (k a))).card=2 := by
    apply Finset.card_pair
    intro H
    have H':residueFin (k a) (p i a)+1=residueFin (k a) (p i a):=by
      have HH:=congrArg (fun z:Fin (k a)=>z+1) H
      simpa using HH
    exact fin_succ_ne (hk a) _ H'.symm
  simp [Hcard]
theorem mixedPH_card {p:I→Fin 3→ℤ} {h:I→ℤ} (hk:∀ a,2≤k a) (hv:mixedPH p h k) :
    Fintype.card I≤∏ a,k a := by
  have Hdouble:(∑ s:Choice k,(selectedSet k p s).card) =8*Fintype.card I := by
    unfold selectedSet
    simp_rw [Finset.card_filter]
    rw [Finset.sum_comm]
    have H i:(∑ s:Choice k,if selected k p s i then 1 else 0)=8:=by
      rw [←Finset.card_filter]
      exact choice_count_for_member k p hk i
    simp [H,mul_comm]
  have Hbound:(∑ s:Choice k,(selectedSet k p s).card)≤∑ s:Choice k,(8:ℕ):=
    Finset.sum_le_sum (fun s _=>retained_card k hk hv s)
  rw [Hdouble,Finset.sum_const] at Hbound
  simp only [Finset.card_univ,Fintype.card_pi,Fintype.card_fin,nsmul_eq_mul,Fin.prod_univ_three] at Hbound ⊢
  rw [Nat.mul_comm 8 (Fintype.card I)] at Hbound
  exact Nat.le_of_mul_le_mul_right Hbound (by decide)
end Crossing

#print axioms Crossing.mixedPH
#print axioms Crossing.residueFin
#print axioms Crossing.residueFin_coe
#print axioms Crossing.fin_one_ne_zero
#print axioms Crossing.fin_succ_ne
#print axioms Crossing.loResidue
#print axioms Crossing.hiResidue
#print axioms Crossing.lo_lt_hi
#print axioms Crossing.selected_residue
#print axioms Crossing.Choice
#print axioms Crossing.selected
#print axioms Crossing.selectedSet
#print axioms Crossing.retained_valid
#print axioms Crossing.retained_card
#print axioms Crossing.choice_count_for_member
#print axioms Crossing.mixedPH_card
