import SeedRope
namespace Compact.Ropes
open Compact.Engine List

-- Stop at a small cat or at a single step, however large.
def nodes (b : Nat) : Path → Nat
| .step _ => 1
| .cat n a c => if n ≤ b then 1 else nodes b a + nodes b c

theorem positive (b : Nat) (a : Path) : 1 ≤ nodes b a := by
  induction a with
  | step => exact Nat.le_refl _
  | cat n a c i j => rw [nodes];split <;> omega

def cut (b : Nat) : Path → List Path → List Path × Nat
| .step s,t => (.step s::t,1)
| .cat n a c,t =>
  if n ≤ b then (.cat n a c::t,1)
  else
    let r := cut b c t
    let q := cut b a r.1
    (q.1,q.2+r.2+1)

def small (b : Nat) : Path → Prop
| .step _ => True
| .cat n _ _ => n ≤ b

theorem cut_ok (b : Nat) (p : Path) (t : List Path) :
    let z := cut b p t
    z.1.flatMap flat = flat p ++ t.flatMap flat ∧ z.2+1=2*nodes b p ∧
      (∀ a ∈ z.1, small b a ∨ a ∈ t) := by
  induction p generalizing t with
  | step a => simp [cut,flat,nodes,small];exact fun _ m => Or.inr m
  | cat n a c i j =>
    rw [cut,nodes];split
    · next h => simp [small,h];exact fun _ m => Or.inr m
    · obtain ⟨e,k,r⟩ := j t
      obtain ⟨v,l,u⟩ := i (cut b c t).1
      simp only [v,e,flat,append_assoc]
      refine ⟨trivial,by omega,?_⟩
      intro a m;exact (u a m).elim Or.inl (r a)

def cost (b : Nat) (s : List Cell) := (s.map fun c => nodes b c.2).sum
def total (b : Nat) (r : Row) := (r.map fun h => cost b h.2+1).sum

theorem link_cost (b g : Nat) (s : List Cell) (a : Cell) :
    cost b (link g s a) ≤ cost b s + nodes b a.2 := by
  cases s with
  | nil => simp [link,cost]
  | cons u t =>
    have h := positive b u.2
    have k := positive b a.2
    simp only [link,cost,length_cons,map_cons,sum_cons]
    split <;> simp only [map_cons,sum_cons,nodes] <;> (try split) <;> omega

def tiny (b : Nat) (s : List Cell) := ∀ c ∈ s, nodes b c.2=1
def shortRow (b : Nat) (s : Row) := ∀ h ∈ s, tiny b h.2

theorem merge_cost (b g : Nat) (t s : List Cell) :
    cost b (merge g t s).1 ≤ cost b t+cost b s ∧
    (g≤b → tiny b t → tiny b s → tiny b (merge g t s).1) := by
  induction t generalizing s with
  | nil => simp [merge,cost]
  | cons a t ih =>
    obtain ⟨i,j⟩ := ih (link g s a)
    have z := link_cost b g s a
    rw [merge]
    refine ⟨?_,?_⟩
    · rw [show cost b (a::t)=nodes b a.2+cost b t from rfl];dsimp only;omega
    intro e f h
    apply j e (fun c m => f c (mem_cons_of_mem _ m))
    intro c m
    have a1 := f a (by simp)
    cases s with
    | nil => simp [link] at m;subst c;assumption
    | cons u t =>
      rw [link] at m
      split at m
      · next x =>
        rcases mem_cons.mp m with rfl|v
        · rw [nodes,if_pos (Nat.le_trans x e)]
        · exact h c (mem_cons_of_mem _ v)
      · rcases mem_cons.mp m with rfl|v
        · assumption
        · exact h c v

theorem up_cost (b g : Nat) (s : Row) :
    total b (up g s).1 ≤ total b s ∧
    (g≤b → shortRow b s → shortRow b (up g s).1) := by
  induction s with
  | nil => simp [up,total,shortRow]
  | cons h s ih =>
    obtain ⟨i,j⟩ := ih
    obtain ⟨r,k⟩ := merge_cost b g h.2 []
    have a : cost b (merge g h.2 []).1.reverse ≤ cost b h.2 := by
      simpa [cost,revSum] using r
    simp only [up,rev_ok,append_nil]
    split
    · refine ⟨?_,?_⟩
      · simp only [total,map_cons,sum_cons] at i ⊢;omega
      intro e f c m
      rcases mem_cons.mp m with rfl|v
      · exact fun t u => k e (f _ (by simp)) (by simp [tiny]) t (mem_reverse.mp u)
      · exact j e (fun d z => f _ (mem_cons_of_mem _ z)) _ v
    · refine ⟨?_,fun e f => j e (fun d z => f _ (mem_cons_of_mem _ z))⟩
      simp only [total,map_cons,sum_cons] at i ⊢;omega
end Compact.Ropes
