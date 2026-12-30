import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Fintype.Prod

namespace HubardLayer
abbrev Square := Bool × Bool
def zeroSquare : Square := (false,false)
def opp (p : Square) : Square := (!p.1,!p.2)
def bitDist (a b : Bool) : ℤ := if a=b then 0 else 1
def hd (p q : Square) : ℤ := bitDist p.1 q.1 + bitDist p.2 q.2
theorem hd_self (p : Square) : hd p p=0 := by simp [hd,bitDist]
theorem hd_bounds (p q : Square) : 0≤hd p q ∧ hd p q≤2 := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem hd_symm (p q : Square) : hd p q=hd q p := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem hd_triangle (p q r : Square) : hd p r≤hd p q+hd q r := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩; rcases r with ⟨e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide
theorem hd_opp (p : Square) : hd p (opp p)=2 := by
  rcases p with ⟨a,b⟩; cases a <;> cases b <;> decide
theorem hd_eq_zero (p q : Square) : hd p q=0 ↔ p=q := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

structure Vtx where
  level : ℕ
  p : Square
  q : Square
deriving DecidableEq

def valid (N : ℕ) (x : Vtx) : Prop :=
  x.level≤N ∧ (x.level=N → x.p=zeroSquare) ∧ (x.level=0 → x.q=zeroSquare)

def make (N i : ℕ) (p q : Square) : Vtx :=
  ⟨i, if i=N then zeroSquare else p, if i=0 then zeroSquare else q⟩

def up (N : ℕ) (x y : Vtx) : Prop :=
  y.level=x.level+1 ∧ (y.level=N ∨ x.p=y.p) ∧ (x.level=0 ∨ x.q=y.q)

def horiz (x y : Vtx) : Prop :=
  x.level=y.level ∧ hd x.p y.p + hd x.q y.q=1

def Adj (N : ℕ) (x y : Vtx) : Prop :=
  valid N x ∧ valid N y ∧ (horiz x y ∨ up N x y ∨ up N y x)

def antipode (N : ℕ) (x : Vtx) : Vtx := make N x.level (opp x.p) (opp x.q)

theorem make_valid (N i : ℕ) (p q : Square) (hi : i≤N) : valid N (make N i p q) := by
  refine ⟨hi,?_,?_⟩
  · intro h; exact if_pos h
  · intro h; exact if_pos h
theorem make_eq (N : ℕ) (x : Vtx) (hx : valid N x) : make N x.level x.p x.q=x := by
  rcases x with ⟨i,p,q⟩
  change i ≤ N ∧ (i=N → p=zeroSquare) ∧ (i=0 → q=zeroSquare) at hx
  have hp : (if i=N then zeroSquare else p)=p := by
    split
    · rename_i h; exact (hx.2.1 h).symm
    · rfl
  have hq : (if i=0 then zeroSquare else q)=q := by
    split
    · rename_i h; exact (hx.2.2 h).symm
    · rfl
  simp only [make,hp,hq]
theorem adj_symm (N : ℕ) (x y : Vtx) : Adj N x y → Adj N y x := by
  rintro ⟨hx,hy,h | h | h⟩
  · refine ⟨hy,hx,Or.inl ⟨h.1.symm,?_⟩⟩
    rw [hd_symm y.p x.p,hd_symm y.q x.q]
    exact h.2
  · exact ⟨hy,hx,Or.inr (Or.inr h)⟩
  · exact ⟨hy,hx,Or.inr (Or.inl h)⟩

inductive Walk (N : ℕ) : Vtx → Vtx → ℕ → Prop
  | nil (x : Vtx) : Walk N x x 0
  | cons {x y z : Vtx} {k : ℕ} : Adj N x y → Walk N y z k → Walk N x z (k+1)

theorem Walk.trans {N : ℕ} {x y z : Vtx} {a b : ℕ} (h : Walk N x y a) (g : Walk N y z b) :
    Walk N x z (a+b) := by
  induction h with
  | nil => simpa using g
  | @cons x y z k e h ih =>
    have hh := Walk.cons e (ih g)
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hh
theorem Walk.single {N : ℕ} {x y : Vtx} (h : Adj N x y) : Walk N x y 1 := Walk.cons h (Walk.nil y)
theorem Walk.reverse {N : ℕ} {x y : Vtx} {k : ℕ} (h : Walk N x y k) : Walk N y x k := by
  induction h with
  | nil x => exact Walk.nil x
  | @cons x y z k e h ih => exact ih.trans (Walk.single (adj_symm N x y e))

def delta (i j : ℕ) : ℤ := max ((i:ℤ)-(j:ℤ)) ((j:ℤ)-(i:ℤ))
def potential (N i : ℕ) (p q : Square) (x : Vtx) : ℤ :=
  if x.level=0 then (i:ℤ)+hd p x.p
  else if x.level=N then (N:ℤ)-i+hd q x.q
  else min (delta i x.level+hd p x.p+hd q x.q)
    (min ((i:ℤ)+x.level+hd p x.p) (2*(N:ℤ)-i-x.level+hd q x.q))

theorem delta_step (i j k : ℕ) (h : k=j+1) :
    delta i k≤delta i j+1 ∧ delta i j≤delta i k+1 := by unfold delta; omega

theorem potential_horiz (N i : ℕ) (p q : Square) (x y : Vtx)
    (h : horiz x y) : potential N i p q y ≤ potential N i p q x+1 := by
  have hp := hd_triangle p x.p y.p
  have hq := hd_triangle q x.q y.q
  have hb := (hd_bounds x.p y.p).1
  have hc := (hd_bounds x.q y.q).1
  have hh := h.2
  unfold potential
  rw [h.1]
  by_cases h0 : y.level=0 <;> by_cases hN : y.level=N <;> simp [h0,hN] <;> omega

theorem potential_up (N i : ℕ) (p q : Square) (x y : Vtx)
    (hN : 2≤N) (hi : 0<i) (hiN : i<N)
    (hx : valid N x) (hy : valid N y) (h : up N x y) :
    potential N i p q y ≤ potential N i p q x+1 ∧
    potential N i p q x ≤ potential N i p q y+1 := by
  have hlev := h.1
  have h0 : y.level≠0 := by omega
  have hnt : x.level≠N := by have hh := hy.1; omega
  have hxlev := hx.1
  have hylev := hy.1
  have hpd := hd_bounds p x.p
  have hpd' := hd_bounds p y.p
  have hqd := hd_bounds q x.q
  have hqd' := hd_bounds q y.q
  have hdstep := delta_step i x.level y.level hlev
  unfold potential
  simp only [h0,if_false,hnt]
  by_cases hx0 : x.level=0
  · have hyN : y.level≠N := by omega
    have hp : x.p=y.p := h.2.1.resolve_left hyN
    simp [hx0,hyN,hp,delta] at *
    omega
  · by_cases hyN : y.level=N
    · have hq : x.q=y.q := h.2.2.resolve_left hx0
      simp [hx0,hyN,hq,delta] at *
      omega
    · have hp : x.p=y.p := h.2.1.resolve_left hyN
      have hq : x.q=y.q := h.2.2.resolve_left hx0
      simp [hx0,hyN,hp,hq] at *
      omega

theorem potential_edge (N i : ℕ) (p q : Square) (x y : Vtx)
    (hN : 2≤N) (hi : 0<i) (hiN : i<N) (e : Adj N x y) :
    potential N i p q y≤potential N i p q x+1 := by
  rcases e with ⟨hx,hy,h | h | h⟩
  · exact potential_horiz N i p q x y h
  · exact (potential_up N i p q x y hN hi hiN hx hy h).1
  · exact (potential_up N i p q y x hN hi hiN hy hx h).2

theorem potential_walk (N i : ℕ) (p q : Square) (hN : 2≤N) (hi : 0<i) (hiN : i<N)
    {x y : Vtx} {k : ℕ} (h : Walk N x y k) :
    potential N i p q y≤potential N i p q x+k := by
  induction h with
  | nil => simp
  | @cons x y z k e h ih =>
    have hh := potential_edge N i p q x y hN hi hiN e
    omega

theorem source_potential (N i : ℕ) (p q : Square) (hi : 0<i) (hiN : i<N) :
    potential N i p q (make N i p q)=0 := by
  simp [potential,make,show i≠0 by omega,show i≠N by omega,delta,hd_self]
  omega
theorem antipode_potential (N i : ℕ) (p q : Square) (hi : 0<i) (hiN : i<N) :
    potential N i p q (make N i (opp p) (opp q))=4 := by
  simp [potential,make,show i≠0 by omega,show i≠N by omega,delta,hd_opp]
  omega
theorem diameter_potential (N : ℕ) (p q : Square) (hN : 2≤N) :
    potential N 1 p q (make N (N-1) (opp p) (opp q))=N+2 := by
  simp [potential,make,show N-1≠0 by omega,show N-1≠N by omega,delta,hd_opp]
  omega

theorem antipode_lower (N i : ℕ) (p q : Square) (hi : 0<i) (hiN : i<N)
    (k : ℕ) (h : Walk N (make N i p q) (make N i (opp p) (opp q)) k) : 4≤k := by
  have hh := potential_walk N i p q (by omega) hi hiN h
  rw [source_potential N i p q hi hiN,antipode_potential N i p q hi hiN] at hh
  omega
theorem diameter_lower (N : ℕ) (p q : Square) (hN : 2≤N)
    (k : ℕ) (h : Walk N (make N 1 p q) (make N (N-1) (opp p) (opp q)) k) : N+2≤k := by
  have hh := potential_walk N 1 p q hN (by omega) (by omega) h
  rw [source_potential N 1 p q (by omega) (by omega),diameter_potential N p q hN] at hh
  omega
theorem up_make (N i : ℕ) (p q : Square) (hi : i+1≤N) :
    Adj N (make N i p q) (make N (i+1) p q) := by
  refine ⟨make_valid N i p q (by omega), make_valid N (i+1) p q hi, Or.inr (Or.inl ?_)⟩
  unfold up make
  simp only
  refine ⟨trivial,?_,?_⟩
  · by_cases h : i+1=N
    · exact Or.inl h
    · right
      have hh : i≠N := by omega
      simp [h,hh]
  · by_cases h : i=0
    · exact Or.inl h
    · right; simp [h]

theorem vertical_walk (N i k : ℕ) (p q : Square) (hi : i+k≤N) :
    Walk N (make N i p q) (make N (i+k) p q) k := by
  induction k with
  | zero => simpa using Walk.nil (N:=N) (make N i p q)
  | succ k ih =>
    have h := ih (by omega)
    have g := Walk.single (up_make N (i+k) p q (by omega))
    simpa [Nat.add_assoc,Nat.succ_eq_add_one] using h.trans g

theorem horizontal_p_one (N i : ℕ) (p p' q : Square) (hi : i≤N) (hh : hd p p'≤1) :
    ∃ k≤1, Walk N (make N i p q) (make N i p' q) k := by
  by_cases hN : i=N
  · have he : make N i p q = make N i p' q := by simp [make,hN]
    exact ⟨0,by omega,he ▸ Walk.nil _⟩
  · by_cases he : p=p'
    · subst p'; exact ⟨0,by omega,Walk.nil _⟩
    · have hn := mt (hd_eq_zero p p').mp he
      have h1 : hd p p'=1 := by have hb := (hd_bounds p p').1; omega
      refine ⟨1,le_rfl,Walk.single ⟨make_valid N i p q hi,make_valid N i p' q hi,Or.inl ?_⟩⟩
      simp [horiz,make,hN,h1,hd_self]

theorem horizontal_q_one (N i : ℕ) (p q q' : Square) (hi : i≤N) (hh : hd q q'≤1) :
    ∃ k≤1, Walk N (make N i p q) (make N i p q') k := by
  by_cases h0 : i=0
  · have he : make N i p q = make N i p q' := by simp [make,h0]
    exact ⟨0,by omega,he ▸ Walk.nil _⟩
  · by_cases he : q=q'
    · subst q'; exact ⟨0,by omega,Walk.nil _⟩
    · have hn := mt (hd_eq_zero q q').mp he
      have h1 : hd q q'=1 := by have hb := (hd_bounds q q').1; omega
      refine ⟨1,le_rfl,Walk.single ⟨make_valid N i p q hi,make_valid N i p q' hi,Or.inl ?_⟩⟩
      simp [horiz,make,h0,h1,hd_self]

theorem hd_mid (p r : Square) :
    hd p (r.1,p.2)≤1 ∧ hd (r.1,p.2) r≤1 := by
  rcases p with ⟨a,b⟩; rcases r with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem horizontal_p (N i : ℕ) (p p' q : Square) (hi : i≤N) :
    ∃ k≤2, Walk N (make N i p q) (make N i p' q) k := by
  obtain ⟨a,ha,hp⟩ := horizontal_p_one N i p (p'.1,p.2) q hi (hd_mid p p').1
  obtain ⟨b,hb,hq⟩ := horizontal_p_one N i (p'.1,p.2) p' q hi (hd_mid p p').2
  exact ⟨a+b,by omega,hp.trans hq⟩

theorem horizontal_q (N i : ℕ) (p q q' : Square) (hi : i≤N) :
    ∃ k≤2, Walk N (make N i p q) (make N i p q') k := by
  obtain ⟨a,ha,hp⟩ := horizontal_q_one N i p q (q'.1,q.2) hi (hd_mid q q').1
  obtain ⟨b,hb,hq⟩ := horizontal_q_one N i p (q'.1,q.2) q' hi (hd_mid q q').2
  exact ⟨a+b,by omega,hp.trans hq⟩

theorem horizontal_all (N i : ℕ) (p p' q q' : Square) (hi : i≤N) :
    ∃ k≤4, Walk N (make N i p q) (make N i p' q') k := by
  obtain ⟨a,ha,hp⟩ := horizontal_p N i p p' q hi
  obtain ⟨b,hb,hq⟩ := horizontal_q N i p' q q' hi
  exact ⟨a+b,by omega,hp.trans hq⟩

theorem vertical_between (N i j : ℕ) (p q : Square) (hij : i≤j) (hj : j≤N) :
    Walk N (make N i p q) (make N j p q) (j-i) := by
  have he : i+(j-i)=j := by omega
  simpa [he] using vertical_walk N i (j-i) p q (by omega)

theorem diameter_upper_ordered (N i j : ℕ) (p p' q q' : Square) (hN : 2≤N)
    (hij : i≤j) (hj : j≤N) :
    ∃ k≤N+2, Walk N (make N i p q) (make N j p' q') k := by
  by_cases h0 : i=0
  · subst i
    by_cases ht : j=N
    · subst j
      have h := vertical_between N 0 N p q' (by omega) le_rfl
      have he0 : make N 0 p q' = make N 0 p q := by simp [make]
      have heN : make N N p q' = make N N p' q' := by simp [make]
      rw [he0,heN] at h
      exact ⟨N,by omega,by simpa using h⟩
    · obtain ⟨a,ha,hp⟩ := horizontal_p N 0 p p' q (by omega)
      have he0 : make N 0 p' q = make N 0 p' q' := by simp [make]
      rw [he0] at hp
      have hg := vertical_between N 0 j p' q' (by omega) hj
      exact ⟨a+j-0,by omega,by simpa using hp.trans hg⟩
  · by_cases ht : j=N
    · subst j
      have hv := vertical_between N i N p q hij le_rfl
      obtain ⟨a,ha,hq⟩ := horizontal_q N N p q q' le_rfl
      have heN : make N N p q' = make N N p' q' := by simp [make]
      rw [heN] at hq
      exact ⟨N-i+a,by omega,hv.trans hq⟩
    · have hv := vertical_between N i j p q hij hj
      obtain ⟨a,ha,hh⟩ := horizontal_all N j p p' q q' hj
      exact ⟨j-i+a,by omega,hv.trans hh⟩

theorem diameter_upper (N : ℕ) (hN : 2≤N) (x y : Vtx)
    (hx : valid N x) (hy : valid N y) :
    ∃ k≤N+2, Walk N x y k := by
  by_cases h : x.level≤y.level
  · obtain ⟨k,hk,hw⟩ := diameter_upper_ordered N x.level y.level x.p y.p x.q y.q hN h hy.1
    rw [make_eq N x hx,make_eq N y hy] at hw
    exact ⟨k,hk,hw⟩
  · obtain ⟨k,hk,hw⟩ := diameter_upper_ordered N y.level x.level y.p x.p y.q x.q hN (by omega) hx.1
    rw [make_eq N x hx,make_eq N y hy] at hw
    exact ⟨k,hk,hw.reverse⟩

theorem antipode_upper (N : ℕ) (x : Vtx) (hx : valid N x) :
    ∃ k≤4, Walk N x (antipode N x) k := by
  obtain ⟨k,hk,hw⟩ := horizontal_all N x.level x.p (opp x.p) x.q (opp x.q) hx.1
  rw [make_eq N x hx] at hw
  exact ⟨k,hk,hw⟩

theorem exact_antipode_interior (N i : ℕ) (p q : Square) (hi : 0<i) (hiN : i<N) :
    Walk N (make N i p q) (make N i (opp p) (opp q)) 4 ∧
      ∀ k, Walk N (make N i p q) (make N i (opp p) (opp q)) k → 4≤k := by
  obtain ⟨k,hk,hw⟩ := horizontal_all N i p (opp p) q (opp q) (by omega)
  have he : k=4 := by have hh := antipode_lower N i p q hi hiN k hw; omega
  exact ⟨he ▸ hw,fun k h => antipode_lower N i p q hi hiN k h⟩

theorem exact_diameter_pair (N : ℕ) (p q : Square) (hN : 2≤N) :
    Walk N (make N 1 p q) (make N (N-1) (opp p) (opp q)) (N+2) ∧
      ∀ k, Walk N (make N 1 p q) (make N (N-1) (opp p) (opp q)) k → N+2≤k := by
  obtain ⟨k,hk,hw⟩ := diameter_upper_ordered N 1 (N-1) p (opp p) q (opp q) hN (by omega) (by omega)
  have he : k=N+2 := by have hh := diameter_lower N p q hN k hw; omega
  exact ⟨he ▸ hw,fun k h => diameter_lower N p q hN k h⟩

theorem adj_irrefl (N : ℕ) (x : Vtx) : ¬ Adj N x x := by
  rintro ⟨_,_,h|h|h⟩
  · have hh := h.2
    simp [hd_self] at hh
  · have hh := h.1; omega
  · have hh := h.1; omega

theorem walk_zero {N : ℕ} {x y : Vtx} (h : Walk N x y 0) : x=y := by
  cases h
  rfl

theorem walk_one {N : ℕ} {x y : Vtx} (h : Walk N x y 1) : Adj N x y := by
  cases h with
  | @cons x y z k e h =>
    have he := walk_zero h
    simpa [he] using e

theorem antipode_valid (N : ℕ) (x : Vtx) (hx : valid N x) : valid N (antipode N x) :=
  make_valid N x.level (opp x.p) (opp x.q) hx.1

theorem antipode_endpoint_exact (N : ℕ) (x : Vtx) (hx : valid N x) (hN : 2≤N)
    (h : x.level=0 ∨ x.level=N) :
    Walk N x (antipode N x) 2 ∧ ∀ k, Walk N x (antipode N x) k → 2≤k := by
  have hwalk : ∃ k≤2, Walk N x (antipode N x) k := by
    rcases h with h0|ht
    · obtain ⟨k,hk,hw⟩ := horizontal_p N x.level x.p (opp x.p) x.q hx.1
      rw [make_eq N x hx] at hw
      have he : make N x.level (opp x.p) x.q = antipode N x := by simp [make,antipode,h0]
      exact ⟨k,hk,he ▸ hw⟩
    · obtain ⟨k,hk,hw⟩ := horizontal_q N x.level x.p x.q (opp x.q) hx.1
      rw [make_eq N x hx] at hw
      have he : make N x.level x.p (opp x.q) = antipode N x := by simp [make,antipode,ht]
      exact ⟨k,hk,he ▸ hw⟩
  have hneq : x ≠ antipode N x := by
    intro he
    rcases h with h0|ht
    · have hnp : x.level≠N := by omega
      have hp := congrArg Vtx.p he
      simp [antipode,make,hnp] at hp
      have hd := hd_opp x.p
      rw [← hp,hd_self] at hd
      omega
    · have hn0 : x.level≠0 := by omega
      have hq := congrArg Vtx.q he
      simp [antipode,make,hn0] at hq
      have hd := hd_opp x.q
      rw [← hq,hd_self] at hd
      omega
  have hna : ¬ Adj N x (antipode N x) := by
    rintro ⟨_,_,he|he|he⟩
    · have hh := he.2
      rcases h with h0|ht
      · have hnp : x.level≠N := by omega
        have hq0 := hx.2.2 h0
        simp [antipode,make,h0,hq0,hd_opp,hd_self,show 0≠N by omega] at hh
      · have hn0 : x.level≠0 := by omega
        have hp0 := hx.2.1 ht
        simp [antipode,make,ht,hp0,hd_opp,hd_self,show N≠0 by omega] at hh
    · have hh := he.1; simp [antipode,make] at hh
    · have hh := he.1; simp [antipode,make] at hh
  have hlower : ∀ k, Walk N x (antipode N x) k → 2≤k := by
    intro k hw
    by_contra hn
    have hk : k=0 ∨ k=1 := by omega
    rcases hk with rfl|rfl
    · exact hneq (walk_zero hw)
    · exact hna (walk_one hw)
  obtain ⟨k,hk,hw⟩ := hwalk
  have he : k=2 := by have hh := hlower k hw; omega
  exact ⟨he ▸ hw,hlower⟩

abbrev Vertex (N : ℕ) := {x : Vtx // valid N x}

instance finiteVertex (N : ℕ) : Finite (Vertex N) := by
  let f : Vertex N → Fin (N+1) × Square × Square := fun x =>
    (⟨x.val.level,by have hh := x.property.1; omega⟩,x.val.p,x.val.q)
  apply Finite.of_injective f
  intro x y h
  apply Subtype.ext
  have h1 := congrArg (fun z => z.1.val) h
  have h2 := congrArg (fun z => z.2.1) h
  have h3 := congrArg (fun z => z.2.2) h
  cases x with
  | mk x hx =>
    cases y with
    | mk y hy =>
      cases x
      cases y
      simp [f] at h1 h2 h3 ⊢
      exact ⟨h1,h2,h3⟩

noncomputable def distance (N : ℕ) (hN : 2≤N) (x y : Vertex N) : ℕ := by
  classical
  exact Nat.find (show ∃ k, Walk N x.val y.val k from
    let ⟨k,_,hw⟩ := diameter_upper N hN x.val y.val x.property y.property
    ⟨k,hw⟩)

theorem distance_walk (N : ℕ) (hN : 2≤N) (x y : Vertex N) :
    Walk N x.val y.val (distance N hN x y) := by
  classical
  exact Nat.find_spec _
theorem distance_le (N : ℕ) (hN : 2≤N) (x y : Vertex N) (k : ℕ)
    (h : Walk N x.val y.val k) : distance N hN x y≤k := by
  classical
  exact Nat.find_min' _ h

theorem distance_zero_iff (N : ℕ) (hN : 2≤N) (x y : Vertex N) :
    distance N hN x y=0 ↔ x=y := by
  constructor
  · intro h; apply Subtype.ext
    have hw := distance_walk N hN x y
    rw [h] at hw
    exact walk_zero hw
  · intro h; subst y
    exact Nat.eq_zero_of_le_zero (distance_le N hN x x 0 (Walk.nil x.val))

theorem distance_symm (N : ℕ) (hN : 2≤N) (x y : Vertex N) :
    distance N hN x y=distance N hN y x := by
  exact Nat.le_antisymm
    (distance_le N hN x y _ (distance_walk N hN y x).reverse)
    (distance_le N hN y x _ (distance_walk N hN x y).reverse)
theorem distance_triangle (N : ℕ) (hN : 2≤N) (x y z : Vertex N) :
    distance N hN x z≤distance N hN x y+distance N hN y z :=
  distance_le N hN x z _ ((distance_walk N hN x y).trans (distance_walk N hN y z))

theorem distance_adj_iff (N : ℕ) (hN : 2≤N) (x y : Vertex N) :
    distance N hN x y=1 ↔ Adj N x.val y.val := by
  constructor
  · intro h; have hw := distance_walk N hN x y; rw [h] at hw; exact walk_one hw
  · intro h
    have hle := distance_le N hN x y 1 (Walk.single h)
    have hn : distance N hN x y≠0 := by
      intro hz
      have he := (distance_zero_iff N hN x y).mp hz
      subst y
      exact adj_irrefl N x.val h
    omega

def antiVertex (N : ℕ) (x : Vertex N) : Vertex N :=
  ⟨antipode N x.val,antipode_valid N x.val x.property⟩
theorem exact_diameter (N : ℕ) (hN : 2≤N) :
    (∀ x y : Vertex N, distance N hN x y≤N+2) ∧
      ∃ x y : Vertex N, distance N hN x y=N+2 := by
  constructor
  · intro x y
    obtain ⟨k,hk,hw⟩ := diameter_upper N hN x.val y.val x.property y.property
    exact (distance_le N hN x y k hw).trans hk
  · let x : Vertex N := ⟨make N 1 zeroSquare zeroSquare,make_valid N 1 _ _ (by omega)⟩
    let y : Vertex N := ⟨make N (N-1) (opp zeroSquare) (opp zeroSquare),make_valid N (N-1) _ _ (by omega)⟩
    have he := exact_diameter_pair N zeroSquare zeroSquare hN
    exact ⟨x,y,Nat.le_antisymm (distance_le N hN x y _ he.1)
      (he.2 _ (distance_walk N hN x y))⟩

theorem exact_antipodal_diameter (N : ℕ) (hN : 2≤N) :
    (∀ x : Vertex N, distance N hN x (antiVertex N x)≤4) ∧
      ∃ x : Vertex N, distance N hN x (antiVertex N x)=4 := by
  constructor
  · intro x
    obtain ⟨k,hk,hw⟩ := antipode_upper N x.val x.property
    exact (distance_le N hN x (antiVertex N x) k hw).trans hk
  · let x : Vertex N := ⟨make N 1 zeroSquare zeroSquare,make_valid N 1 _ _ (by omega)⟩
    have he := exact_antipode_interior N 1 zeroSquare zeroSquare (by omega) (by omega)
    have ha : (antiVertex N x).val = make N 1 (opp zeroSquare) (opp zeroSquare) := by
      simp [antiVertex,antipode,x,make,show (1:ℕ)≠N by omega]
    have hle := distance_le N hN x (antiVertex N x) 4 (by rw [ha]; exact he.1)
    have hw := distance_walk N hN x (antiVertex N x)
    rw [ha] at hw
    exact ⟨x,Nat.le_antisymm hle (he.2 _ hw)⟩

theorem opp_involutive (p : Square) : opp (opp p)=p := by
  rcases p with ⟨a,b⟩; cases a <;> cases b <;> decide

theorem hd_opp_both (p q : Square) : hd (opp p) (opp q)=hd p q := by
  rcases p with ⟨a,b⟩; rcases q with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem antipode_involutive (N : ℕ) (x : Vtx) (hx : valid N x) :
    antipode N (antipode N x) = x := by
  unfold antipode
  have hlevel : (make N x.level (opp x.p) (opp x.q)).level=x.level := rfl
  rw [hlevel]
  have hp : (if x.level=N then zeroSquare else opp ((make N x.level (opp x.p) (opp x.q)).p))=x.p := by
    by_cases h : x.level=N
    · simpa [h] using (hx.2.1 h).symm
    · simp [h,make,opp_involutive]
  have hq : (if x.level=0 then zeroSquare else opp ((make N x.level (opp x.p) (opp x.q)).q))=x.q := by
    by_cases h : x.level=0
    · simpa [h] using (hx.2.2 h).symm
    · simp [h,make,opp_involutive]
  cases x
  unfold make
  congr 1

theorem antipode_horiz (N : ℕ) (x y : Vtx) (hx : valid N x) (hy : valid N y)
    (h : horiz x y) : horiz (antipode N x) (antipode N y) := by
  have hh : hd (antipode N x).p (antipode N y).p = hd x.p y.p := by
    by_cases hN : x.level=N
    · have hN' : y.level=N := h.1.symm.trans hN
      simp [antipode,make,hN,hN',hx.2.1 hN,hy.2.1 hN',hd_self]
    · have hN' : y.level≠N := fun he => hN (h.1.trans he)
      simp [antipode,make,hN,hN',hd_opp_both]
  have hh' : hd (antipode N x).q (antipode N y).q = hd x.q y.q := by
    by_cases h0 : x.level=0
    · have h0' : y.level=0 := h.1.symm.trans h0
      simp [antipode,make,h0,h0',hx.2.2 h0,hy.2.2 h0',hd_self]
    · have h0' : y.level≠0 := fun he => h0 (h.1.trans he)
      simp [antipode,make,h0,h0',hd_opp_both]
  exact ⟨h.1,by rw [hh,hh']; exact h.2⟩

theorem antipode_up (N : ℕ) (x y : Vtx) (_hx : valid N x) (hy : valid N y)
    (h : up N x y) : up N (antipode N x) (antipode N y) := by
  have hlev := h.1
  refine ⟨hlev,?_,?_⟩
  · by_cases hN : y.level=N
    · exact Or.inl hN
    · right
      have hh := h.2.1.resolve_left hN
      have hN' : x.level≠N := by have h' := hy.1; omega
      simp [antipode,make,hN,hN',hh]
  · by_cases h0 : x.level=0
    · exact Or.inl h0
    · right
      have hh := h.2.2.resolve_left h0
      have h0' : y.level≠0 := by omega
      simp [antipode,make,h0,h0',hh]

theorem antipode_adj (N : ℕ) (x y : Vtx) (h : Adj N x y) :
    Adj N (antipode N x) (antipode N y) := by
  rcases h with ⟨hx,hy,h|h|h⟩
  · exact ⟨antipode_valid N x hx,antipode_valid N y hy,Or.inl (antipode_horiz N x y hx hy h)⟩
  · exact ⟨antipode_valid N x hx,antipode_valid N y hy,Or.inr (Or.inl (antipode_up N x y hx hy h))⟩
  · exact ⟨antipode_valid N x hx,antipode_valid N y hy,Or.inr (Or.inr (antipode_up N y x hy hx h))⟩

theorem antipode_walk (N : ℕ) {x y : Vtx} {k : ℕ} (h : Walk N x y k) :
    Walk N (antipode N x) (antipode N y) k := by
  induction h with
  | nil => exact Walk.nil _
  | cons e h ih => exact Walk.cons (antipode_adj N _ _ e) ih

theorem antiVertex_involutive (N : ℕ) : Function.Involutive (antiVertex N) :=
  fun x => Subtype.ext (antipode_involutive N x.val x.property)

theorem antipode_isometry (N : ℕ) (hN : 2≤N) (x y : Vertex N) :
    distance N hN (antiVertex N x) (antiVertex N y) = distance N hN x y := by
  have hl := distance_le N hN (antiVertex N x) (antiVertex N y) _ (antipode_walk N (distance_walk N hN x y))
  have hr := distance_le N hN (antiVertex N (antiVertex N x)) (antiVertex N (antiVertex N y)) _
    (antipode_walk N (distance_walk N hN (antiVertex N x) (antiVertex N y)))
  rw [antiVertex_involutive N x,antiVertex_involutive N y] at hr
  exact Nat.le_antisymm hl hr

end HubardLayer





#print axioms HubardLayer.hd_self
#print axioms HubardLayer.hd_bounds
#print axioms HubardLayer.hd_symm
#print axioms HubardLayer.hd_triangle
#print axioms HubardLayer.hd_opp
#print axioms HubardLayer.hd_eq_zero
#print axioms HubardLayer.make_valid
#print axioms HubardLayer.make_eq
#print axioms HubardLayer.adj_symm
#print axioms HubardLayer.Walk.trans
#print axioms HubardLayer.Walk.single
#print axioms HubardLayer.Walk.reverse
#print axioms HubardLayer.delta_step
#print axioms HubardLayer.potential_horiz
#print axioms HubardLayer.potential_up
#print axioms HubardLayer.potential_edge
#print axioms HubardLayer.potential_walk
#print axioms HubardLayer.source_potential
#print axioms HubardLayer.antipode_potential
#print axioms HubardLayer.diameter_potential
#print axioms HubardLayer.antipode_lower
#print axioms HubardLayer.diameter_lower
#print axioms HubardLayer.up_make
#print axioms HubardLayer.vertical_walk
#print axioms HubardLayer.horizontal_p_one
#print axioms HubardLayer.horizontal_q_one
#print axioms HubardLayer.hd_mid
#print axioms HubardLayer.horizontal_p
#print axioms HubardLayer.horizontal_q
#print axioms HubardLayer.horizontal_all
#print axioms HubardLayer.vertical_between
#print axioms HubardLayer.diameter_upper_ordered
#print axioms HubardLayer.diameter_upper
#print axioms HubardLayer.antipode_upper
#print axioms HubardLayer.exact_antipode_interior
#print axioms HubardLayer.exact_diameter_pair
#print axioms HubardLayer.adj_irrefl
#print axioms HubardLayer.walk_zero
#print axioms HubardLayer.walk_one
#print axioms HubardLayer.antipode_valid
#print axioms HubardLayer.antipode_endpoint_exact
#print axioms HubardLayer.distance_walk
#print axioms HubardLayer.distance_le
#print axioms HubardLayer.distance_zero_iff
#print axioms HubardLayer.distance_symm
#print axioms HubardLayer.distance_triangle
#print axioms HubardLayer.distance_adj_iff
#print axioms HubardLayer.exact_diameter
#print axioms HubardLayer.exact_antipodal_diameter
#print axioms HubardLayer.opp_involutive
#print axioms HubardLayer.hd_opp_both
#print axioms HubardLayer.antipode_involutive
#print axioms HubardLayer.antipode_horiz
#print axioms HubardLayer.antipode_up
#print axioms HubardLayer.antipode_adj
#print axioms HubardLayer.antipode_walk
#print axioms HubardLayer.antiVertex_involutive
#print axioms HubardLayer.antipode_isometry
