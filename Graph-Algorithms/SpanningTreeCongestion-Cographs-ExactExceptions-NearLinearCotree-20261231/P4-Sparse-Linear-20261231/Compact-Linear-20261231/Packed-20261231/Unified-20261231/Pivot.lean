import Alternating
namespace Compact.Jump
open List Engine Machine

-- In a join of two unions, any route starts with a cross pair.
def disjoint : Input → Bool
| .split false _ _ => true
| _ => false

theorem cross_bound (x y : Input) (hx : disjoint x) (k : Nat)
    (h : feasible k x (vertices y) (offers k (degrees y (vertices x)))) :
    vertices x+vertices y ≤ k := by
  have p (a : Input) {S : Bag} (g : Pay false (degrees a (vertices y))
      (offers k (degrees y (vertices x))) S) : vertices x+vertices y ≤ k := by
    have u : (degrees a (vertices y)).length > 0 := by rw [degree_count];exact order_pos _
    cases e : degrees a (vertices y) with
    | nil => rw [e] at u;exact False.elim (Nat.lt_irrefl _ u)
    | cons z zs =>
      have v := degrees_ge a (vertices y) z (by rw [e];simp)
      rw [e] at g
      cases g with
      | @use _ i _ _ _ _ eq l _ _ =>
        have m : i ∈ offers k (degrees y (vertices x)) := eq.mem_iff.mpr (by simp)
        obtain ⟨w,mw,ew⟩ := mem_map.mp m
        have := degrees_ge y _ _ mw;omega
  unfold disjoint at hx
  split at hx
  · simp only [feasible,useSide,Bool.false_eq_true,if_false] at h
    rcases h with ⟨_,u,_⟩|⟨_,u,_⟩ <;> exact p _ u
  · contradiction

theorem at_least (x y : Input) (hx : disjoint x) (hy : disjoint y)
    (k : Nat) (h : yes (.split true x y) k) : vertices x+vertices y ≤ k := by
  simp only [yes,feasible,useSide,if_true,Int.zero_add,append_nil] at h
  rcases h with u|v
  · exact cross_bound x y hx k u
  · rw [Nat.add_comm];exact cross_bound y x hy k v

def iso : Input → Nat
| .v => 1
| .split false a b => iso a + iso b
| _ => 0

theorem iso_eq (x : Input) (p : Int) :
    (degrees x p).count p = iso x := by
  induction x with
  | v => simp [degrees,iso]
  | split d a b ia ib =>
    cases d
    · simp [degrees,iso,ia,ib]
    · have z (a b : Input) : (degrees a (p+vertices b)).count p = 0 := by
        apply count_eq_zero_of_not_mem
        intro m;have := degrees_ge _ _ _ m;have := order_pos b;omega
      simp [degrees,iso,z]
  | spider thick e b a ih =>
    apply count_eq_zero_of_not_mem
    intro m
    cases b <;> simp [degrees,legs,bodies] at m
    all_goals
      repeat' first | contradiction | omega | (rcases m with m|m)
    all_goals have := degrees_ge _ _ _ m;omega

def flat : Input → Bool
| .v => true
| .split false a b => flat a && flat b
| _ => false

theorem flat_deg (x : Input) (h : flat x) (p : Int) :
    degrees x p = replicate (vertices x) p := by
  induction x with
  | v => rfl
  | spider => contradiction
  | split d a b ia ib =>
    cases d with
    | true => contradiction
    | false =>
      obtain ⟨l,r⟩ := Bool.and_eq_true _ _ |>.mp h
      simp only [degrees,Bool.false_eq_true,if_false,ia l,ib r,vertices,rep]

theorem flat_needs (x : Input) (h : flat x) (p T : Int) (R : Bag)
    (v : (vertices x:Int)-1 ≤ qty R p) : feasible T x p R := by
  induction x generalizing R with
  | v => trivial
  | spider => contradiction
  | split d a b ia ib =>
    cases d with
    | true => contradiction
    | false =>
      obtain ⟨l,r⟩ := Bool.and_eq_true _ _ |>.mp h
      have u : Compact.Fits (qty (degrees b p)) (qty R) := by
        rw [flat_deg _ r,uniform_needs]
        rw [vertices] at v
        have := order_pos a;omega
      obtain ⟨S,g⟩ := sufficient u true
      have z : Compact.Fits (qty (degrees b p ++ replicate (vertices a-1) p)) (qty R) := by
        rw [flat_deg _ r,rep,uniform_needs]
        rw [vertices] at v;have := order_pos a;omega
      have y := all_future g (replicate (vertices a-1) p)
      rw [pay_iff,pay_iff] at y
      have k := (uniform_needs _ _ _).mp (y.mp z)
      have relax {A B C : Bag} (w : Pay true A B C) : Pay false A B C := by
        induction w with
        | done => exact .done _
        | use u v _ _ ih => exact .use u v (by simp) ih
      exact .inl ⟨_,relax g,ia l S (by omega)⟩
end Compact.Jump

namespace Compact.Jump
open List Engine Machine

theorem supplied (s : Bag) (a b : Nat) :
    ((s.count (↑a:Int)):Int) ≤ qty (offers (↑(a+b:Nat)) s) b := by
  induction s with
  | nil => simp [qty,offers]
  | cons x s ih =>
    simp only [offers,map_cons,qty,count_cons,beq_iff_eq] at *
    split <;> split <;> omega

def enoughIso (a b : Input) := flat a && decide (vertices a ≤ iso b+1)

theorem at_most (a b : Input) (h : enoughIso a b) :
    feasible (vertices a+vertices b:Nat) a (vertices b)
      (offers (vertices a+vertices b:Nat) (degrees b (vertices a))) := by
  simp only [enoughIso,Bool.and_eq_true,decide_eq_true_eq] at h
  apply flat_needs _ h.1
  have k := supplied (degrees b (vertices a)) (vertices a) (vertices b)
  rw [iso_eq] at k
  omega

def pivot : Input → Bool
| .split true a b => disjoint a && disjoint b && (enoughIso a b || enoughIso b a)
| _ => false

theorem pivot_exact (x : Input) (h : pivot x) :
    yes x (vertices x) ∧ ∀ i, yes x i → vertices x ≤ i := by
  unfold pivot at h
  split at h
  · next a b =>
    simp only [Bool.and_eq_true,Bool.or_eq_true] at h
    refine ⟨?_,at_least a b h.1.1 h.1.2⟩
    simp only [yes,feasible,useSide,if_true,Int.zero_add,append_nil,vertices]
    rcases h.2 with u|u
    · exact .inl (at_most a b u)
    · rw [Nat.add_comm];exact .inr (at_most b a u)
  · contradiction

def solver (x : Input) := if pivot x then Result.mk (vertices x) [] 1 else adaptivePhase x
theorem solved_jump (x : Input) (ok : ConnectedRoot x) :
    yes x (solver x).limit ∧ ∀ i, yes x i → (solver x).limit ≤ i := by
  unfold solver;split
  · next h => exact pivot_exact x h
  · exact phase_optimal x ok

theorem skip_zig (r n : Nat) : solver (zig r (n+1)) = ⟨vertices (zig r (n+1)),[],1⟩ := by
  have h : pivot (zig r (n+1)) := by
    rw [zig,pivot]
    have v : enoughIso triple (.split false triple (zig r n)) := by
      simp [enoughIso,triple,independent,flat,iso,vertices];omega
    simp only [v,Bool.true_or,Bool.and_true];rfl
  rw [solver,if_pos h]

end Compact.Jump
#print axioms Compact.Jump.solved_jump
#print axioms Compact.Jump.skip_zig
