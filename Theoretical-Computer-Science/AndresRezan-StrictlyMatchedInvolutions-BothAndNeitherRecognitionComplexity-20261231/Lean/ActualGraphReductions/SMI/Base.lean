import Mathlib.Tactic
namespace SMI
set_option linter.unusedVariables false
structure Graph (V : Type*) where
  Adj : V → V → Prop
  symm : ∀ u v,Adj u v → Adj v u
  loopless : ∀ u,¬Adj u u

variable {V W : Type*}

def Automorphism (G : Graph V) (f : V → V) : Prop :=
  Function.Bijective f ∧ ∀ u v,G.Adj (f u) (f v) ↔ G.Adj u v

def Matched (G : Graph V) (f : V → V) : Prop :=
  Function.Involutive f ∧ (∀ u v,G.Adj (f u) (f v) ↔ G.Adj u v) ∧
  (∀ u,f u≠u → G.Adj u (f u)) ∧
  (∀ u v,f u=u → f v=v → u≠v → G.Adj u v)

def MI (G : Graph V) : Prop := ∃ f : V→V,Matched G f
def FF (G : Graph V) : Prop := ∃ f : V→V,Matched G f ∧ ∀ u,f u≠u

theorem matched_auto {G : Graph V} {f : V→V} (hf : Matched G f) : Automorphism G f :=
  ⟨hf.1.bijective,hf.2.1⟩

def complement (G : Graph V) : Graph V where
  Adj u v := u≠v ∧ ¬G.Adj u v
  symm u v h := ⟨Ne.symm h.1,fun he=>h.2 (G.symm _ _ he)⟩
  loopless u h := h.1 rfl

theorem complement_auto {G : Graph V} {f : V→V} (hf : Automorphism (complement G) f) :
    Automorphism G f := by
  refine ⟨hf.1,?_⟩
  intro u v
  by_cases h : u=v
  · subst v; simp [G.loopless]
  · have h' := hf.1.1.ne_iff.mpr h
    have he := hf.2 u v
    change (f u≠f v ∧ ¬G.Adj (f u) (f v)) ↔ (u≠v ∧ ¬G.Adj u v) at he
    tauto

def sumGraph (G : Graph V) (H : Graph W) : Graph (V⊕W) where
  Adj u v := match u,v with
    | .inl u,.inl v => G.Adj u v
    | .inr u,.inr v => H.Adj u v
    | _,_ => False
  symm u v := by cases u <;> cases v <;> first | exact G.symm _ _ | exact H.symm _ _ | exact id
  loopless u := by cases u <;> simp [G.loopless,H.loopless]

def K2 : Graph Bool where
  Adj u v := u≠v
  symm _ _ h := Ne.symm h
  loopless _ h := h rfl

theorem K2_ff : FF K2 := by
  refine ⟨Bool.not,⟨?_,?_,?_,?_⟩,?_⟩
  · intro a; cases a <;> decide
  · intro a b; cases a <;> cases b <;> simp [K2]
  · intro a; cases a <;> simp [K2]
  · intro a b; cases a <;> cases b <;> simp [K2]
  · intro a; cases a <;> decide

theorem sum_inl_invariant {G : Graph V} {H : Graph W} {f : V⊕W→V⊕W}
    (hf : Matched (sumGraph G H) f) (u : V) : ∃ v : V,f (.inl u)=.inl v := by
  cases he : f (.inl u) with
  | inl v => exact ⟨v,rfl⟩
  | inr w =>
    have h := hf.2.2.1 (.inl u) (by simp [he])
    simp [sumGraph,he] at h

theorem sum_inr_invariant {G : Graph V} {H : Graph W} {f : V⊕W→V⊕W}
    (hf : Matched (sumGraph G H) f) (u : W) : ∃ v : W,f (.inr u)=.inr v := by
  cases he : f (.inr u) with
  | inl v =>
    have h := hf.2.2.1 (.inr u) (by simp [he])
    simp [sumGraph,he] at h
  | inr w => exact ⟨w,rfl⟩

theorem sum_restrict {G : Graph V} {H : Graph W} {f : V⊕W→V⊕W}
    (hf : Matched (sumGraph G H) f) :
    ∃ g : V→V,∃ h : W→W,Matched G g ∧ Matched H h ∧
      (∀ u,f (.inl u)=.inl (g u)) ∧ (∀ v,f (.inr v)=.inr (h v)) := by
  classical
  let g := fun u => Classical.choose (sum_inl_invariant hf u)
  let h := fun u => Classical.choose (sum_inr_invariant hf u)
  have hg (u : V) : f (.inl u)=.inl (g u) := Classical.choose_spec (sum_inl_invariant hf u)
  have hh (v : W) : f (.inr v)=.inr (h v) := Classical.choose_spec (sum_inr_invariant hf v)
  refine ⟨g,h,⟨?_,?_,?_,?_⟩,⟨?_,?_,?_,?_⟩,hg,hh⟩
  · intro u; have he := hf.1 (.inl u); rw [hg,hg] at he; exact Sum.inl.inj he
  · intro u v; simpa [hg,sumGraph] using hf.2.1 (.inl u) (.inl v)
  · intro u hu; simpa [hg,sumGraph] using hf.2.2.1 (.inl u) (by simpa [hg] using hu)
  · intro u v hu hv huv
    exact hf.2.2.2 (.inl u) (.inl v) (by simp [hg,hu]) (by simp [hg,hv]) (by simpa using huv)
  · intro u; have he := hf.1 (.inr u); rw [hh,hh] at he; exact Sum.inr.inj he
  · intro u v; simpa [hh,sumGraph] using hf.2.1 (.inr u) (.inr v)
  · intro u hu; simpa [hh,sumGraph] using hf.2.2.1 (.inr u) (by simpa [hh] using hu)
  · intro u v hu hv huv
    exact hf.2.2.2 (.inr u) (.inr v) (by simp [hh,hu]) (by simp [hh,hv]) (by simpa using huv)

theorem sum_extend {G : Graph V} {H : Graph W} {g : V→V} {h : W→W}
    (hg : Matched G g) (hh : Matched H h) (hf : (∀ u,g u≠u) ∨ (∀ v,h v≠v)) :
    Matched (sumGraph G H) (Sum.map g h) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro u; cases u with
    | inl u => exact congrArg Sum.inl (hg.1 u)
    | inr u => exact congrArg Sum.inr (hh.1 u)
  · intro u v; cases u <;> cases v <;> simp [sumGraph,hg.2.1,hh.2.1]
  · intro u hu; cases u with
    | inl u => exact hg.2.2.1 u (by simpa using hu)
    | inr u => exact hh.2.2.1 u (by simpa using hu)
  · intro u v hu hv huv
    cases u with
    | inl u =>
      cases v with
      | inl v => exact hg.2.2.2 u v (by simpa using hu) (by simpa using hv) (by simpa using huv)
      | inr v =>
        rcases hf with h|h
        · exact False.elim (h u (by simpa using hu))
        · exact False.elim (h v (by simpa using hv))
    | inr u =>
      cases v with
      | inl v =>
        rcases hf with h|h
        · exact False.elim (h v (by simpa using hv))
        · exact False.elim (h u (by simpa using hu))
      | inr v => exact hh.2.2.2 u v (by simpa using hu) (by simpa using hv) (by simpa using huv)

theorem source_sum_mi {G : Graph V} {H : Graph W} :
    MI (sumGraph G H) ↔ (MI G ∧ FF H) ∨ (FF G ∧ MI H) := by
  constructor
  · rintro ⟨f,hf⟩
    obtain ⟨g,h,hg,hh,hgl,hhr⟩ := sum_restrict hf
    by_cases hG : ∀ u,g u≠u
    · exact Or.inr ⟨⟨g,hg,hG⟩,⟨h,hh⟩⟩
    · push Not at hG
      obtain ⟨u,hu⟩ := hG
      have hH (v : W) : h v≠v := by
        intro hv
        exact hf.2.2.2 (.inl u) (.inr v) (by simp [hgl,hu]) (by simp [hhr,hv]) (by simp)
      exact Or.inl ⟨⟨g,hg⟩,⟨h,hh,hH⟩⟩
  · rintro (⟨⟨g,hg⟩,⟨h,hh,hH⟩⟩|⟨⟨g,hg,hG⟩,⟨h,hh⟩⟩)
    · exact ⟨Sum.map g h,sum_extend hg hh (Or.inr hH)⟩
    · exact ⟨Sum.map g h,sum_extend hg hh (Or.inl hG)⟩

theorem source_two_copy_mi (G : Graph V) : MI (sumGraph G G) ↔ FF G := by
  rw [source_sum_mi]
  constructor
  · tauto
  · rintro ⟨f,hf,hff⟩
    exact Or.inl ⟨⟨f,hf⟩,⟨f,hf,hff⟩⟩

def swapCopies : V⊕V→V⊕V
| .inl u => .inr u
| .inr u => .inl u

theorem source_two_copy_complement (G : Graph V) : FF (complement (sumGraph G G)) := by
  refine ⟨swapCopies,⟨?_,?_,?_,?_⟩,?_⟩
  · intro u; cases u <;> rfl
  · intro u v; cases u <;> cases v <;> simp [swapCopies,complement,sumGraph]
  · intro u _; cases u <;> simp [swapCopies,complement,sumGraph]
  · intro u v hu; cases u <;> simp [swapCopies] at hu
  · intro u; cases u <;> simp [swapCopies]

theorem source_both_reduction (G : Graph V) :
    (MI (sumGraph G G) ∧ MI (complement (sumGraph G G))) ↔ FF G := by
  rw [source_two_copy_mi]
  exact ⟨fun h=>h.1,fun h=>⟨h,(source_two_copy_complement G).imp (fun f hf=>hf.1)⟩⟩


#print axioms SMI.matched_auto
#print axioms SMI.complement_auto
#print axioms SMI.K2_ff
#print axioms SMI.sum_inl_invariant
#print axioms SMI.sum_inr_invariant
#print axioms SMI.sum_restrict
#print axioms SMI.sum_extend
#print axioms SMI.source_sum_mi
#print axioms SMI.source_two_copy_mi
#print axioms SMI.source_two_copy_complement
#print axioms SMI.source_both_reduction

end SMI
