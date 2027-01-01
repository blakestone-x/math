import Colors
/- Tail inequalities checked against actual consumption of a list of slots.
   Distinct occurrences of the same integer are separate resources. -/
namespace Compact
open List
def qty : List Int → Tail
| [], _ => 0
| x::s, t => (if t ≤ x then 1 else 0) + qty s t
variable {s u v a b : List Int} {x y t : Int}
theorem qperm (h : s.Perm u) (t : Int) : qty s t = qty u t := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp only [qty, ih]
  | swap => simp only [qty]; omega
  | trans _ _ f g => exact f.trans g
theorem qplus (a b : List Int) (t : Int) : qty (a++b) t = qty a t + qty b t := by
  induction a with
  | nil => simp [qty]
  | cons x xs ih => simp only [List.cons_append, qty, ih]; omega
theorem nonneg (s : List Int) (t : Int) : 0 ≤ qty s t := by
  induction s with
  | nil => exact Int.le_refl _
  | cons _ _ ih => rw [qty]; split <;> omega
theorem anti (s : List Int) (x y : Int) (h : x ≤ y) : qty s y ≤ qty s x := by
  induction s with
  | nil => exact Int.le_refl _
  | cons _ _ ih => simp only [qty]; split <;> split <;> omega
theorem part_list (s u : List Int) : Part (qty s) (qty (s++u)) := by
  constructor
  · intro t; rw [qplus]; have := nonneg u t; omega
  · intro i j h; rw [qplus,qplus]; have := anti u i j h; omega

def First (x y : Int) (s : List Int) := x ≤ y ∧ ∀ z ∈ s, x ≤ z → y ≤ z

theorem select (h : 0 < qty s x) : ∃ y u, s.Perm (y::u) ∧ First x y s := by
  induction s with
  | nil => rw [qty] at h; omega
  | cons z zs ih =>
    by_cases ok : 0 < qty zs x
    · obtain ⟨w,l,p,e,lowest⟩ := ih ok
      by_cases win : x ≤ z ∧ z ≤ w
      · refine ⟨z,zs,.refl _,win.1,?_⟩
        intro i m hi
        rcases List.mem_cons.mp m with rfl | mt
        · omega
        · have := lowest i mt hi; omega
      · refine ⟨w,z::l,(p.cons z).trans (.swap _ _ _),e,?_⟩
        intro i m hi
        rcases List.mem_cons.mp m with rfl | mt
        · omega
        · exact lowest i mt hi
    · rw [qty] at h
      refine ⟨z,zs,.refl _,by split at h <;> omega,?_⟩
      intro i m hi
      rcases List.mem_cons.mp m with rfl | mt
      · omega
      · obtain ⟨l,r,eq⟩ := List.append_of_mem mt
        rw [eq,qplus,qty,if_pos hi] at ok
        have := nonneg l x
        have := nonneg r x
        omega

theorem gap (h : First x y s) (lo : x ≤ t) (hi : t ≤ y) :
    qty s t = qty s x := by
  induction s with
  | nil => rfl
  | cons z s ih =>
    have k := ih ⟨h.1,fun i m => h.2 i (by simp [m])⟩
    have e := h.2 z (by simp)
    simp only [qty,k]; split <;> split <;> omega

/-- One optimal step preserves every possible continuation. -/
theorem advance (p : s.Perm (y::u)) (h : First x y s) :
    Fits (qty (x::a)) (qty s) ↔ Fits (qty a) (qty u) := by
  constructor
  · intro f i
    have z := f i
    rw [qty,qperm p,qty] at z
    by_cases k : x ≤ i ∧ i ≤ y
    · have e := gap h k.1 k.2
      have g := f x
      rw [qty,if_pos (Int.le_refl _)] at g
      rw [qperm p i,qty,if_pos k.2] at e
      have := anti a x i k.1
      omega
    · have := h.1; split at z <;> split at z <;> omega
  · intro f i
    have := h.1; have := f i
    rw [qty,qperm p,qty]; split <;> split <;> omega

inductive Pay (greedy : Bool) : List Int → List Int → List Int → Prop
| done (s) : Pay greedy [] s s
| use {x y a s u v} : s.Perm (y::u) → x ≤ y → (greedy = true → First x y s) →
    Pay greedy a u v → Pay greedy (x::a) s v

variable {g : Bool}
theorem necessary (h : Pay g a s v) : Fits (qty a) (qty s) := by
  induction h with
  | done s => intro t; exact nonneg s t
  | @use x y a s u v p e _ _ ih =>
    intro t; rw [qty,qperm p,qty]; have := ih t; split <;> split <;> omega

theorem sufficient (h : Fits (qty a) (qty s)) (g : Bool) : ∃ v, Pay g a s v := by
  induction a generalizing s with
  | nil => exact ⟨s,.done _⟩
  | cons x xs ih =>
    have z := h x
    rw [qty,if_pos (Int.le_refl _)] at z
    have := nonneg xs x
    obtain ⟨y,u,p,k⟩ := select (x:=x) (s:=s) (by omega)
    obtain ⟨v,w⟩ := ih ((advance p k).mp h)
    exact ⟨v,.use p k.1 (fun _ => k) w⟩

theorem pay_iff (a s : List Int) (g : Bool) :
    (∃ v, Pay g a s v) ↔ Fits (qty a) (qty s) :=
  ⟨fun ⟨_,h⟩ => necessary h,fun h => sufficient h g⟩

theorem all_future (h : Pay true a s v) (b : List Int) :
    (∃ t, Pay false (a++b) s t) ↔ ∃ t, Pay false b v t := by
  rw [pay_iff,pay_iff]
  induction h with
  | done => exact Iff.rfl
  | use p _ k _ ih => rw [List.cons_append]; exact (advance p (k rfl)).trans ih

/-- Any assignment of outside support slots to a submultiset of requests
is possible exactly when it is possible on the white slots. -/
theorem color_equiv {D U : Tail} (red : Red D (qty s) U) (white : White D U = qty u)
    (part : Part (qty a) D) :
    (∃ t, Pay false a s t) ↔ (∃ t, Pay true a u t) := by
  rw [pay_iff,pay_iff,←white]
  exact normalize red part
end Compact
#print axioms Compact.pay_iff
#print axioms Compact.all_future
#print axioms Compact.color_equiv
