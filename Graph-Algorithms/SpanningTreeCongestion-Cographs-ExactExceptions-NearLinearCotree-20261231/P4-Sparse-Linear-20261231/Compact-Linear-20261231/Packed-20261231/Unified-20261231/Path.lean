import Scan
namespace Compact
open List
variable {X S D A B C U W R : List Int}

/-- The backward scan removes demand slots using offers in C. Extra
external offers R cover exactly what is left. -/
theorem backward (h : Scan C X U) (R : List Int) :
    Fits (qty U) (qty R) ↔ Fits (qty X) (qty (C++R)) := by
  have red := scan_red h
  constructor
  · intro k t
    have := (red t).1 t (by omega)
    have := k t
    rw [qplus];omega
  · intro k t
    obtain ⟨z,tz,e⟩ := (red t).2
    have kz := k z
    rw [qplus] at kz
    have := anti R t z tz
    omega

theorem pay_more {g : Bool} (h : Pay g A R S) : Fits (qty (A++S)) (qty R) := by
  induction h with
  | done => intro t; simp
  | @use x y a s u v p e _ _ ih =>
    intro t
    rw [List.cons_append,qty,qperm p,qty]
    have := ih t
    split <;> split <;> omega

theorem paid_then (A X R : List Int) (g : Bool) :
    (∃ S, Pay g A R S ∧ Fits (qty X) (qty S)) ↔ Fits (qty (A++X)) (qty R) := by
  constructor
  · rintro ⟨S,p,h⟩ t
    have u := pay_more p t
    rw [qplus] at u ⊢
    have := h t
    omega
  · intro k
    have f : Fits (qty A) (qty R) := by
      intro t
      have z := k t
      rw [qplus] at z
      have := nonneg X t
      omega
    obtain ⟨s,u⟩ := sufficient f true
    have v := all_future u X
    rw [pay_iff,pay_iff] at v
    have change {a r s : List Int} (p : Pay true a r s) : Pay g a r s := by
      induction p with
      | done => exact .done _
      | use q e first _ ih => exact .use q e (fun _ => first rfl) ih
    exact ⟨s,change u,v.mp k⟩

/-- A fixed center path. D enumerates every remaining cost. In a
supply step B lists sibling costs and C lists their supports. -/
inductive Plan : List Int → Type
| stop (needs spare : List Int) : Plan (needs++spare)
| supply (B C : List Int) {A : List Int} (rest : Plan A) : Plan (B++A)
| request (B : List Int) {A : List Int} (rest : Plan A) : Plan (B++A)

def Run (g : Bool) : {D : List Int} → Plan D → List Int → Prop
| _,.stop X _, R => ∃ S, Pay g X R S
| _,.supply _ C q, R => Run g q (C++R)
| _,.request B q, R => ∃ S, Pay g B R S ∧ Run g q S

/-- Every suffix of a plan is represented by a fixed submultiset of
its demands, simultaneously for every incoming multiset and either
greedy or unrestricted execution. -/
theorem demand (p : Plan D) :
    ∃ X, (∃ Y, D.Perm (X++Y)) ∧ ∀ g R, Run g p R ↔ Fits (qty X) (qty R) := by
  induction p with
  | stop X Y =>
    exact ⟨X,⟨Y,.refl _⟩,fun g R => by rw [Run];exact pay_iff X R g⟩
  | supply B C q ih =>
    obtain ⟨X,⟨Y,e⟩,h⟩ := ih
    obtain ⟨U,sc⟩ := scan_exists C X
    obtain ⟨V,v⟩ := scan_perm sc
    refine ⟨U,⟨(V++Y)++B,?_⟩,?_⟩
    · have z := (List.perm_append_comm (l₁:=B)).trans ((e.trans (v.append_right Y)).append_right B)
      simpa only [List.append_assoc] using z
    · intro g R
      rw [Run,h]; exact (backward sc R).symm
  | request B q ih =>
    obtain ⟨X,⟨Y,e⟩,h⟩ := ih
    refine ⟨B++X,⟨Y,by simpa only [List.append_assoc] using e.append_left B⟩,?_⟩
    intro g R
    rw [Run]
    simp only [h]
    exact paid_then B X R g

theorem path_greedy (p : Plan D) (R : List Int) : Run true p R ↔ Run false p R := by
  obtain ⟨X,_,h⟩ := demand p
  rw [h,h]

theorem path_normalize (p : Plan D) (red : Red (qty D) (qty R) (qty U))
    (white : White (qty D) (qty U) = qty W) (g : Bool) :
    Run g p R ↔ Run g p W := by
  obtain ⟨X,⟨Y,e⟩,h⟩ := demand p
  have d : qty D = qty (X++Y) := funext (qperm e)
  have a : Part (qty X) (qty D) := by rw [d]; exact part_list X Y
  rw [h,h,←white]
  exact normalize red a
end Compact
#print axioms Compact.demand
#print axioms Compact.path_greedy
#print axioms Compact.path_normalize
