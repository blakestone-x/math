import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Nat.Basic

namespace CloneChain

variable {A : Type*} (L : A → ℕ)
def Node := {p : A × ℕ // p.2 ≤ L p.1}
def nodeAt (a : A) (i : ℕ) (h : i ≤ L a) : Node L := ⟨(a,i),h⟩
def first (a : A) : Node L := nodeAt L a 0 (Nat.zero_le _)
def last (a : A) : Node L := nodeAt L a (L a) le_rfl

variable {L}
def allowed (E : A → A → Prop) (x y : Node L) : Prop :=
  y = x ∨
  (y.val.1 = x.val.1 ∧ y.val.2 = x.val.2 + 1) ∨
  (x.val.2 = L x.val.1 ∧ y.val.2 = 0 ∧ E x.val.1 y.val.1)

variable (σ : Equiv.Perm (Node L)) (E : A → A → Prop)
variable (H : ∀ x, allowed E x (σ x))

include H in
theorem adjacent_active (a : A) (i : ℕ) (hi : i+1 ≤ L a) :
    σ (nodeAt L a i (by omega)) ≠ nodeAt L a i (by omega) ↔
    σ (nodeAt L a (i+1) hi) ≠ nodeAt L a (i+1) hi := by
  let x := nodeAt L a i (by omega)
  let y := nodeAt L a (i+1) hi
  change σ x ≠ x ↔ σ y ≠ y
  have hxy : x ≠ y := by
    intro h
    have := congrArg (fun z : Node L => z.val.2) h
    change i = i+1 at this
    omega
  constructor
  · intro hx hy
    rcases H x with h | ⟨h1,h2⟩ | ⟨h1,h2,_⟩
    · exact hx h
    · have he : σ x = y := by
        apply Subtype.ext
        exact Prod.ext h1 h2
      exact hxy (σ.injective (he.trans hy.symm))
    · change i = L a at h1
      omega
  · intro hy hx
    obtain ⟨z,hz⟩ := σ.surjective y
    have hzy : z ≠ y := by
      intro e
      apply hy
      simpa [e] using hz
    rcases H z with h | ⟨h1,h2⟩ | ⟨h1,h2,_⟩
    · exact hzy (h.symm.trans hz)
    · rw [hz] at h1 h2
      change a = z.val.1 at h1
      change i+1 = z.val.2+1 at h2
      have hzx : z = x := by
        apply Subtype.ext
        exact Prod.ext h1.symm (by change z.val.2 = i; omega)
      exact hxy (hx.symm.trans (by simpa [hzx] using hz))
    · rw [hz] at h2
      change i+1 = 0 at h2
      omega

include H in
theorem whole_chain_active (a : A) (i : ℕ) (hi : i ≤ L a) :
    σ (first L a) ≠ first L a ↔ σ (nodeAt L a i hi) ≠ nodeAt L a i hi := by
  induction i with
  | zero => rfl
  | succ i ih =>
    exact (ih (by omega)).trans (adjacent_active σ E H a i hi)

include H in
theorem internal_moves_to_successor (a : A) (i : ℕ) (hi : i+1 ≤ L a)
    (ha : σ (first L a) ≠ first L a) :
    σ (nodeAt L a i (by omega)) = nodeAt L a (i+1) hi := by
  have hx := (whole_chain_active σ E H a i (by omega)).mp ha
  rcases H (nodeAt L a i (by omega)) with h | ⟨h1,h2⟩ | ⟨h1,h2,_⟩
  · exact False.elim (hx h)
  · apply Subtype.ext
    exact Prod.ext h1 h2
  · change i = L a at h1
    omega

include H in
theorem active_last_to_first (a : A) (ha : σ (first L a) ≠ first L a) :
    ∃ b, σ (last L a) = first L b ∧ E a b := by
  have hx := (whole_chain_active σ E H a (L a) le_rfl).mp ha
  rcases H (last L a) with h | ⟨h1,h2⟩ | ⟨h1,h2,hE⟩
  · exact False.elim (hx h)
  · have hb := (σ (last L a)).property
    change (σ (last L a)).val.1 = a at h1
    change (σ (last L a)).val.2 = L a + 1 at h2
    rw [h1] at hb
    omega
  · refine ⟨(σ (last L a)).val.1, ?_, hE⟩
    apply Subtype.ext
    exact Prod.ext rfl h2

def project (a : A) : A := (σ (last L a)).val.1

include H in
theorem inactive_project (a : A) (ha : σ (first L a) = first L a) :
    project σ a = a := by
  have hx : σ (last L a) = last L a := by
    by_contra h
    exact ((whole_chain_active σ E H a (L a) le_rfl).mpr h) ha
  unfold project; rw [hx]; rfl


include H in
theorem project_injective : Function.Injective (project σ) := by
  intro a b he
  classical
  by_cases ha : σ (first L a) = first L a
  · have hea := inactive_project σ E H a ha
    by_cases hb : σ (first L b) = first L b
    · exact hea.symm.trans (he.trans (inactive_project σ E H b hb))
    · obtain ⟨c,hc,_⟩ := active_last_to_first σ E H b hb
      have hp : project σ b = c := congrArg (fun z : Node L => z.val.1) hc
      have hac : a = c := hea.symm.trans (he.trans hp)
      have hlast : last L b = first L a :=
        σ.injective (hc.trans (by rw [← hac,ha]))
      exact (congrArg (fun z : Node L => z.val.1) hlast).symm
  · obtain ⟨c,hc,_⟩ := active_last_to_first σ E H a ha
    have hp : project σ a = c := congrArg (fun z : Node L => z.val.1) hc
    by_cases hb : σ (first L b) = first L b
    · have hcb : c = b := hp.symm.trans (he.trans (inactive_project σ E H b hb))
      have hlast : last L a = first L b :=
        σ.injective (hc.trans (by rw [hcb,hb]))
      exact congrArg (fun z : Node L => z.val.1) hlast
    · obtain ⟨d,hd,_⟩ := active_last_to_first σ E H b hb
      have hpd : project σ b = d := congrArg (fun z : Node L => z.val.1) hd
      have hcd : c = d := hp.symm.trans (he.trans hpd)
      have hlast : last L a = last L b :=
        σ.injective (hc.trans ((congrArg (first L) hcd).trans hd.symm))
      exact congrArg (fun z : Node L => z.val.1) hlast

include H in
noncomputable def projectPerm [Finite A] : Equiv.Perm A :=
  Equiv.ofBijective (project σ)
    ((Finite.injective_iff_bijective).mp (project_injective σ E H))

include H in
theorem active_iff_project_moves (hE : ∀ a, ¬ E a a) (a : A) :
    σ (first L a) ≠ first L a ↔ project σ a ≠ a := by
  constructor
  · intro ha h
    obtain ⟨b,hb,hEb⟩ := active_last_to_first σ E H a ha
    have hp : project σ a = b := congrArg (fun z : Node L => z.val.1) hb
    exact hE a ((hp.symm.trans h) ▸ hEb)
  · intro h ha
    exact h (inactive_project σ E H a ha)

include H in
theorem projection_respects_arcs (a : A) : project σ a = a ∨ E a (project σ a) := by
  classical
  by_cases ha : σ (first L a) = first L a
  · exact Or.inl (inactive_project σ E H a ha)
  · obtain ⟨b,hb,hEb⟩ := active_last_to_first σ E H a ha
    have hp : project σ a = b := congrArg (fun z : Node L => z.val.1) hb
    exact Or.inr (hp.symm ▸ hEb)

-- Fixed points model omitted vertices. Any activity at a chain forces all its nodes present.
include H in
theorem coalition_gate (Present : Node L → Prop)
    (hP : ∀ x, σ x ≠ x → Present x) (a : A) (i : ℕ) (hi : i ≤ L a)
    (hmove : project σ a ≠ a) : Present (nodeAt L a i hi) := by
  classical
  have hf : σ (first L a) ≠ first L a := by
    intro h; exact hmove (inactive_project σ E H a h)
  exact hP _ ((whole_chain_active σ E H a i hi).mp hf)

section Lift

variable (π : Equiv.Perm A) [DecidableEq A]
def up (x : Node L) : Node L :=
  if π x.val.1 = x.val.1 then x
  else if h : x.val.2 < L x.val.1 then nodeAt L x.val.1 (x.val.2+1) (by omega)
  else first L (π x.val.1)

def down (x : Node L) : Node L :=
  if π x.val.1 = x.val.1 then x
  else if h : 0 < x.val.2 then nodeAt L x.val.1 (x.val.2-1) (by have := x.property; omega)
  else last L (π.symm x.val.1)

omit [DecidableEq A] in
theorem moved_image (a : A) (ha : π a ≠ a) : π (π a) ≠ π a := by
  intro h
  exact ha (π.injective h)

omit [DecidableEq A] in
theorem moved_preimage (a : A) (ha : π a ≠ a) : π (π.symm a) ≠ π.symm a := by
  intro h
  have h' : a = π.symm a := by simpa using h
  exact ha (by simpa using congrArg π h')

theorem down_up (x : Node L) : down π (up π x) = x := by
  rcases x with ⟨⟨a,i⟩,hi⟩
  change i ≤ L a at hi
  by_cases ha : π a = a
  · simp [up,down,ha]
  · by_cases h : i < L a
    · simp [up,down,nodeAt,ha,h]
    · have hil : i = L a := by omega
      have hm := moved_image π a ha
      simp [up,down,first,last,nodeAt,ha,hm,hil]

theorem up_down (x : Node L) : up π (down π x) = x := by
  rcases x with ⟨⟨a,i⟩,hi⟩
  change i ≤ L a at hi
  by_cases ha : π a = a
  · simp [up,down,ha]
  · by_cases h : 0 < i
    · have hlt : i-1 < L a := by omega
      have he : i-1+1 = i := by omega
      simp [up,down,nodeAt,ha,h,hlt,he]
    · have hi0 : i = 0 := by omega
      have hm := moved_preimage π a ha
      have hm' : a ≠ π.symm a := by simpa using hm
      simp [up,down,last,first,nodeAt,ha,hm',hi0]

def liftPerm : Equiv.Perm (Node L) :=
  ⟨up π,down π,down_up π,up_down π⟩

theorem lift_allowed (hπ : ∀ a, π a = a ∨ E a (π a)) (x : Node L) :
    allowed E x (liftPerm π x) := by
  change allowed E x (up π x)
  unfold up
  split
  · exact Or.inl rfl
  · rename_i ha
    split
    · exact Or.inr (Or.inl ⟨rfl,rfl⟩)
    · rename_i hi
      refine Or.inr (Or.inr ⟨?_,rfl,(hπ x.val.1).resolve_left ha⟩)
      have := x.property
      omega

theorem project_lift (a : A) : project (liftPerm (L := L) π) a = π a := by
  change (up π (last L a)).val.1 = π a
  by_cases ha : π a = a
  · simp [up,last,nodeAt,ha]
  · simp [up,last,first,nodeAt,ha]

theorem lift_gate (Present : Node L → Prop)
    (h : ∀ a, π a ≠ a → ∀ i (hi : i ≤ L a), Present (nodeAt L a i hi)) :
    ∀ x, liftPerm π x ≠ x → Present x := by
  intro x hx
  rcases x with ⟨⟨a,i⟩,hi⟩
  apply h a _ i hi
  intro ha
  apply hx
  change up π ⟨(a,i),hi⟩ = _
  simp [up,ha]

include H in
theorem lift_project [Finite A] (hE : ∀ a, ¬ E a a) :
    liftPerm (projectPerm σ E H) = σ := by
  ext x
  rcases x with ⟨⟨a,i⟩,hi⟩
  change i ≤ L a at hi
  change up (projectPerm σ E H) (nodeAt L a i hi) = σ (nodeAt L a i hi)
  by_cases ha : project σ a = a
  · have hf : σ (first L a) = first L a := by
      by_contra h
      exact ((active_iff_project_moves σ E H hE a).mp h) ha
    have hx : σ (nodeAt L a i hi) = nodeAt L a i hi := by
      by_contra h
      exact ((whole_chain_active σ E H a i hi).mpr h) hf
    change (projectPerm σ E H) a = a at ha
    simp [up,nodeAt,ha] at *
    exact hx.symm
  · have hf := (active_iff_project_moves σ E H hE a).mpr ha
    change (projectPerm σ E H) a ≠ a at ha
    by_cases h : i < L a
    · have hs := internal_moves_to_successor σ E H a i (by omega) hf
      simp [up,nodeAt,ha,h]
      exact hs.symm
    · have hi' : i = L a := by omega
      obtain ⟨b,hb,_⟩ := active_last_to_first σ E H a hf
      have hp : (projectPerm σ E H) a = b :=
        congrArg (fun z : Node L => z.val.1) hb
      subst i
      change (up (projectPerm σ E H) (last L a)) = σ (last L a)
      have hba : b ≠ a := by rwa [← hp]
      simp [up,last,nodeAt,hp,hba]
      exact hb.symm

include H in
theorem exact_coalition_gate [Finite A] (hE : ∀ a, ¬ E a a)
    (Present : Node L → Prop) :
    (∀ x, σ x ≠ x → Present x) ↔
    (∀ a, project σ a ≠ a → ∀ i (hi : i ≤ L a), Present (nodeAt L a i hi)) := by
  constructor
  · intro h a ha i hi
    exact coalition_gate σ E H Present h a i hi ha
  · intro h x hx
    rw [← lift_project σ E H hE] at hx
    exact lift_gate (projectPerm σ E H) Present h x hx

end Lift

end CloneChain

#print axioms CloneChain.Node
#print axioms CloneChain.nodeAt
#print axioms CloneChain.first
#print axioms CloneChain.last
#print axioms CloneChain.allowed
#print axioms CloneChain.adjacent_active
#print axioms CloneChain.whole_chain_active
#print axioms CloneChain.internal_moves_to_successor
#print axioms CloneChain.active_last_to_first
#print axioms CloneChain.project
#print axioms CloneChain.inactive_project
#print axioms CloneChain.project_injective
#print axioms CloneChain.projectPerm
#print axioms CloneChain.active_iff_project_moves
#print axioms CloneChain.projection_respects_arcs
#print axioms CloneChain.coalition_gate
#print axioms CloneChain.up
#print axioms CloneChain.down
#print axioms CloneChain.moved_image
#print axioms CloneChain.moved_preimage
#print axioms CloneChain.down_up
#print axioms CloneChain.up_down
#print axioms CloneChain.liftPerm
#print axioms CloneChain.lift_allowed
#print axioms CloneChain.project_lift
#print axioms CloneChain.lift_gate
#print axioms CloneChain.lift_project
#print axioms CloneChain.exact_coalition_gate
