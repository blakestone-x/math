import Classification
/- A concrete tree value with one direct crossing count per edge. -/
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {U S W : List V} {k : Int} {r : V}

inductive Rooted (V : Type) where
| point (x : V)
| attach (child rest : Rooted V)

def Rooted.top : Rooted V → V
| .point x => x
| .attach _ rest => rest.top

def Rooted.tail : Rooted V → List V
| .point _ => []
| .attach child rest => (child.top :: child.tail) ++ rest.tail

def Rooted.vertices (t : Rooted V) := t.top :: t.tail

/-- W is the list outside the current subtree. Every attachment adds
one edge, checked by counting adjacencies across its two components. -/
def Rooted.valid (E : V → V → Prop) (k : Int) : Rooted V → List V → Prop
| .point _, _ => True
| .attach child rest, W =>
    E rest.top child.top ∧ arcs E child.vertices (rest.vertices ++ W) ≤ k ∧
    child.valid E k (rest.vertices ++ W) ∧ rest.valid E k (child.vertices ++ W)

def SpansAt (E : V → V → Prop) (U : List V) (k : Int) :=
  ∃ t : Rooted V, U.Perm t.vertices ∧ t.valid E k []

theorem explicit_cut (sym : ∀ x y, E x y → E y x) (h : U.Perm (S++W)) :
    Safe E (degree E U) k U S ↔ arcs E S W ≤ k := by
  have amb : Ambient E (degree E U) U 0 := by intro x _; simp [degree]
  constructor
  · intro v
    rw [←cross_eq amb h]
    exact (v W h).1
  · intro a t p
    have q := (List.perm_append_left_iff _).mp (h.symm.trans p)
    rw [cross_eq amb p, cross_eq amb (p.trans List.perm_append_comm),
        arcs_flip sym t S, ←arcs_perm E (List.Perm.refl S) q]
    exact ⟨a,a⟩

theorem rearrange {x : V} {C T : List V} (h : U.Perm ((r :: ((x::C)++T))++W)) :
    U.Perm ((x::C)++((r::T)++W)) ∧ U.Perm ((r::T)++((x::C)++W)) := by
  have p := h.trans ((List.perm_middle (a:=r) (l₁:=x::C) (l₂:=T)).symm.append_right W)
  rw [List.append_assoc] at p
  exact ⟨p,p.trans (List.perm_append_comm_assoc _ _ _)⟩

theorem to_tree (sym : ∀ x y, E x y → E y x) (t : Rooted V)
    (p : U.Perm (t.vertices++W)) (ok : t.valid E k W) :
    Tree E (degree E U) k U t.top t.tail := by
  induction t generalizing W with
  | point x => exact .nil x
  | attach c t ic it =>
    obtain ⟨pc,pt⟩ := rearrange (r:=t.top) (x:=c.top) (C:=c.tail) (T:=t.tail) (W:=W) p
    rw [Rooted.valid] at ok
    exact .graft ok.1 ((explicit_cut sym pc).mpr ok.2.1)
      (ic pc ok.2.2.1) (it pt ok.2.2.2)

theorem of_tree (sym : ∀ x y, E x y → E y x) (tr : Tree E (degree E U) k U r S)
    (p : U.Perm ((r::S)++W)) :
    ∃ t : Rooted V, t.top = r ∧ t.tail = S ∧ t.valid E k W := by
  induction tr generalizing W with
  | nil x => exact ⟨.point x,rfl,rfl,by simp [Rooted.valid]⟩
  | graft e sf _ _ ic it =>
    obtain ⟨pc,pt⟩ := rearrange p
    obtain ⟨c,rfl,rfl,hc⟩ := ic pc
    obtain ⟨t,rfl,rfl,ht⟩ := it pt
    exact ⟨.attach c t,rfl,rfl,by
      rw [Rooted.valid]
      exact ⟨e,(explicit_cut sym pc).mp sf,hc,ht⟩⟩

theorem concrete_iff (sym : ∀ x y, E x y → E y x) :
    SpansAt E U k ↔ Feasible E (degree E U) k U := by
  constructor
  · rintro ⟨t,p,h⟩
    exact ⟨_,_,p,to_tree sym t (by simpa using p : U.Perm (t.vertices++[])) h⟩
  · rintro ⟨r,s,p,h⟩
    obtain ⟨t,rfl,rfl,v⟩ := of_tree sym h (W:=[]) (by simpa using p)
    exact ⟨t,p,v⟩

theorem concrete_classification (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (nd : U.Nodup) (univ : ∀ x, x ∈ U) (root : ConnectedCotree E U) :
    ((¬ ∃ u v H, TwoHubs E U u v H) →
      ∀ k, SpansAt E U k ↔ Quasi E (degree E U) k U) ∧
    (∀ u v H, TwoHubs E U u v H →
      Optimum (SpansAt E U) H.length ∧
      ∃ x ∈ H, (∀ w ∈ H, degree E H x ≤ degree E H w) ∧
        Optimum (fun k => Quasi E (degree E U) k U)
          ((H.length:Int)+degree E H x)) := by
  simpa only [Optimum, concrete_iff sym] using classification sym irr nd univ root
end Congestion
#print axioms Congestion.concrete_classification
