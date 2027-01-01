import CutRope
namespace Compact.Ropes
open Compact.Engine List

def mass (p : Path) := ((flat p).map StepR.n).sum
def legal : Path → Prop
| .step _ => True
| .cat n a c => n = mass a+mass c ∧ legal a ∧ legal c

theorem valid_cut (b : Nat) (p : Path) (h : legal p) (t : List Path) :
    ∀ a ∈ (cut b p t).1, a ∈ t ∨ (mass a ≤ b ∨ ∃ s, a = .step s) := by
  induction p generalizing t with
  | step s =>
    intro a m;rcases mem_cons.mp m with rfl|v
    · exact .inr (.inr ⟨s,rfl⟩)
    · exact .inl v
  | cat n a c i j =>
    obtain ⟨e,u,v⟩ := h
    rw [cut];split
    · next k =>
      intro d m;rcases mem_cons.mp m with rfl|m
      · right;left;simp only [mass,flat,map_append,Sizes.sum_append];exact e ▸ k
      · exact .inl m
    · intro d m;exact (i u _ d m).elim (j v t d) Or.inr

def ok (z : Cell) := z.1 = mass z.2 ∧ legal z.2
def safe (s : List Cell) := ∀ z ∈ s, ok z
def good (r : Row) := ∀ h ∈ r, safe h.2

theorem good_link (g : Nat) (s : List Cell) (a : Cell) (p : safe s) (q : ok a) :
    safe (link g s a) := by
  intro z m
  cases s with
  | nil => simp [link] at m;subst z;exact q
  | cons c s =>
    rw [link] at m;split at m
    · rcases mem_cons.mp m with rfl|v
      · obtain ⟨e,u⟩ := p c (by simp)
        exact ⟨by simp [mass,flat,map_append,Sizes.sum_append,e,q.1],by rw [e,q.1],u,q.2⟩
      · exact p _ (mem_cons_of_mem _ v)
    · rcases mem_cons.mp m with rfl|v
      · exact q
      · exact p _ v

theorem good_merge (g : Nat) (s t : List Cell) (p : safe s) (q : safe t) :
    safe (merge g s t).1 := by
  induction s generalizing t with
  | nil => exact q
  | cons a s i =>
    exact i (link g t a) (fun _ m => p _ (mem_cons_of_mem _ m))
      (good_link g t a q (p a (by simp)))

theorem good_up (g : Nat) (r : Row) (p : good r) : good (up g r).1 := by
  induction r with
  | nil => exact p
  | cons h r i =>
    have z := i (fun _ m => p _ (mem_cons_of_mem _ m))
    intro a m
    simp only [up,rev_ok,append_nil] at m
    split at m
    · rcases mem_cons.mp m with rfl|v
      · exact fun t u => good_merge g h.2 [] (p _ (by simp)) (by simp [safe]) t (mem_reverse.mp u)
      · exact z _ v
    · exact z _ m

theorem fresh (P : Cell → Prop) (e : ∀ t : StepR, P (t.n,.step t))
    (x : Input) (p : Int) (s : Row) (h : ∀ a ∈ s, ∀ c ∈ a.2, P c) :
    let z := (seed x).emit p s
    (∀ c ∈ z.1, P c) ∧ (∀ a ∈ z.2, ∀ c ∈ a.2, P c) := by
  induction x generalizing p s with
  | v | spider => exact ⟨by simp [seed],h⟩
  | split d a b i j =>
    simp only [seed]
    split
    · obtain ⟨u,v⟩ := j (if d then p+(seed a).n else p) s h
      obtain ⟨k,l⟩ := i (if d then p+(seed b).n else p) _ v
      simp only [forall_mem_cons];exact ⟨⟨e ⟨min (seed a).n (seed b).n,d,p,p+((seed a).n+(seed b).n:Nat)-1⟩,u⟩,k,l⟩
    · obtain ⟨u,v⟩ := i (if d then p+(seed b).n else p) s h
      obtain ⟨k,l⟩ := j (if d then p+(seed a).n else p) _ v
      simp only [forall_mem_cons];exact ⟨⟨e ⟨min (seed a).n (seed b).n,d,p,p+((seed a).n+(seed b).n:Nat)-1⟩,u⟩,k,l⟩

theorem start_ok (x : Input) (b : Nat) : good (initial x) ∧ shortRow b (initial x) := by
  have w (P : Cell → Prop) (e : ∀ t : StepR, P (t.n,.step t)) :
      ∀ a ∈ initial x, ∀ c ∈ a.2, P c := by
    simp only [initial,forall_mem_cons]
    exact fresh P e x 0 [] (by simp)
  exact ⟨w ok (by simp [ok,mass,flat,legal]),w (fun t => nodes b t.2=1) (fun _ => rfl)⟩
end Compact.Ropes
