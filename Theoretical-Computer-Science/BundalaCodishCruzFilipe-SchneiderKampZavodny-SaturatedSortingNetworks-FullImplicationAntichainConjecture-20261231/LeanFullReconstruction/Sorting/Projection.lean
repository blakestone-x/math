import Sorting.Exact
namespace Sorting
variable {I : Type*} [DecidableEq I]
namespace Layer
variable (L : Layer I)
def lowOut (a : I) : I := if L.lowLike a then a else L.mate a
def highOut (a : I) : I := if L.highLike a then a else L.mate a

theorem lowOut_mem (a : I) : L.lowOut a∈L.block a := by
  unfold lowOut
  split <;> simp [mem_block]
theorem highOut_mem (a : I) : L.highOut a∈L.block a := by
  unfold highOut
  split <;> simp [mem_block]
theorem lowOut_type (a : I) : L.lowLike (L.lowOut a) := by
  unfold lowOut
  split
  · assumption
  · rename_i h
    have hm : L.mate a≠a := fun he => h (Or.inl he)
    have hl : L.low a=false := Bool.eq_false_of_not_eq_true (fun he => h (Or.inr he))
    exact Or.inr (by rw [L.opposite a hm,hl];rfl)
theorem highOut_type (a : I) : L.highLike (L.highOut a) := by
  unfold highOut
  split
  · assumption
  · rename_i h
    have hm : L.mate a≠a := fun he => h (Or.inl he)
    have hl : L.low a=true := Bool.eq_true_of_not_eq_false (fun he => h (Or.inr he))
    exact Or.inr (by rw [L.opposite a hm,hl];rfl)

theorem lowOut_mate (a : I) : L.lowOut (L.mate a)=L.lowOut a := by
  by_cases hm : L.mate a=a
  · rw [hm]
  have h := L.opposite a hm
  by_cases hl : L.low a=true
  · have hh : L.low (L.mate a)=false := by rw [h,hl];rfl
    simp [lowOut,lowLike,hm,hl,hh,L.inv a,Ne.symm hm]
  · have hl' := Bool.eq_false_of_not_eq_true hl
    have hh : L.low (L.mate a)=true := by rw [h,hl'];rfl
    simp [lowOut,lowLike,hm,hl,hh,L.inv a,Ne.symm hm]

theorem highOut_mate (a : I) : L.highOut (L.mate a)=L.highOut a := by
  by_cases hm : L.mate a=a
  · rw [hm]
  have h := L.opposite a hm
  by_cases hl : L.low a=true
  · have hh : L.low (L.mate a)=false := by rw [h,hl];rfl
    simp [highOut,highLike,hm,hl,hh,L.inv a]
  · have hl' := Bool.eq_false_of_not_eq_true hl
    have hh : L.low (L.mate a)=true := by rw [h,hl'];rfl
    simp [highOut,highLike,hm,hl,hh,L.inv a,Ne.symm hm]

theorem lowOut_block {a b : I} (h : b∈L.block a) : L.lowOut b=L.lowOut a := by
  rcases (L.mem_block a b).1 h with rfl|rfl
  · rfl
  · exact L.lowOut_mate a
theorem highOut_block {a b : I} (h : b∈L.block a) : L.highOut b=L.highOut a := by
  rcases (L.mem_block a b).1 h with rfl|rfl
  · rfl
  · exact L.highOut_mate a

theorem lowOut_eq {a b : I} (h : L.lowOut a=L.lowOut b) : b∈L.block a := by
  have ha := L.block_same (L.lowOut_mem a)
  have hb := L.block_same (L.lowOut_mem b)
  rw [h,hb] at ha
  rw [←ha]
  exact (L.mem_block b b).2 (Or.inl rfl)
theorem highOut_eq {a b : I} (h : L.highOut a=L.highOut b) : b∈L.block a := by
  have ha := L.block_same (L.highOut_mem a)
  have hb := L.block_same (L.highOut_mem b)
  rw [h,hb] at ha
  rw [←ha]
  exact (L.mem_block b b).2 (Or.inl rfl)

theorem block_eq_of_mem {a b c d : I} (ha : a∈L.block c) (hb : b∈L.block c) (hne : a≠b)
    (hd : d∈L.block c) : d=a∨d=b := by
  rw [mem_block] at ha hb hd
  rcases ha with rfl|rfl <;> rcases hb with hb|hb <;> rcases hd with hd|hd <;> aesop

end Layer

def noAligned (F S : Layer I) : Prop := ∀ a b, ¬ aligned F S a b
def strict (F S : Layer I) (i j : I) : Prop := i≠j ∧ implies F S i j

theorem first_projection_distinct (F S : Layer I) (hn : noRepeat F S) {a b : I} (he : F.edge a b) :
    S.highOut b ∉ S.block (S.lowOut a) := by
  intro h
  have h₁ := S.block_same (S.lowOut_mem a)
  have h₂ := S.block_same (S.highOut_mem b)
  have h₃ := S.block_same h
  have hb : b∈S.block a := by
    rw [←h₁,←h₃,h₂]
    exact (S.mem_block b b).2 (Or.inl rfl)
  rcases (S.mem_block a b).1 hb with he'|he'
  · exact he.2.1 he'.symm
  · exact hn a (by rw [he.1]; exact he.2.1.symm) (he'.symm.trans he.1.symm)

theorem first_projection_imp (F S : Layer I) (hn : noRepeat F S) {a b : I} (he : F.edge a b) :
    strict F S (S.lowOut a) (S.highOut b) := by
  have hd := first_projection_distinct F S hn he
  have hne : S.lowOut a≠S.highOut b := fun he => hd ((S.mem_block _ _).2 (Or.inl he.symm))
  refine ⟨hne,(distinct_low_high F S _ _ hd (S.lowOut_type a) (S.highOut_type b)).2 ?_⟩
  rw [S.block_same (S.lowOut_mem a),S.block_same (S.highOut_mem b)]
  exact ⟨a,(S.mem_block a a).2 (Or.inl rfl),b,(S.mem_block b b).2 (Or.inl rfl),he⟩

theorem first_projection_injective (F S : Layer I) (ha : noAligned F S)
    {a b c d : I} (h : F.edge a b) (h' : F.edge c d)
    (hl : S.lowOut a=S.lowOut c) (hh : S.highOut b=S.highOut d) : a=c ∧ b=d := by
  by_cases he : a=c
  · subst c; exact ⟨rfl,F.edge_out_unique h h'⟩
  have hb : b≠d := fun he' => he (F.edge_in_unique h (he' ▸ h'))
  have hc := S.lowOut_eq hl
  have hd := S.highOut_eq hh
  have hca : c=S.mate a := ((S.mem_block a c).1 hc).resolve_left (Ne.symm he)
  have hdb : d=S.mate b := ((S.mem_block b d).1 hd).resolve_left (Ne.symm hb)
  exfalso
  apply ha a b
  refine ⟨by rw [←hca]; exact Ne.symm he,by rw [←hdb]; exact Ne.symm hb,?_⟩
  intro x hx
  rcases (S.mem_block a x).1 hx with rfl|hx
  · exact ⟨b,(S.mem_block b b).2 (Or.inl rfl),h⟩
  · rw [←hca] at hx
    subst x
    exact ⟨d,hd,h'⟩

theorem strict_ordinary_iff (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S) (i j : I) :
    strict F S i j ↔ S.edge i j ∨ ∃ a b,F.edge a b ∧ S.lowOut a=i ∧ S.highOut b=j := by
  constructor
  · rintro ⟨hne,h⟩
    have hh := (complete_local_rule F S hn i j hne).1 h
    rcases hh with hs|⟨hd,⟨hl,hh,har⟩|⟨hal,_⟩⟩
    · exact Or.inl hs
    · obtain ⟨a,ha',b,hb',he⟩ := har
      right
      exact ⟨a,b,he,(S.lowOut_block ha').trans (by simp [Layer.lowOut,hl]),
        (S.highOut_block hb').trans (by simp [Layer.highOut,hh])⟩
    · exact (ha i j hal).elim
  · rintro (he|⟨a,b,he,ha',hb'⟩)
    · exact ⟨he.2.1,fun x => S.run_admissible (F.run x) i j he⟩
    · rw [←ha',←hb']
      exact first_projection_imp F S hn he
end Sorting

#print axioms Sorting.Layer.lowOut
#print axioms Sorting.Layer.highOut
#print axioms Sorting.Layer.lowOut_mem
#print axioms Sorting.Layer.highOut_mem
#print axioms Sorting.Layer.lowOut_type
#print axioms Sorting.Layer.highOut_type
#print axioms Sorting.Layer.lowOut_mate
#print axioms Sorting.Layer.highOut_mate
#print axioms Sorting.Layer.lowOut_block
#print axioms Sorting.Layer.highOut_block
#print axioms Sorting.Layer.lowOut_eq
#print axioms Sorting.Layer.highOut_eq
#print axioms Sorting.Layer.block_eq_of_mem
#print axioms Sorting.noAligned
#print axioms Sorting.strict
#print axioms Sorting.first_projection_distinct
#print axioms Sorting.first_projection_imp
#print axioms Sorting.first_projection_injective
#print axioms Sorting.strict_ordinary_iff
