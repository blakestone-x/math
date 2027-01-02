import IndependentPoisson
noncomputable section
namespace AldousLi
open Finset
variable {V : Type*} [Fintype V] [LinearOrder V]
abbrev Edge (V : Type*) [LT V] := {p : V×V // p.1<p.2}

def edgeLift (g : Edge V→ℝ) (a b : V) :=
  ∑ e : Edge V, ((if a=e.val.1 ∧ b=e.val.2 then g e else 0) +
    (if a=e.val.2 ∧ b=e.val.1 then g e else 0))

def edgeMultiplicity (A B : Finset V) (e : Edge V) : ℝ :=
  (if e.val.1∈A ∧ e.val.2∈B then 1 else 0) +
  (if e.val.2∈A ∧ e.val.1∈B then 1 else 0)

theorem edgeLift_nonneg (g : Edge V→ℝ) (hg : ∀ e,0≤g e) (a b : V) :
    0≤edgeLift g a b := by
  unfold edgeLift
  apply Finset.sum_nonneg
  intro e _
  apply add_nonneg
  · split <;> first | exact hg e | exact le_rfl
  · split <;> first | exact hg e | exact le_rfl

theorem edgeLift_symm (g : Edge V→ℝ) (a b : V) :
    edgeLift g a b=edgeLift g b a := by
  unfold edgeLift
  apply Finset.sum_congr rfl
  intro e _
  simp [and_comm,add_comm]


omit [Fintype V] in
theorem sum_pair_single (A B : Finset V) (u v : V) (x : ℝ) :
    (∑ a∈A,∑ b∈B,if a=u ∧ b=v then x else 0) =
      if u∈A ∧ v∈B then x else 0 := by
  classical
  have hh (a : V) : (∑ b∈B,if a=u ∧ b=v then x else 0)=if a=u then (if v∈B then x else 0) else 0 := by
    by_cases h:a=u <;> simp [h]
  rw [Finset.sum_congr rfl (fun a _=>hh a)]
  by_cases hu:u∈A <;> by_cases hv:v∈B <;> simp [hu,hv]



theorem cut_edgeLift (g : Edge V→ℝ) (A B : Finset V) :
    cut (edgeLift g) A B = ∑ e : Edge V, edgeMultiplicity A B e*g e := by
  unfold cut edgeLift
  simp_rw [Finset.sum_comm (s:=B) (t:=Finset.univ)]
  rw [Finset.sum_comm (s:=A) (t:=Finset.univ)]
  apply Finset.sum_congr rfl
  intro e _
  simp_rw [Finset.sum_add_distrib]
  rw [sum_pair_single,sum_pair_single]
  unfold edgeMultiplicity
  split <;> split <;> ring

omit [Fintype V] in
theorem edgeMultiplicity_cross {A B : Finset V} (hd : Disjoint A B) (e : Edge V) :
    edgeMultiplicity A B e=0 ∨ edgeMultiplicity A B e=1 := by
  unfold edgeMultiplicity
  split <;> split <;> simp_all
  exact (Finset.disjoint_left.mp hd ‹e.val.1∈A ∧ e.val.2∈B›.1 ‹e.val.2∈A ∧ e.val.1∈B›.2).elim

theorem edgeLift_smul (g : Edge V→ℝ) (t : ℝ) (a b : V) :
    edgeLift (fun e=>t*g e) a b=t*edgeLift g a b := by
  unfold edgeLift
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e _
  split <;> split <;> ring

theorem edgeLift_div (g : Edge V→ℝ) (t : ℝ) (a b : V) :
    edgeLift (fun e=>g e/t) a b=edgeLift g a b/t := by
  simp_rw [div_eq_mul_inv,mul_comm _ t⁻¹]
  exact edgeLift_smul g t⁻¹ a b


theorem edgeLift_original (w : V→V→ℝ) (hs : ∀ a b,w a b=w b a)
    (hdiag : ∀ a,w a a=0) (a b : V) :
    edgeLift (fun e : Edge V=>w e.val.1 e.val.2) a b=w a b := by
  classical
  unfold edgeLift
  rcases lt_trichotomy a b with hab|heq|hba
  · let e0 : Edge V := ⟨(a,b),hab⟩
    rw [Finset.sum_eq_single e0]
    · simp [e0,ne_of_lt hab]
    · intro e _ hne
      have h1 : ¬(a=e.val.1 ∧ b=e.val.2) := fun h=>hne (Subtype.ext (Prod.ext h.1.symm h.2.symm))
      have h2 : ¬(a=e.val.2 ∧ b=e.val.1) := by
        rintro ⟨h1,h2⟩
        have hh := e.property
        change e.val.1<e.val.2 at hh
        rw [← h1,← h2] at hh
        exact (not_lt_of_ge hab.le) hh
      simp [h1,h2]
    · simp
  · subst b
    rw [hdiag]
    apply Finset.sum_eq_zero
    intro e _
    have he : e.val.1≠e.val.2 := ne_of_lt e.property
    have h1 : ¬(a=e.val.1 ∧ a=e.val.2) := fun h=>he (h.1.symm.trans h.2)
    have h2 : ¬(a=e.val.2 ∧ a=e.val.1) := fun h=>he (h.2.symm.trans h.1)
    simp [h1,h2]
  · let e0 : Edge V := ⟨(b,a),hba⟩
    rw [Finset.sum_eq_single e0]
    · simp [e0,ne_of_lt hba,hs b a]
    · intro e _ hne
      have h1 : ¬(a=e.val.1 ∧ b=e.val.2) := by
        rintro ⟨h1,h2⟩
        have hh := e.property
        change e.val.1<e.val.2 at hh
        rw [← h1,← h2] at hh
        exact (not_lt_of_ge hba.le) hh
      have h2 : ¬(a=e.val.2 ∧ b=e.val.1) := fun h=>hne (Subtype.ext (Prod.ext h.2.symm h.1.symm))
      simp [h1,h2]
    · simp

end AldousLi

#print axioms AldousLi.Edge
#print axioms AldousLi.edgeLift
#print axioms AldousLi.edgeMultiplicity
#print axioms AldousLi.edgeLift_nonneg
#print axioms AldousLi.edgeLift_symm
#print axioms AldousLi.sum_pair_single
#print axioms AldousLi.cut_edgeLift
#print axioms AldousLi.edgeMultiplicity_cross
#print axioms AldousLi.edgeLift_smul
#print axioms AldousLi.edgeLift_div
#print axioms AldousLi.edgeLift_original
