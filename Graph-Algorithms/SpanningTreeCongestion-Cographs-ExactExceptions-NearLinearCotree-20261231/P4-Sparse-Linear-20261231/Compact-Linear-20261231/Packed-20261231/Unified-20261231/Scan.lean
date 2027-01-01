import Assign
namespace Compact
open List
variable {a b s u v : List Int} {x y : Int} {D R U W : Tail}

/-- Accumulating offers is equivalent to processing them in batches. -/
theorem red_chain (h : Red D R U) (k : Red U (qty a) W) :
    Red D (fun t => R t + qty a t) W := by
  intro t
  have bound (z : Int) (tz : t ≤ z) : D z - (R z + qty a z) ≤ W t := by
    have := (h z).1 z (by omega)
    have := (k t).1 z tz
    omega
  refine ⟨bound,?_⟩
  obtain ⟨z,tz,e⟩ := (k t).2
  obtain ⟨j,zj,g⟩ := (h z).2
  have := anti a z j zj
  have tj : t ≤ j := by omega
  have := bound j tj
  exact ⟨j,tj,by change W t = D j - (R j + qty a j); omega⟩

theorem rem_chain (h : Remainder D R U) (k : Remainder U (qty a) W) :
    Remainder D (fun t => R t + qty a t) W := by
  intro t
  have bound (z : Int) (zt : z ≤ t) : W t ≤ D z - (R z + qty a z) := by
    have := (h z).1 z (by omega)
    have := (k t).1 z zt
    omega
  refine ⟨bound,?_⟩
  obtain ⟨z,zt,e⟩ := (k t).2
  obtain ⟨j,jz,g⟩ := (h z).2
  have := anti a j z jz
  have jt : j ≤ t := by omega
  have := bound j jt
  exact ⟨j,jt,by change W t = D j - (R j + qty a j); omega⟩

theorem one_rem (p : s.Perm (y::u)) (h : First x y s) :
    Remainder (qty s) (qty [x]) (qty u) := by
  intro t
  constructor
  · intro z zt
    have := anti u z t zt
    have := h.1
    rw [qperm p]; simp only [qty]; split <;> split <;> omega
  · by_cases mid : x ≤ t ∧ t ≤ y
    · have e := gap h mid.1 mid.2
      rw [qperm p t,qty,if_pos mid.2] at e
      exact ⟨x,mid.1,by simp [qty]; omega⟩
    · refine ⟨t,by omega,?_⟩
      have := h.1
      rw [qperm p]; simp only [qty]; split <;> split <;> omega

theorem pay_rem (h : Pay true a s v) : Remainder (qty s) (qty a) (qty v) := by
  induction h with
  | done s =>
    intro t
    refine ⟨fun z zt => ?_,t,by omega,by simp [qty]⟩
    simpa [qty] using anti s z t zt
  | @use x y l s u v p _ k _ ih =>
    have z := rem_chain (one_rem p (k rfl)) ih
    simpa only [show qty (x::l) = (fun t => qty [x] t + qty l t) by
      funext t; simp [qty]] using z

def Last (x y : Int) (s : List Int) := y ≤ x ∧ ∀ z ∈ s, z ≤ x → z ≤ y
inductive Offer : Int → List Int → List Int → Prop
| skip {x s} : (∀ z ∈ s, x < z) → Offer x s s
| use {x y s u} : s.Perm (y::u) → Last x y s → Offer x s u

theorem offer_exists (x : Int) (s : List Int) : ∃ u, Offer x s u := by
  induction s with
  | nil => exact ⟨[],.skip (by simp)⟩
  | cons z s ih =>
    obtain ⟨u,h⟩ := ih
    cases h with
    | skip e =>
      by_cases a : z ≤ x
      · refine ⟨s,.use (.refl _) ⟨a,?_⟩⟩
        intro v m k
        rcases List.mem_cons.mp m with rfl|m
        · omega
        · have := e _ m; omega
      · refine ⟨_,.skip ?_⟩
        intro v m
        rcases List.mem_cons.mp m with rfl|m
        · omega
        · exact e _ m
    | @use y _ _ p k =>
      by_cases w : z ≤ x ∧ y ≤ z
      · refine ⟨s,.use (.refl _) ⟨w.1,?_⟩⟩
        intro i m a
        rcases List.mem_cons.mp m with rfl|m
        · omega
        · have := k.2 i m a; omega
      · refine ⟨z::u,.use ((p.cons z).trans (.swap _ _ _)) ⟨k.1,?_⟩⟩
        intro i m a
        rcases List.mem_cons.mp m with rfl|m
        · omega
        · exact k.2 i m a

theorem empty_interval {i j : Int} (h : ∀ z ∈ s, i ≤ z → j ≤ z) (le : i ≤ j) :
    qty s i = qty s j := by
  induction s with
  | nil => rfl
  | cons z s ih =>
    have := h z (by simp)
    rw [qty,qty,ih (fun w m => h w (by simp [m]))]
    split <;> split <;> omega

theorem one_red (o : Offer x s u) : Red (qty s) (qty [x]) (qty u) := by
  intro t
  constructor
  · intro z tz
    have := anti u t z tz
    cases o with
    | skip => have := nonneg [x] z; omega
    | use p k =>
      have := k.1
      rw [qperm p]; simp only [qty]; split <;> split <;> omega
  · by_cases paid : ∃ y, s.Perm (y::u) ∧ Last x y s ∧ t ≤ y
    · obtain ⟨y,p,k,e⟩ := paid
      exact ⟨t,by omega,by rw [qperm p]; simp [qty,e,Int.le_trans e k.1]; omega⟩
    have g : ∀ z ∈ s, t ≤ z → max t (x+1) ≤ z := by
      intro z m tz
      cases o with
      | skip k => have := k z m; omega
      | @use y _ _ p k =>
        have e : ¬ t ≤ y := fun h => paid ⟨y,p,k,h⟩
        by_cases a : z ≤ x
        · have := k.2 z m a; omega
        · omega
    have val : qty u t = qty s t := by
      cases o with
      | skip => rfl
      | @use y _ _ p k =>
        have e : ¬ t ≤ y := fun h => paid ⟨y,p,k,h⟩
        rw [qperm p];simp [qty,e]
    refine ⟨max t (x+1),by omega,?_⟩
    rw [val,empty_interval g (by omega)]
    simp [qty,show ¬ max t (x+1) ≤ x by omega]

inductive Scan : List Int → List Int → List Int → Prop
| done (s) : Scan [] s s
| add {x a s u v} : Offer x s u → Scan a u v → Scan (x::a) s v

theorem scan_exists (a s : List Int) : ∃ u, Scan a s u := by
  induction a generalizing s with
  | nil => exact ⟨s,.done _⟩
  | cons x a ih =>
    obtain ⟨u,p⟩ := offer_exists x s
    obtain ⟨v,q⟩ := ih u
    exact ⟨v,.add p q⟩

theorem scan_red (h : Scan a s v) : Red (qty s) (qty a) (qty v) := by
  induction h with
  | done s =>
    intro t
    refine ⟨fun z tz => ?_,t,by omega,by simp [qty]⟩
    simpa [qty] using anti s t z tz
  | @add x a s u v p _ ih =>
    have z := red_chain (one_red p) ih
    simpa only [show qty (x::a) = (fun t => qty [x] t + qty a t) by
      funext t; simp [qty]] using z

theorem scan_perm (h : Scan a s v) : ∃ w, s.Perm (v++w) := by
  induction h with
  | done s => exact ⟨[],by simp⟩
  | @add x a s u v p _ ih =>
    obtain ⟨w,e⟩ := ih
    cases p with
    | skip => exact ⟨w,e⟩
    | @use y _ _ q _ =>
      exact ⟨y::w,q.trans ((e.cons y).trans List.perm_middle.symm)⟩
end Compact
#print axioms Compact.pay_rem
#print axioms Compact.scan_exists
#print axioms Compact.scan_red
#print axioms Compact.scan_perm
