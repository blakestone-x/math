import Loads
open scoped BigOperators
namespace MSVC
variable {V : Type*} [DecidableEq V]

structure State (V : Type*) where
  active : V → ℕ
  hist : Multiset ℕ

omit [DecidableEq V] in
@[ext] theorem State.ext' {s t : State V} (ha : s.active=t.active) (hh : s.hist=t.hist) : s=t := by cases s; cases t; congr

def state (B F : Finset V) (E : Finset (Edge V)) (a : Assignment V) : State V :=
  ⟨fun v => if v∈B then load E a v else 0,histogram F E a⟩

def Realizable (B F : Finset V) (E : Finset (Edge V)) (s : State V) : Prop := ∃ a : Assignment V, state B F E a=s

def zeroState : State V := ⟨0,0⟩

def incState (s : State V) (v : V) : State V := ⟨fun u => s.active u+(if v=u then 1 else 0),s.hist⟩

def forgetState (s : State V) (v : V) : State V := ⟨fun u => if u=v then 0 else s.active u,(if s.active v=0 then 0 else {s.active v})+s.hist⟩

def joinState (s t : State V) : State V := ⟨s.active+t.active,s.hist+t.hist⟩

theorem state_congr {B F : Finset V} {E : Finset (Edge V)} {a b : Assignment V}
    (h : ∀ e∈E, a e=b e) : state B F E a=state B F E b := by
  apply State.ext'
  · funext v; simp [state,load_congr h v]
  · exact hist_congr (fun v _ => load_congr h v)

theorem leaf_exact (s : State V) : Realizable ∅ ∅ ∅ s ↔ s=zeroState := by
  have h : ∀ a : Assignment V,state ∅ ∅ ∅ a=zeroState := by
    intro a; apply State.ext'
    · funext v; simp [state,zeroState]
    · simp [state,zeroState,histogram]
  constructor
  · rintro ⟨a,ha⟩; exact ha.symm.trans (h a)
  · rintro rfl; exact ⟨fun _ => false,h _⟩

theorem introduce_vertex_state (B F : Finset V) (E : Finset (Edge V)) (v : V) (a : Assignment V)
    (hn : noIncident E v) : state (insert v B) F E a = state B F E a := by
  apply State.ext'
  · funext u
    by_cases h : u=v
    · subst u; simp [state,load_zero hn a]
    · simp [state,h]
  · rfl

theorem introduce_vertex_exact (B F : Finset V) (E : Finset (Edge V)) (v : V) (hn : noIncident E v) (s : State V) :
    Realizable (insert v B) F E s ↔ Realizable B F E s := by
  simp only [Realizable,introduce_vertex_state B F E v _ hn]

theorem introduce_edge_state (B F : Finset V) (E : Finset (Edge V)) (e : Edge V) (a : Assignment V)
    (he : e∉E) (h1 : e.1∈B) (h2 : e.2∈B) (hBF : Disjoint B F) :
    state B F (insert e E) a = incState (state B F E a) (endpoint a e) := by
  have hm : endpoint a e∈B := by unfold endpoint; split_ifs <;> assumption
  apply State.ext'
  · funext v
    by_cases hv : v∈B
    · simp [state,incState,hv,load_insert E e he]
    · have hn : endpoint a e≠v := fun heq => hv (heq ▸ hm)
      simp [state,incState,hv,hn]
  · change histogram F (insert e E) a = histogram F E a
    apply hist_congr
    intro v hv
    have hn : endpoint a e≠v := fun h => Finset.disjoint_left.mp hBF (h ▸ hm) hv
    simp [load_insert E e he,hn]

theorem introduce_edge_exact (B F : Finset V) (E : Finset (Edge V)) (e : Edge V) (he : e∉E)
    (h1 : e.1∈B) (h2 : e.2∈B) (hBF : Disjoint B F) (s : State V) :
    Realizable B F (insert e E) s ↔ ∃ t, Realizable B F E t ∧ (s=incState t e.1 ∨ s=incState t e.2) := by
  constructor
  · rintro ⟨a,ha⟩
    refine ⟨state B F E a,⟨a,rfl⟩,?_⟩
    rw [← ha,introduce_edge_state B F E e a he h1 h2 hBF]
    unfold endpoint; split_ifs <;> tauto
  · rintro ⟨t,⟨a,ha⟩,hs|hs⟩
    · let a' : Assignment V := Function.update a e true
      have hcon : state B F E a'=state B F E a := by
        apply state_congr
        intro f hf
        have hne : f≠e := fun eq => he (eq ▸ hf)
        simp [a',Function.update_of_ne hne]
      refine ⟨a',?_⟩
      rw [introduce_edge_state B F E e a' he h1 h2 hBF,hcon,ha,hs]
      simp [a',endpoint]
    · let a' : Assignment V := Function.update a e false
      have hcon : state B F E a'=state B F E a := by
        apply state_congr
        intro f hf
        have hne : f≠e := fun eq => he (eq ▸ hf)
        simp [a',Function.update_of_ne hne]
      refine ⟨a',?_⟩
      rw [introduce_edge_state B F E e a' he h1 h2 hBF,hcon,ha,hs]
      simp [a',endpoint]

theorem forget_state (B F : Finset V) (E : Finset (Edge V)) (v : V) (a : Assignment V) (hv : v∈B) (hn : v∉F) :
    state (B.erase v) (insert v F) E a = forgetState (state B F E a) v := by
  apply State.ext'
  · funext u
    by_cases h : u=v <;> simp [state,forgetState,h]
  · simp [state,forgetState,hv,hist_insert F v hn]

theorem forget_exact (B F : Finset V) (E : Finset (Edge V)) (v : V) (hv : v∈B) (hn : v∉F) (s : State V) :
    Realizable (B.erase v) (insert v F) E s ↔ ∃ t,Realizable B F E t ∧ s=forgetState t v := by
  constructor
  · rintro ⟨a,ha⟩
    exact ⟨state B F E a,⟨a,rfl⟩,ha.symm.trans (forget_state B F E v a hv hn)⟩
  · rintro ⟨t,⟨a,ha⟩,rfl⟩
    exact ⟨a,(forget_state B F E v a hv hn).trans (congrArg (fun s => forgetState s v) ha)⟩
end MSVC

#print axioms MSVC.State
#print axioms MSVC.state
#print axioms MSVC.Realizable
#print axioms MSVC.zeroState
#print axioms MSVC.incState
#print axioms MSVC.forgetState
#print axioms MSVC.joinState
#print axioms MSVC.state_congr
#print axioms MSVC.leaf_exact
#print axioms MSVC.introduce_vertex_state
#print axioms MSVC.introduce_vertex_exact
#print axioms MSVC.introduce_edge_state
#print axioms MSVC.introduce_edge_exact
#print axioms MSVC.forget_state
#print axioms MSVC.forget_exact
#print axioms MSVC.State.mk
#print axioms MSVC.State.active
#print axioms MSVC.State.hist
#print axioms MSVC.State.ext'
