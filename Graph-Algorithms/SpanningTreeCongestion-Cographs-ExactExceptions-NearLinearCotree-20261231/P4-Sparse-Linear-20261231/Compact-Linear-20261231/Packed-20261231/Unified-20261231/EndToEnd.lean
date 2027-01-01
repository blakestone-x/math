import Sweep
namespace Compact.Engine
open List Packed

def weightR (p : Nat → Report → Nat) (s : Runs) :=
  (s.map (fun a => (a.2.trace.map (fun e => p a.1 e.2)).sum)).sum

def countsR (s : Runs) := (s.map (fun e => e.2.trace.length)).sum

def workR (s : Runs) := weightR (fun _ z => z.ticks+z.forks+1+(z.closed+1)) s

theorem sumR {α : Type} (s : List α) (p : α → Nat) (b k : Nat)
    (h : ∀ a ∈ s, b*p a ≤ k) : b*(s.map p).sum ≤ s.length*k := by
  induction s with
  | nil => simp
  | cons a s ih =>
    have := h a (by simp)
    have := ih (fun t m => h t (mem_cons_of_mem _ m))
    rw [map_cons,sum_cons,length_cons,Nat.succ_mul,Nat.mul_add]
    omega

theorem row_cost (x : Input) (j : Nat) (r : RowR) (h : RowOK x j 4 r) (v : 2^j ≤ vertices x) :
    2^j * (r.trace.map (fun e => rapid x j e.2)).sum ≤ (j+2)*(307250*vertices x) ∧
    bitsR x * (r.trace.map (fun e => steady x j e.2)).sum ≤ 25*vertices x := by
  have cap : r.trace.length ≤ 5 := h.count
  constructor
  · refine Nat.le_trans (sumR _ _ _ ((j+2)*(61450*vertices x)) ?_)
      (Nat.le_trans (Nat.mul_le_mul_right _ cap) ?_)
    · intro a m;rw [h.real a m];exact (unit_cost x j a.1 v).1
    · rw [Nat.mul_left_comm,←Nat.mul_assoc 5];exact Nat.le_refl _
  · refine Nat.le_trans (sumR _ _ _ (5*vertices x) ?_)
      (Nat.le_trans (Nat.mul_le_mul_right _ cap) ?_)
    · intro a m;rw [h.real a m];exact (unit_cost x j a.1 v).2
    · rw [←Nat.mul_assoc];exact Nat.le_refl _

theorem sum_splitR (x : Input) (s : Runs) :
    workR s = weightR (rapid x) s + weightR (steady x) s := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    obtain ⟨j,r⟩ := a
    have z :
        (r.trace.map (fun e => e.2.ticks+e.2.forks+1+(e.2.closed+1))).sum =
        (r.trace.map (fun e => rapid x j e.2)).sum + (r.trace.map (fun e => steady x j e.2)).sum := by
      generalize r.trace = v
      induction v with
      | nil => rfl
      | cons a v h =>
        simp only [map_cons,sum_cons]
        rw [h]
        unfold rapid steady
        split <;> omega
    simp only [workR,weightR,map_cons,sum_cons] at ih ⊢
    omega

theorem cumulative (x : Input) (j : Nat) (s : Runs) (real : GoodRun x s)
    (ord : s.map Prod.fst = levelsR j) (sizeG : 2^j ≤ vertices x) :
    let K := 307250*vertices x
    2^j*weightR (rapid x) s+(j+4)*K ≤ 2^j*(6*K) ∧
    bitsR x * weightR (steady x) s ≤ (j+1)*(25*vertices x) ∧
    countsR s ≤ 5*(j+1) := by
  intro K
  induction j generalizing s with
  | zero =>
    cases s with
    | nil => contradiction
    | cons a s =>
      obtain ⟨j,r⟩ := a
      simp [levelsR] at ord
      obtain ⟨rfl,rfl⟩ := ord
      have z := real (0,r) (by simp)
      have t : r.trace.length ≤ 5 := z.count
      obtain ⟨a,b⟩ := row_cost x 0 r z sizeG
      unfold K
      simp only [Nat.pow_zero,Nat.one_mul,weightR,countsR,map_cons,map_nil,sum_cons,
        sum_nil,Nat.zero_add,Nat.add_zero] at a b ⊢
      exact ⟨by omega,b,t⟩
  | succ j ih =>
    cases s with
    | nil => contradiction
    | cons a s =>
      obtain ⟨i,r⟩ := a
      rw [map_cons,levelsR,cons.injEq] at ord
      obtain ⟨rfl,m⟩ := ord
      have z := real (j+1,r) (by simp)
      have t : r.trace.length ≤ 5 := z.count
      obtain ⟨a,b⟩ := row_cost x (j+1) r z sizeG
      obtain ⟨u,v,w⟩ := ih s (fun p e => real p (mem_cons_of_mem _ e)) m
        (by rw [Nat.pow_succ] at sizeG;omega)
      change _ ≤ (j+1+2)*K at a
      simp only [weightR,countsR,map_cons,sum_cons] at u v w ⊢
      rw [Nat.mul_add, Nat.pow_succ,Nat.mul_assoc,Nat.mul_left_comm _ 2,
        Nat.mul_assoc,Nat.mul_left_comm _ 2,Nat.mul_assoc,Nat.mul_left_comm _ 2,
        Nat.mul_add (bitsR x)]
      rw [Nat.pow_succ,Nat.mul_assoc,Nat.mul_left_comm _ 2] at a
      simp only [Nat.add_mul,Nat.mul_add 5] at a u v ⊢
      exact ⟨by omega,by omega,by omega⟩

theorem full_schedule (x : Input) (ok : ConnectedRoot x) :
    let s := rounded x
    let a := lastR s
    yes x a.limit ∧ (∀ i, yes x i → a.limit ≤ i) ∧
    (∃ z, (a.limit,z) ∈ a.trace ∧ z.hits ≠ []) ∧
    GoodRun x s ∧ s.map Prod.fst = levelsR (firstLevel x) ∧
    countsR s ≤ 5*bitsR x ∧ workR s ≤ 1843525*vertices x := by
  obtain ⟨y,m,t⟩ := optimizerR x ok
  obtain ⟨r,o⟩ := generated x ok
  have e := positive (compileTree 0 x 0)
  rw [compile_size] at e
  have g : 2^firstLevel x ≤ vertices x := Nat.log2_self_le (by omega)
  obtain ⟨a,b,c⟩ := cumulative x _ _ r o g
  have d := Nat.le_of_mul_le_mul_left (Nat.le_trans (Nat.le_add_right _ _) a)
    (Nat.pow_pos (by decide))
  have f := Nat.le_of_mul_le_mul_left b (by unfold bitsR;omega)
  refine ⟨y,m,t,r,o,c,?_⟩
  rw [sum_splitR x]
  omega
end Compact.Engine
#print axioms Compact.Engine.full_schedule
