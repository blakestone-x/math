import Mathlib.Tactic
namespace PacketRoutingFormal
open Finset
variable {L V : Type*} [Fintype L] [DecidableEq L] [Fintype V] [DecidableEq V]

def mass (m : L → ℝ) (a : L → V) (x : V) : ℝ :=
  ∑ l, if a l=x then m l else 0

def coupling (m : L → ℝ) (a b : L → V) (x y : V) : ℝ :=
  ∑ l, if a l=x ∧ b l=y then m l else 0

omit [DecidableEq L] [Fintype V] in
theorem coupling_nonneg (m : L → ℝ) (hm : ∀ l,0 ≤ m l) (a b : L → V) (x y : V) :
    0 ≤ coupling m a b x y := by
  unfold coupling
  apply Finset.sum_nonneg
  intro l hl
  split <;> simp [hm]

omit [DecidableEq L] in
theorem mass_total (m : L → ℝ) (a : L → V) : ∑ x, mass m a x = ∑ l, m l := by
  unfold mass
  rw [Finset.sum_comm]
  simp

omit [DecidableEq L] in
theorem row_marginal (m : L → ℝ) (a b : L → V) (x : V) :
    ∑ y, coupling m a b x y = mass m a x := by
  unfold coupling mass
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l hl
  by_cases h : a l=x <;> simp [h]

omit [DecidableEq L] in
theorem col_marginal (m : L → ℝ) (a b : L → V) (y : V) :
    ∑ x, coupling m a b x y = mass m b y := by
  unfold coupling mass
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l hl
  by_cases h : b l=y <;> simp [h]

omit [DecidableEq L] in
theorem coupling_cost (m : L → ℝ) (a b : L → V) (c : V → V → ℝ) :
    (∑ x, ∑ y, coupling m a b x y * c x y) = ∑ l, m l * c (a l) (b l) := by
  unfold coupling
  simp only [Finset.sum_mul]
  have hswap : ∀ x : V, (∑ y : V, ∑ l : L, (if a l=x ∧ b l=y then m l else 0) * c x y) =
      ∑ l : L, ∑ y : V, (if a l=x ∧ b l=y then m l else 0) * c x y := fun _ => Finset.sum_comm
  simp_rw [hswap]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l hl
  simp only [ite_mul,zero_mul]
  have he : ∀ x : V, (∑ y, if a l=x ∧ b l=y then m l*c x y else 0) =
      if a l=x then m l*c x (b l) else 0 := by
    intro x
    by_cases h : a l=x <;> simp [h]
  simp_rw [he]
  simp

theorem single_move_cost (m : L → ℝ) (a : L → V) (j : L) (y : V) (c : V → V → ℝ)
    (hc : ∀ x,c x x=0) :
    (∑ x, ∑ z, coupling m a (Function.update a j y) x z * c x z) =
      m j*c (a j) y := by
  rw [coupling_cost,Finset.sum_eq_single j]
  · simp
  · intro l hl hne
    simp [Function.update_of_ne hne,hc]
  · simp

def endpoint (a : L → V) : List (L×V) → L → V
  | [] => a
  | (j,y)::ms => endpoint (Function.update a j y) ms

def routeCost (m : L → ℝ) (c : V → V → ℝ) (a : L → V) : List (L×V) → ℝ
  | [] => 0
  | (j,y)::ms => m j*c (a j) y + routeCost m c (Function.update a j y) ms

def chainCost (m : L → ℝ) (c : V → V → ℝ) (a : L → V) : List (L×V) → ℝ
  | [] => 0
  | (j,y)::ms =>
    (∑ x, ∑ z, coupling m a (Function.update a j y) x z*c x z) +
      chainCost m c (Function.update a j y) ms

theorem chain_cost_exact (m : L → ℝ) (c : V → V → ℝ) (hc : ∀ x,c x x=0)
    (a : L → V) (ms : List (L×V)) :
    chainCost m c a ms = routeCost m c a ms := by
  induction ms generalizing a with
  | nil => rfl
  | cons p ms ih =>
    obtain ⟨j,y⟩ := p
    simp only [chainCost,routeCost,single_move_cost m a j y c hc,ih]

omit [Fintype L] [Fintype V] [DecidableEq V] in
theorem endpoint_append (a : L → V) (ms ns : List (L×V)) :
    endpoint a (ms++ns) = endpoint (endpoint a ms) ns := by
  induction ms generalizing a with
  | nil => rfl
  | cons p ms ih => obtain ⟨j,y⟩ := p; exact ih _

omit [Fintype L] [Fintype V] [DecidableEq V] in
theorem route_cost_append (m : L → ℝ) (c : V → V → ℝ) (a : L → V) (ms ns : List (L×V)) :
    routeCost m c a (ms++ns) = routeCost m c a ms + routeCost m c (endpoint a ms) ns := by
  induction ms generalizing a with
  | nil => simp [routeCost,endpoint]
  | cons p ms ih =>
    obtain ⟨j,y⟩ := p
    simp only [List.cons_append,routeCost,endpoint,ih,add_assoc]

def pathEnd (x : V) : List V → V
  | [] => x
  | y::ys => pathEnd y ys

def pathCost (c : V → V → ℝ) (x : V) : List V → ℝ
  | [] => 0
  | y::ys => c x y + pathCost c y ys

def tag (j : L) (path : List V) : List (L×V) := path.map (fun y => (j,y))

omit [Fintype L] [Fintype V] [DecidableEq V] in
theorem tagged_endpoint (a : L → V) (j : L) (path : List V) :
    endpoint a (tag j path) = Function.update a j (pathEnd (a j) path) := by
  induction path generalizing a with
  | nil =>
    funext l
    by_cases h : l=j <;> simp [endpoint,tag,pathEnd,h]
  | cons y ys ih =>
    simp only [tag,List.map_cons,endpoint,pathEnd]
    rw [← tag,ih]
    funext l
    by_cases h : l=j <;> simp [h]

omit [Fintype L] [Fintype V] [DecidableEq V] in
theorem tagged_cost (m : L → ℝ) (c : V → V → ℝ) (a : L → V) (j : L) (path : List V) :
    routeCost m c a (tag j path) = m j*pathCost c (a j) path := by
  induction path generalizing a with
  | nil => simp [tag,routeCost,pathCost]
  | cons y ys ih =>
    simp only [tag,List.map_cons,routeCost,pathCost]
    rw [← tag,ih]
    simp [mul_add]

def schedule (path : L → List V) (order : List L) : List (L×V) :=
  order.flatMap (fun j => tag j (path j))

omit [Fintype L] [Fintype V] [DecidableEq V] in
theorem schedule_endpoint (a : L → V) (path : L → List V) (order : List L)
    (h : order.Nodup) (j : L) :
    endpoint a (schedule path order) j =
      if j∈order then pathEnd (a j) (path j) else a j := by
  induction order generalizing a with
  | nil => simp [schedule,endpoint]
  | cons k ks ih =>
    rw [schedule,List.flatMap_cons,endpoint_append,tagged_endpoint,← schedule,ih _ (List.nodup_cons.mp h).2]
    by_cases hj : j=k
    · subst j
      simp [(List.nodup_cons.mp h).1]
    · simp only [List.mem_cons, hj, false_or,Function.update_of_ne hj]

omit [Fintype L] [Fintype V] [DecidableEq V] in
theorem schedule_cost (m : L → ℝ) (c : V → V → ℝ) (a : L → V)
    (path : L → List V) (order : List L) (h : order.Nodup) :
    routeCost m c a (schedule path order) =
      (order.map (fun j => m j*pathCost c (a j) (path j))).sum := by
  induction order generalizing a with
  | nil => rfl
  | cons k ks ih =>
    rw [schedule,List.flatMap_cons,route_cost_append,tagged_cost,tagged_endpoint,← schedule,ih _ (List.nodup_cons.mp h).2]
    simp only [List.map_cons,List.sum_cons,add_right_inj]
    congr 1
    apply List.map_congr_left
    intro j hj
    have hne : j≠k := fun he => (List.nodup_cons.mp h).1 (he ▸ hj)
    rw [Function.update_of_ne hne]

theorem finite_packet_routing (m : L → ℝ) (c : V → V → ℝ)
    (hc : ∀ x,c x x=0) (a b : L → V) (path : L → List V)
    (hpath : ∀ j,pathEnd (a j) (path j)=b j) :
    ∃ ms : List (L×V), endpoint a ms=b ∧
      chainCost m c a ms = ∑ j, m j*pathCost c (a j) (path j) := by
  let order := (Finset.univ : Finset L).toList
  have hn := Finset.nodup_toList (Finset.univ : Finset L)
  refine ⟨schedule path order,?_,?_⟩
  · funext j
    rw [schedule_endpoint a path order hn]
    simp [order,hpath]
  · rw [chain_cost_exact m c hc,schedule_cost m c a path order hn]
    rw [← List.sum_toFinset _ hn]
    simp

section MatrixPackets
variable {W : Type*} [Fintype W] [DecidableEq W]

def originalPackets (pi : W → W → ℝ) : W × W → ℝ := fun xy => pi xy.1 xy.2

theorem original_rows (pi : W → W → ℝ) (x : W) :
    mass (originalPackets pi) Prod.fst x = ∑ y, pi x y := by
  unfold mass originalPackets
  rw [← Finset.univ_product_univ,Finset.sum_product]
  have he : ∀ a : W, (∑ b : W, if a=x then pi a b else 0) =
      if a=x then ∑ b, pi a b else 0 := by
    intro a; by_cases h : a=x <;> simp [h]
  simp_rw [he]
  simp

theorem original_cols (pi : W → W → ℝ) (y : W) :
    mass (originalPackets pi) Prod.snd y = ∑ x, pi x y := by
  unfold mass originalPackets
  rw [← Finset.univ_product_univ,Finset.sum_product]
  simp

theorem matrix_coupling_routing (pi : W → W → ℝ) (c : W → W → ℝ)
    (hc : ∀ x,c x x=0) (path : W×W → List W)
    (hp : ∀ xy,pathEnd xy.1 (path xy)=xy.2) :
    ∃ ms : List ((W×W)×W), endpoint Prod.fst ms=Prod.snd ∧
      (∀ x,mass (originalPackets pi) Prod.fst x = ∑ y,pi x y) ∧
      (∀ y,mass (originalPackets pi) (endpoint Prod.fst ms) y = ∑ x, pi x y) ∧
      chainCost (originalPackets pi) c Prod.fst ms =
        ∑ x : W, ∑ y : W, pi x y * pathCost c x (path (x,y)) := by
  obtain ⟨ms,he,hcst⟩ := finite_packet_routing (originalPackets pi) c hc Prod.fst Prod.snd path hp
  refine ⟨ms,he,original_rows pi,?_,?_⟩
  · rw [he]
    exact original_cols pi
  · rw [hcst,← Finset.univ_product_univ,Finset.sum_product]
    rfl

end MatrixPackets

end PacketRoutingFormal
#print axioms PacketRoutingFormal.coupling_nonneg
#print axioms PacketRoutingFormal.mass_total
#print axioms PacketRoutingFormal.row_marginal
#print axioms PacketRoutingFormal.col_marginal
#print axioms PacketRoutingFormal.coupling_cost
#print axioms PacketRoutingFormal.single_move_cost
#print axioms PacketRoutingFormal.chain_cost_exact
#print axioms PacketRoutingFormal.endpoint_append
#print axioms PacketRoutingFormal.route_cost_append
#print axioms PacketRoutingFormal.tagged_endpoint
#print axioms PacketRoutingFormal.tagged_cost
#print axioms PacketRoutingFormal.schedule_endpoint
#print axioms PacketRoutingFormal.schedule_cost
#print axioms PacketRoutingFormal.finite_packet_routing
#print axioms PacketRoutingFormal.original_rows
#print axioms PacketRoutingFormal.original_cols
#print axioms PacketRoutingFormal.matrix_coupling_routing
