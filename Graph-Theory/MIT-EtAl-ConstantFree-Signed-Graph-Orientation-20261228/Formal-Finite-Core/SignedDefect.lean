import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unnecessarySeqFocus false
open scoped BigOperators
namespace SignedDefect
variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
def bit (b : Bool) : ℕ := if b then 1 else 0
def count (endpt : E → Fin 2 → V) (x : E → Fin 2 → Bool) (v : V) : ℕ :=
  ∑ e, ∑ i, if endpt e i = v then bit (x e i) else 0
def degree (endpt : E → Fin 2 → V) (v : V) : ℕ :=
  ∑ e, ∑ i, if endpt e i = v then 1 else 0
def valid (neg : E → Bool) (x : E → Fin 2 → Bool) : Prop :=
  ∀ e, x e 1 = if neg e then x e 0 else !(x e 0)
theorem total_count (endpt : E → Fin 2 → V) (x : E → Fin 2 → Bool) :
    ∑ v, count endpt x v = ∑ e, ∑ i, bit (x e i) := by
  unfold count
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e he
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  simp [eq_comm]
theorem total_degree (endpt : E → Fin 2 → V) :
    ∑ v, degree endpt v = 2 * Fintype.card E := by
  have h := total_count endpt (fun _ _ => true)
  simpa [count, degree, bit, mul_comm] using h
theorem signed_edge_parity (n a b : Bool)
    (h : b = if n then a else !a) :
    ((bit a + bit b : ℕ) : ZMod 2) = 1 - (bit n : ZMod 2) := by
  cases n <;> cases a <;> cases b <;> simp_all [bit] <;> decide
theorem global_parity (endpt : E → Fin 2 → V) (neg : E → Bool)
    (x : E → Fin 2 → Bool) (h : valid neg x) :
    ((∑ v, count endpt x v : ℕ) : ZMod 2) =
      (Fintype.card E : ZMod 2) - ∑ e, (bit (neg e) : ZMod 2) := by
  rw [total_count, Nat.cast_sum]
  simp only [Fin.sum_univ_two, signed_edge_parity _ _ _ (h _), Finset.sum_sub_distrib]
  simp
def defective (endpt : E → Fin 2 → V) (x : E → Fin 2 → Bool) (half : V → ℕ) (v : V) : Bool :=
  decide (count endpt x v ≠ half v)
theorem local_defect_parity (a h : ℕ) (ha : a + 3 = h ∨ a = h ∨ a = h + 3) :
    (a : ZMod 2) = (h : ZMod 2) + (bit (decide (a ≠ h)) : ZMod 2) := by
  rcases ha with ha | rfl | ha
  · have hn : a ≠ h := by omega
    simp [bit, hn]
    have hh : (h : ZMod 2) = (a : ZMod 2) + 3 := by rw [← ha, Nat.cast_add]; norm_num
    rw [hh]
    ring_nf
    have h4 : (4 : ZMod 2) = 0 := by decide
    rw [h4, zero_add]
  · simp [bit]
  · have hn : a ≠ h := by omega
    simp [bit, hn, ha]
    ring_nf <;> decide
theorem defect_count_parity (endpt : E → Fin 2 → V) (neg : E → Bool)
    (x : E → Fin 2 → Bool) (half : V → ℕ)
    (hx : valid neg x) (hd : ∀ v, degree endpt v = 2 * half v)
    (hb : ∀ v, count endpt x v + 3 = half v ∨ count endpt x v = half v ∨ count endpt x v = half v + 3) :
    (∑ v, (bit (defective endpt x half v) : ZMod 2)) =
      ∑ e, (bit (neg e) : ZMod 2) := by
  have hsum := total_degree endpt
  simp_rw [hd] at hsum
  rw [← Finset.mul_sum] at hsum
  have hhalf : ∑ v, half v = Fintype.card E := by omega
  have hpar := global_parity endpt neg x hx
  rw [Nat.cast_sum] at hpar
  simp_rw [local_defect_parity _ _ (hb _)] at hpar
  rw [Finset.sum_add_distrib, ← Nat.cast_sum, hhalf] at hpar
  unfold defective
  have he : ∑ v, (bit (decide (count endpt x v ≠ half v)) : ZMod 2) =
      -(∑ e, (bit (neg e) : ZMod 2)) := by
    linear_combination hpar
  rw [he]
  apply CharTwo.neg_eq

-- Four selected edges through three distinct private vertices.
def extend (neg a : Bool) : Fin 4 → Bool :=
  fun i => if i.val < 2 then a else if neg then a else !a
def gadget (neg : Bool) (p : Fin 4 → Bool) : Prop :=
  bit (p 0) + bit (p 1) ∈ ({0,2} : Finset ℕ) ∧
  bit (p 1) + bit (p 2) ∈ (if neg then ({0,2} : Finset ℕ) else {1}) ∧
  bit (p 2) + bit (p 3) ∈ ({0,2} : Finset ℕ)
theorem gadget_iff (neg : Bool) (p : Fin 4 → Bool) :
    gadget neg p ↔ p 1 = p 0 ∧ p 2 = (if neg then p 0 else !(p 0)) ∧ p 3 = p 2 := by
  unfold gadget
  revert p neg
  decide
theorem extend_gadget (neg a : Bool) : gadget neg (extend neg a) := by
  unfold gadget
  revert neg a
  decide
theorem extend_first (neg a : Bool) : extend neg a 0 = a := by simp [extend]
theorem extend_last (neg a : Bool) : extend neg a 3 = if neg then a else !a := by simp [extend]
theorem gadget_unique (neg : Bool) (p : Fin 4 → Bool) (hp : gadget neg p) :
    p = extend neg (p 0) := by
  have h := (gadget_iff neg p).mp hp
  funext i
  fin_cases i <;> simp [extend, h.1, h.2.1, h.2.2]

def expandedCount (endpt : E → Fin 2 → V) (p : E → Fin 4 → Bool) (v : V) : ℕ :=
  ∑ e, ((if endpt e 0 = v then bit (p e 0) else 0) +
       (if endpt e 1 = v then bit (p e 3) else 0))
def restrict (p : E → Fin 4 → Bool) : E → Fin 2 → Bool :=
  fun e i => if i = 0 then p e 0 else p e 3
theorem expandedCount_eq (endpt : E → Fin 2 → V) (p : E → Fin 4 → Bool) (v : V) :
    expandedCount endpt p v = count endpt (restrict p) v := by
  simp [expandedCount, count, Fin.sum_univ_two, restrict]
theorem factor_feasible_iff (endpt : E → Fin 2 → V) (neg : E → Bool) (target : V → ℕ) :
    (∃ x, valid neg x ∧ ∀ v, count endpt x v = target v) ↔
    (∃ p, (∀ e, gadget (neg e) (p e)) ∧ ∀ v, expandedCount endpt p v = target v) := by
  constructor
  · rintro ⟨x,hx,hc⟩
    refine ⟨fun e => extend (neg e) (x e 0), fun e => extend_gadget _ _, ?_⟩
    intro v
    rw [expandedCount_eq]
    have hr : restrict (fun e => extend (neg e) (x e 0)) = x := by
      funext e i
      fin_cases i
      · simp [restrict, extend_first]
      · simp [restrict, extend_last, hx e]
    rw [hr, hc]
  · rintro ⟨p,hp,hc⟩
    refine ⟨restrict p, ?_, fun v => (expandedCount_eq endpt p v).symm.trans (hc v)⟩
    intro e
    have h := (gadget_iff _ _).mp (hp e)
    simp [restrict, h.2.1, h.2.2]

-- An open signed trail may revisit physical vertices: this is its ordered edge-sign list.
-- Each entry is accompanied by the actual incoming/outgoing incidence pair.
def trailAssign : List Bool → Bool → List (Bool × Bool)
  | [], _ => []
  | n :: ns, b =>
      let c := if n then b else !b
      (b,c) :: trailAssign ns (!c)
def compatibleTrail : List Bool → Bool → List (Bool × Bool) → Prop
  | [], _, xs => xs = []
  | n::ns, b, [] => False
  | n::ns, b, (a,c)::xs =>
      a = b ∧ c = (if n then a else !a) ∧ compatibleTrail ns (!c) xs
theorem trailAssign_valid (ns : List Bool) (b : Bool) :
    compatibleTrail ns b (trailAssign ns b) := by
  induction ns generalizing b with
  | nil => rfl
  | cons n ns ih => simp [trailAssign, compatibleTrail, ih]
theorem trailAssign_unique (ns : List Bool) (b : Bool) (p : List (Bool × Bool))
    (h : compatibleTrail ns b p) : p = trailAssign ns b := by
  induction ns generalizing b p with
  | nil => simpa [compatibleTrail, trailAssign] using h
  | cons n ns ih =>
    cases p with
    | nil => simp [compatibleTrail] at h
    | cons ac p =>
      rcases ac with ⟨a,c⟩
      change a = b ∧ c = (if n then a else !a) ∧ compatibleTrail ns (!c) p at h
      rcases h with ⟨rfl,rfl,h⟩
      simp [trailAssign, ih _ _ h]
def advance : List Bool → Bool → Bool
  | [], b => b
  | n::ns, b => advance ns (if n then !b else b)
def negParity : List Bool → Bool
  | [] => false
  | n::ns => xor n (negParity ns)
theorem advance_parity (ns : List Bool) (b : Bool) :
    advance ns b = xor (negParity ns) b := by
  induction ns generalizing b with
  | nil => cases b <;> rfl
  | cons n ns ih =>
    simp only [advance, ih, negParity]
    cases n <;> cases b <;> cases negParity ns <;> rfl
theorem trail_endpoint (n : Bool) (ns : List Bool) (b : Bool) :
    ((trailAssign (n::ns) b).getLast (by simp [trailAssign])).2 =
      !(advance (n::ns) b) := by
  induction ns generalizing n b with
  | nil => cases n <;> cases b <;> rfl
  | cons m ms ih =>
    simp only [trailAssign, List.getLast_cons_cons, advance]
    have hh := ih m (!(if n then b else !b))
    cases n <;> cases b <;> simpa [trailAssign, advance] using hh
theorem open_trail_root_parity (n : Bool) (ns : List Bool) (b : Bool) :
    ((trailAssign (n::ns) b).getLast (by simp [trailAssign])).2 = b ↔
      negParity (n::ns) = true := by
  rw [trail_endpoint, advance_parity]
  cases b <;> cases negParity (n::ns) <;> decide


-- The original and private vertices are disjoint by the sum type.
def expEndpt (endpt : E → Fin 2 → V) (f : E × Fin 4) (i : Fin 2) :
    V ⊕ (E × Fin 3) :=
  if i = 0 then
    if f.2 = 0 then Sum.inl (endpt f.1 0)
    else Sum.inr (f.1, ⟨f.2.val - 1, by omega⟩)
  else
    if f.2 = 3 then Sum.inl (endpt f.1 1)
    else Sum.inr (f.1, ⟨f.2.val % 3, Nat.mod_lt _ (by decide)⟩)
def selectedCount [DecidableEq E] (endpt : E → Fin 2 → V) (p : E → Fin 4 → Bool)
    (v : V ⊕ (E × Fin 3)) : ℕ :=
  count (expEndpt endpt) (fun f _ => p f.1 f.2) v
theorem exp_loopless (endpt : E → Fin 2 → V) (f : E × Fin 4) :
    expEndpt endpt f 0 ≠ expEndpt endpt f 1 := by
  rcases f with ⟨e,j⟩
  fin_cases j <;> simp [expEndpt]
theorem exp_edge_injective (endpt : E → Fin 2 → V) (f g : E × Fin 4)
    (h : (expEndpt endpt f 0 = expEndpt endpt g 0 ∧ expEndpt endpt f 1 = expEndpt endpt g 1) ∨
         (expEndpt endpt f 0 = expEndpt endpt g 1 ∧ expEndpt endpt f 1 = expEndpt endpt g 0)) :
    f = g := by
  rcases f with ⟨e,i⟩
  rcases g with ⟨d,j⟩
  fin_cases i <;> fin_cases j <;> simp [expEndpt] at h ⊢ <;> aesop
theorem selected_original [DecidableEq E] (endpt : E → Fin 2 → V) (p : E → Fin 4 → Bool)
    (v : V) :
    selectedCount endpt p (Sum.inl v) = expandedCount endpt p v := by
  unfold selectedCount count expandedCount
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro e he
  simp [Fin.sum_univ_four, Fin.sum_univ_two, expEndpt, add_assoc]
theorem selected_private [DecidableEq E] (endpt : E → Fin 2 → V) (p : E → Fin 4 → Bool)
    (e : E) (j : Fin 3) :
    selectedCount endpt p (Sum.inr (e,j)) =
      bit (p e j.castSucc) + bit (p e j.succ) := by
  unfold selectedCount count
  rw [Fintype.sum_prod_type]
  fin_cases j <;> simp [Fin.sum_univ_four, Fin.sum_univ_two, expEndpt, add_assoc, Finset.sum_add_distrib, eq_comm] <;> ac_rfl
theorem actual_factor_feasible_iff [DecidableEq E] (endpt : E → Fin 2 → V)
    (neg : E → Bool) (target : V → ℕ) :
    (∃ x, valid neg x ∧ ∀ v, count endpt x v = target v) ↔
    (∃ p, (∀ v, selectedCount endpt p (Sum.inl v) = target v) ∧
      ∀ e, selectedCount endpt p (Sum.inr (e,0)) ∈ ({0,2} : Finset ℕ) ∧
           selectedCount endpt p (Sum.inr (e,1)) ∈ (if neg e then ({0,2} : Finset ℕ) else {1}) ∧
           selectedCount endpt p (Sum.inr (e,2)) ∈ ({0,2} : Finset ℕ)) := by
  rw [factor_feasible_iff]
  constructor <;> rintro ⟨p,h₁,h₂⟩ <;> refine ⟨p, ?_, ?_⟩
  · simpa only [selected_original] using h₂
  · intro e
    simpa [selected_private, gadget] using h₁ e
  · intro e
    simpa [selected_private, gadget] using h₂ e
  · simpa only [selected_original] using h₁

end SignedDefect

#print axioms SignedDefect.bit
#print axioms SignedDefect.count
#print axioms SignedDefect.degree
#print axioms SignedDefect.valid
#print axioms SignedDefect.total_count
#print axioms SignedDefect.total_degree
#print axioms SignedDefect.signed_edge_parity
#print axioms SignedDefect.global_parity
#print axioms SignedDefect.defective
#print axioms SignedDefect.local_defect_parity
#print axioms SignedDefect.defect_count_parity
#print axioms SignedDefect.extend
#print axioms SignedDefect.gadget
#print axioms SignedDefect.gadget_iff
#print axioms SignedDefect.extend_gadget
#print axioms SignedDefect.extend_first
#print axioms SignedDefect.extend_last
#print axioms SignedDefect.gadget_unique
#print axioms SignedDefect.expandedCount
#print axioms SignedDefect.restrict
#print axioms SignedDefect.expandedCount_eq
#print axioms SignedDefect.factor_feasible_iff
#print axioms SignedDefect.trailAssign
#print axioms SignedDefect.compatibleTrail
#print axioms SignedDefect.trailAssign_valid
#print axioms SignedDefect.trailAssign_unique
#print axioms SignedDefect.advance
#print axioms SignedDefect.negParity
#print axioms SignedDefect.advance_parity
#print axioms SignedDefect.trail_endpoint
#print axioms SignedDefect.open_trail_root_parity
#print axioms SignedDefect.expEndpt
#print axioms SignedDefect.selectedCount
#print axioms SignedDefect.exp_loopless
#print axioms SignedDefect.exp_edge_injective
#print axioms SignedDefect.selected_original
#print axioms SignedDefect.selected_private
#print axioms SignedDefect.actual_factor_feasible_iff
