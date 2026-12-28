import Mathlib.Data.Finset.Card
import Mathlib.Logic.Relation
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Tactic

namespace GridCycle
open Finset Relation
noncomputable section

abbrev Point (m n : ℕ) := Fin m × Fin n

def Adj {m n : ℕ} (x y : Point m n) : Prop :=
  (x.1.val=y.1.val ∧ (x.2.val+1=y.2.val ∨ y.2.val+1=x.2.val)) ∨
  (x.2.val=y.2.val ∧ (x.1.val+1=y.1.val ∨ y.1.val+1=x.1.val))

instance {m n : ℕ} : DecidableRel (Adj : Point m n→Point m n→Prop) :=
  fun x y=>by unfold Adj; infer_instance

def EdgeIn {m n : ℕ} (S : Set (Point m n)) (x y : Point m n) : Prop :=
  x∈S ∧ y∈S ∧ Adj x y

def ConnectedIn {m n : ℕ} (S : Set (Point m n)) :=
  ReflTransGen (EdgeIn S)

-- Connected-neighbor characterization of adding the only missing cycle vertex.
def Closed {m n : ℕ} (S : Set (Point m n)) : Prop :=
  ∀ v x y,x≠y → x∈S → y∈S → Adj v x → Adj v y →
    ConnectedIn S x y → v∈S

def Hull {m n : ℕ} (T : Finset (Point m n)) (v : Point m n) : Prop :=
  ∀ S : Set (Point m n), (T : Set (Point m n))⊆S → Closed S → v∈S

theorem hull_mono {m n : ℕ} {A B : Finset (Point m n)} {v : Point m n} (h : A⊆B) :
    Hull A v → Hull B v := by
  intro hh S hs hc
  exact hh S (fun x hx=>hs (h hx)) hc

theorem closed_square_add {m n : ℕ} {S : Set (Point m n)} (hc : Closed S)
    {v x y z : Point m n} (hx : x∈S) (hy : y∈S) (hz : z∈S)
    (hne : x≠y) (h1 : Adj v x) (h2 : Adj v y) (h3 : Adj x z) (h4 : Adj z y) :
    v∈S := by
  apply hc v x y hne hx hy h1 h2
  exact ReflTransGen.tail (ReflTransGen.single ⟨hx,hz,h3⟩) ⟨hz,hy,h4⟩

structure Rect where
  rlo : ℕ
  rhi : ℕ
  clo : ℕ
  chi : ℕ
  deriving DecidableEq, Repr

def Inside {m n : ℕ} (R : Rect) (x : Point m n) : Prop :=
  R.rlo≤x.1.val ∧ x.1.val≤R.rhi ∧ R.clo≤x.2.val ∧ x.2.val≤R.chi

instance {m n : ℕ} (R : Rect) (x : Point m n) : Decidable (Inside R x) := by unfold Inside; infer_instance

def rectDist (R Q : Rect) : ℕ :=
  max (R.rlo-Q.rhi) (Q.rlo-R.rhi)+max (R.clo-Q.chi) (Q.clo-R.chi)

theorem rectDist_comm (R Q : Rect) : rectDist R Q=rectDist Q R := by
  simp [rectDist,max_comm]

theorem rectDist_le_of_adj {m n : ℕ} {R Q : Rect} {x y : Point m n}
    (hx : Inside R x) (hy : Inside Q y) (h : Adj x y) :
    rectDist R Q≤1 := by
  unfold Inside at hx hy
  unfold Adj at h
  unfold rectDist
  omega

theorem outside_unique_neighbor {m n : ℕ} {R : Rect} {v x y : Point m n}
    (hv : ¬Inside R v) (hx : Inside R x) (hy : Inside R y)
    (h1 : Adj v x) (h2 : Adj v y) : x=y := by
  unfold Inside at hv hx hy
  unfold Adj at h1 h2
  apply Prod.ext
  · apply Fin.ext
    omega
  · apply Fin.ext
    omega

def Separated (Rs : List Rect) : Prop := Rs.Pairwise (fun R Q=>2≤rectDist R Q)
instance (Rs : List Rect) : Decidable (Separated Rs) := by unfold Separated; infer_instance

theorem separated_dist {Rs : List Rect} (h : Separated Rs)
    {R Q : Rect} (hR : R∈Rs) (hQ : Q∈Rs) (hne : R≠Q) :
    2≤rectDist R Q := by
  induction Rs with
  | nil => simp at hR
  | cons A Rs ih =>
    rw [Separated,List.pairwise_cons] at h
    simp only [List.mem_cons] at hR hQ
    rcases hR with rfl|hR <;> rcases hQ with rfl|hQ
    · exact False.elim (hne rfl)
    · exact h.1 _ hQ
    · rw [rectDist_comm]
      exact h.1 _ hR
    · exact ih h.2 hR hQ

def Region {m n : ℕ} (Rs : List Rect) : Set (Point m n) :=
    {x | ∃ R∈Rs,Inside R x}

instance {m n : ℕ} (Rs : List Rect) (x : Point m n) : Decidable (x∈Region Rs) := by
  unfold Region
  change Decidable (∃ R∈Rs,Inside R x)
  infer_instance

theorem adjacent_stays_rect {m n : ℕ} {Rs : List Rect} (h : Separated Rs)
    {R : Rect} (hR : R∈Rs) {x y : Point m n}
    (hx : Inside R x) (hy : y∈Region Rs) (ha : Adj x y) :
    Inside R y := by
  obtain ⟨Q,hQ,hyQ⟩ := hy
  by_cases he : R=Q
  · rwa [he]
  · have hdist := separated_dist h hR hQ he
    have hle := rectDist_le_of_adj hx hyQ ha
    omega

theorem connected_stays_rect {m n : ℕ} {Rs : List Rect} (h : Separated Rs)
    {R : Rect} (hR : R∈Rs) {x y : Point m n}
    (hx : Inside R x) (hc : ConnectedIn (Region Rs) x y) :
    Inside R y := by
  induction hc with
  | refl => exact hx
  | tail hy hz ih => exact adjacent_stays_rect h hR ih hz.2.1 hz.2.2

theorem separated_region_closed {m n : ℕ} {Rs : List Rect} (h : Separated Rs) :
    Closed (m:=m) (n:=n) (Region Rs) := by
  intro v x y hne hx hy hvx hvy hp
  by_contra hv
  obtain ⟨R,hR,hxr⟩ := hx
  have hyr := connected_stays_rect h hR hxr hp
  have hvr : ¬Inside R v := fun hh=>hv ⟨R,hR,hh⟩
  exact hne (outside_unique_neighbor hvr hxr hyr hvx hvy)

structure SquareStep (m n : ℕ) where
  v : Point m n
  x : Point m n
  y : Point m n
  z : Point m n

def ValidStep {m n : ℕ} (S : Finset (Point m n)) (a : SquareStep m n) : Prop :=
  a.x∈S ∧ a.y∈S ∧ a.z∈S ∧ a.x≠a.y ∧
  Adj a.v a.x ∧ Adj a.v a.y ∧ Adj a.x a.z ∧ Adj a.z a.y

instance {m n : ℕ} (S : Finset (Point m n)) (a : SquareStep m n) : Decidable (ValidStep S a) := by
  unfold ValidStep
  infer_instance

def ValidSteps {m n : ℕ} (S : Finset (Point m n)) : List (SquareStep m n) → Prop
  | [] => True
  | a::as => ValidStep S a ∧ ValidSteps (insert a.v S) as

instance {m n : ℕ} (S : Finset (Point m n)) (as : List (SquareStep m n)) :
    Decidable (ValidSteps S as) := by
  induction as generalizing S with
  | nil => simp [ValidSteps]; infer_instance
  | cons a as ih =>
    rw [ValidSteps]
    exact @instDecidableAnd _ _ (inferInstance : Decidable (ValidStep S a)) (ih _)

def finish {m n : ℕ} (S : Finset (Point m n)) (as : List (SquareStep m n)) : Finset (Point m n) :=
  as.foldl (fun T a=>insert a.v T) S

theorem validSteps_generate {m n : ℕ} {T : Finset (Point m n)}
    {as : List (SquareStep m n)} (hs : ValidSteps T as) {S : Set (Point m n)}
    (hT : (T : Set (Point m n))⊆S) (hc : Closed S) :
    ((finish T as : Finset (Point m n)) : Set (Point m n))⊆S := by
  induction as generalizing T with
  | nil => exact hT
  | cons a as ih =>
    obtain ⟨⟨hx,hy,hz,hne,h1,h2,h3,h4⟩,hs'⟩ := hs
    have ha := closed_square_add hc (hT hx) (hT hy) (hT hz) hne h1 h2 h3 h4
    apply ih hs' _
    intro v hv
    rcases mem_insert.1 hv with rfl|hv
    · exact ha
    · exact hT hv

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

def seed : Fin 16→Point 8 8 := ![(4,7),(7,4),(5,1),(4,0),(7,5),(5,2),(5,6),(4,6),(2,0),(6,7),(3,2),(2,3),(4,2),(1,5),(4,5),(0,3)]
def base : Finset (Point 8 8) := univ.image seed
def pivot : Point 8 8 := (2,5)
def anti : Point 8 8 := (0,0)

def rows : Fin 16→List Rect := ![
  [⟨7,7,4,5⟩,⟨2,5,0,3⟩,⟨4,5,5,6⟩,⟨6,6,7,7⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,5,7⟩,⟨2,5,0,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,4,7⟩,⟨4,4,0,0⟩,⟨3,5,2,2⟩,⟨2,2,0,0⟩,⟨2,2,3,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,4,7⟩,⟨3,5,1,2⟩,⟨2,2,0,0⟩,⟨2,2,3,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,6,5,7⟩,⟨7,7,4,4⟩,⟨2,5,0,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,4,7⟩,⟨5,5,1,1⟩,⟨4,4,0,0⟩,⟨2,2,0,0⟩,⟨3,4,2,2⟩,⟨2,2,3,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,4,5,7⟩,⟨7,7,4,5⟩,⟨2,5,0,3⟩,⟨6,6,7,7⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,4,7,7⟩,⟨7,7,4,5⟩,⟨2,5,0,3⟩,⟨5,5,6,6⟩,⟨6,6,7,7⟩,⟨1,2,5,5⟩,⟨4,4,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,4,7⟩,⟨3,5,0,2⟩,⟨2,2,3,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,5,5,7⟩,⟨7,7,4,5⟩,⟨2,5,0,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,4,7⟩,⟨4,5,0,2⟩,⟨2,2,0,0⟩,⟨2,2,3,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,4,7⟩,⟨2,5,0,2⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨4,7,4,7⟩,⟨5,5,1,2⟩,⟨4,4,0,0⟩,⟨2,2,0,0⟩,⟨3,3,2,2⟩,⟨2,2,3,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨2,7,0,7⟩,⟨0,0,3,3⟩],
  [⟨4,6,6,7⟩,⟨7,7,4,5⟩,⟨2,5,0,3⟩,⟨1,2,5,5⟩,⟨0,0,3,3⟩],
  [⟨1,7,0,7⟩]]

def steps : List (SquareStep 8 8) := [
  ⟨(4,1),(4,2),(5,1),(5,2)⟩,
  ⟨(5,5),(4,5),(5,6),(4,6)⟩,
  ⟨(5,7),(4,7),(5,6),(4,6)⟩,
  ⟨(6,6),(5,6),(6,7),(5,7)⟩,
  ⟨(3,1),(3,2),(4,1),(4,2)⟩,
  ⟨(5,0),(4,0),(5,1),(4,1)⟩,
  ⟨(6,5),(5,5),(6,6),(5,6)⟩,
  ⟨(6,4),(6,5),(7,4),(7,5)⟩,
  ⟨(7,6),(6,6),(7,5),(6,5)⟩,
  ⟨(7,7),(6,7),(7,6),(6,6)⟩,
  ⟨(3,0),(3,1),(4,0),(4,1)⟩,
  ⟨(5,4),(5,5),(6,4),(6,5)⟩,
  ⟨(2,1),(2,0),(3,1),(3,0)⟩,
  ⟨(2,2),(2,1),(3,2),(3,1)⟩,
  ⟨(3,3),(2,3),(3,2),(2,2)⟩,
  ⟨(4,3),(3,3),(4,2),(3,2)⟩,
  ⟨(5,3),(4,3),(5,2),(4,2)⟩,
  ⟨(4,4),(4,3),(5,4),(5,3)⟩,
  ⟨(6,3),(5,3),(6,4),(5,4)⟩,
  ⟨(7,3),(6,3),(7,4),(6,4)⟩,
  ⟨(3,4),(3,3),(4,4),(4,3)⟩,
  ⟨(3,5),(3,4),(4,5),(4,4)⟩,
  ⟨(3,6),(3,5),(4,6),(4,5)⟩,
  ⟨(3,7),(3,6),(4,7),(4,6)⟩,
  ⟨(6,2),(5,2),(6,3),(5,3)⟩,
  ⟨(7,2),(6,2),(7,3),(6,3)⟩,
  ⟨(2,4),(2,3),(3,4),(3,3)⟩,
  ⟨(2,5),(2,4),(3,5),(3,4)⟩,
  ⟨(2,6),(2,5),(3,6),(3,5)⟩,
  ⟨(2,7),(2,6),(3,7),(3,6)⟩,
  ⟨(6,1),(5,1),(6,2),(5,2)⟩,
  ⟨(7,1),(6,1),(7,2),(6,2)⟩,
  ⟨(1,4),(1,5),(2,4),(2,5)⟩,
  ⟨(1,6),(1,5),(2,6),(2,5)⟩,
  ⟨(1,7),(1,6),(2,7),(2,6)⟩,
  ⟨(6,0),(5,0),(6,1),(5,1)⟩,
  ⟨(7,0),(6,0),(7,1),(6,1)⟩,
  ⟨(1,3),(1,4),(2,3),(2,4)⟩,
  ⟨(0,4),(0,3),(1,4),(1,3)⟩,
  ⟨(0,5),(0,4),(1,5),(1,4)⟩,
  ⟨(0,6),(0,5),(1,6),(1,5)⟩,
  ⟨(0,7),(0,6),(1,7),(1,6)⟩,
  ⟨(1,2),(1,3),(2,2),(2,3)⟩,
  ⟨(0,2),(0,3),(1,2),(1,3)⟩,
  ⟨(1,1),(1,2),(2,1),(2,2)⟩,
  ⟨(0,1),(0,2),(1,1),(1,2)⟩,
  ⟨(1,0),(1,1),(2,0),(2,1)⟩,
  ⟨(0,0),(0,1),(1,0),(1,1)⟩]

theorem seed_injective : Function.Injective seed := by decide

theorem base_card : base.card=16 := by
  rw [base,card_image_of_injective _ seed_injective,card_univ,Fintype.card_fin]

theorem pivot_not_seed : pivot∉base := by decide
theorem anti_not_seed : anti∉base := by decide
theorem pivot_ne_anti : pivot≠anti := by decide

theorem rows_separated : ∀ i,Separated (rows i) := by decide
theorem rows_cover : ∀ i j,i≠j → seed j∈Region (rows i) := by decide
theorem rows_pivot : ∀ i,pivot∈Region (rows i) := by decide
theorem rows_exclude_anti : ∀ i,anti∉Region (rows i) := by decide

theorem steps_valid : ValidSteps base steps := by decide
theorem steps_full : finish base steps=univ := by decide

theorem base_full_hull (v : Point 8 8) : Hull base v := by
  intro S hS hc
  have hh := validSteps_generate steps_valid hS hc
  rw [steps_full] at hh
  exact hh (mem_univ _)

theorem base_resistant_hull : ∀ a∈base,¬Hull (insert pivot (base.erase a)) anti := by
  intro a ha hh
  obtain ⟨i,_,rfl⟩ := mem_image.1 ha
  apply rows_exclude_anti i
  apply hh (Region (rows i)) _ (separated_region_closed (rows_separated i))
  intro v hv
  rcases mem_insert.1 hv with rfl|hv
  · exact rows_pivot i
  · obtain ⟨hne,hv⟩ := mem_erase.1 hv
    obtain ⟨j,_,rfl⟩ := mem_image.1 hv
    exact rows_cover i j (fun he=>hne (he ▸ rfl))

def CIndependent {m n : ℕ} (S : Finset (Point m n)) : Prop :=
  ∃ q,Hull S q ∧ ∀ a∈S,¬Hull (S.erase a) q

def PivotResistant {m n : ℕ} (T : Finset (Point m n)) (p q : Point m n) : Prop :=
  p∉T ∧ Hull T q ∧ ∀ a∈T,¬Hull (insert p (T.erase a)) q

def EIndependent {m n : ℕ} (S : Finset (Point m n)) : Prop :=
  S.card=1 ∨ ∃ p∈S,∃ q,Hull (S.erase p) q ∧
    ∀ a∈S.erase p,¬Hull (S.erase a) q

theorem resistant_CIndependent {m n : ℕ} {T : Finset (Point m n)} {p q : Point m n}
    (h : PivotResistant T p q) : CIndependent T := by
  refine ⟨q,h.2.1,?_⟩
  intro a ha hh
  exact h.2.2 a ha (hull_mono (subset_insert _ _) hh)

theorem resistant_EIndependent {m n : ℕ} {T : Finset (Point m n)} {p q : Point m n}
    (h : PivotResistant T p q) : EIndependent (insert p T) := by
  right
  refine ⟨p,mem_insert_self _ _,q,?_,?_⟩
  · simpa [h.1] using h.2.1
  · intro a ha
    have he : (insert p T).erase p=T := by simp [h.1]
    rw [he] at ha
    have hp : p≠a := fun he=>h.1 (he ▸ ha)
    rw [erase_insert_of_ne hp]
    exact h.2.2 a ha

theorem base_pivot_resistant : PivotResistant base pivot anti :=
  ⟨pivot_not_seed,base_full_hull anti,base_resistant_hull⟩

theorem grid_counterexample :
    ∃ T S : Finset (Point 8 8),T.card=16 ∧ CIndependent T ∧ S.card=17 ∧ EIndependent S := by
  refine ⟨base,insert pivot base,base_card,resistant_CIndependent base_pivot_resistant,?_,
    resistant_EIndependent base_pivot_resistant⟩
  rw [card_insert_of_notMem pivot_not_seed,base_card]

section ActualCycles
open SimpleGraph
theorem adj_symm {m n : ℕ} {x y : Point m n} (h : Adj x y) : Adj y x := by
  unfold Adj at *
  omega

theorem adj_ne {m n : ℕ} {x y : Point m n} (h : Adj x y) : x≠y := by
  rintro rfl
  unfold Adj at h
  omega

def gridGraph (m n : ℕ) : SimpleGraph (Point m n) where
  Adj := Adj
  symm := fun _ _=>adj_symm
  loopless := ⟨fun _ h=>adj_ne h rfl⟩

def insideGraph {m n : ℕ} (S : Set (Point m n)) : SimpleGraph (Point m n) where
  Adj := EdgeIn S
  symm := fun _ _ h=>⟨h.2.1,h.1,adj_symm h.2.2⟩
  loopless := ⟨fun _ h=>adj_ne h.2.2 rfl⟩

theorem insideGraph_le {m n : ℕ} (S : Set (Point m n)) :
    insideGraph S ≤ gridGraph m n := fun _ _ h=>h.2.2

theorem connected_iff_reachable {m n : ℕ} (S : Set (Point m n)) (x y : Point m n) :
    ConnectedIn S x y ↔ (insideGraph S).Reachable x y := by
  exact ((insideGraph S).reachable_iff_reflTransGen x y).symm

theorem inside_walk_support {m n : ℕ} {S : Set (Point m n)} {x y : Point m n}
    (w : (insideGraph S).Walk x y) (hx : x∈S) : ∀ z∈w.support,z∈S := by
  induction w with
  | nil => simpa using hx
  | cons ha w ih =>
    intro z hz
    rw [Walk.support_cons,List.mem_cons] at hz
    rcases hz with rfl|hz
    · exact ha.1
    · exact ih ha.2.1 z hz

theorem walk_support_connected {m n : ℕ} {S : Set (Point m n)} {x y : Point m n}
    (w : (gridGraph m n).Walk x y) (hs : ∀ z∈w.support,z∈S) :
    ConnectedIn S x y := by
  induction w with
  | nil => exact ReflTransGen.refl
  | @cons u v w ha p ih =>
    have hx := hs u (by simp)
    have hy := hs v (by simp [Walk.start_mem_support])
    have hw : ∀ z∈p.support,z∈S := by intro z hz; exact hs z (by simp [hz])
    exact ReflTransGen.head ⟨hx,hy,ha⟩ (ih hw)

def ActualCycleClosed {m n : ℕ} (S : Set (Point m n)) : Prop :=
  ∀ v : Point m n,∀ w : (gridGraph m n).Walk v v,
    w.IsCycle → (∀ z∈w.support,z≠v → z∈S) → v∈S

theorem actual_cycle_closed_implies_closed {m n : ℕ} {S : Set (Point m n)}
    (hc : ActualCycleClosed S) : Closed S := by
  intro v x y hxy hx hy hvx hvy hconn
  by_contra hv
  classical
  obtain ⟨w,hw⟩ := ((connected_iff_reachable S x y).1 hconn).exists_isPath
  have hs := inside_walk_support w hx
  let p := w.mapLe (insideGraph_le S)
  have hps : ∀ z∈p.support,z∈S := by
    intro z hz
    dsimp [p] at hz
    rw [Walk.support_mapLe_eq_support] at hz
    exact hs z hz
  have hp : p.IsPath := by
    rw [Walk.isPath_def]
    dsimp [p]
    rw [Walk.support_mapLe_eq_support]
    exact hw.support_nodup
  have hvp : v∉p.support := fun hh=>hv (hps v hh)
  have hyv : (gridGraph m n).Adj y v := adj_symm hvy
  let q:=p.concat hyv
  have hq : q.IsPath := hp.concat hvp hyv
  have he : s(v,x)∉q.edges := by
    dsimp [q]
    rw [Walk.edges_concat,List.concat_eq_append,List.mem_append,List.mem_singleton]
    intro h
    rcases h with h|h
    · exact hvp (p.fst_mem_support_of_mem_edges h)
    · have hh := (Sym2.mk_eq_mk_iff (p:=(v,x)) (q:=(y,v))).1 h
      rcases hh with h|h
      · exact adj_ne hvy ((Prod.mk.inj h).1)
      · exact hxy (Prod.mk.inj h).2
  have hvx' : (gridGraph m n).Adj v x := hvx
  let cyc := Walk.cons hvx' q
  have hcyc : cyc.IsCycle := (Walk.cons_isCycle_iff _ _).2 ⟨hq,he⟩
  apply hv (hc v cyc hcyc _)
  intro z hz hne
  dsimp [cyc,q] at hz
  rw [Walk.support_concat,List.mem_cons,List.mem_append,List.mem_singleton] at hz
  rcases hz with rfl|hz|rfl
  · exact False.elim (hne rfl)
  · exact hps z hz
  · exact False.elim (hne rfl)

theorem closed_implies_actual_cycle_closed {m n : ℕ} {S : Set (Point m n)}
    (hc : Closed S) : ActualCycleClosed S := by
  intro v w hcy hS
  cases w with
  | nil => simp at hcy
  | @cons _ x _ hvx p =>
    obtain ⟨hp,he⟩ := (Walk.cons_isCycle_iff p hvx).1 hcy
    cases p with
    | nil => exact False.elim (hvx.ne rfl)
    | cons h p =>
      obtain ⟨y,q,hyv,heq⟩ := p.exists_cons_eq_concat h
      rw [heq] at hp he hS
      have hps : q.IsPath := (Walk.concat_isPath_iff hyv).1 hp |>.1
      have hvq : v∉q.support := (Walk.concat_isPath_iff hyv).1 hp |>.2
      have hxy : x≠y := by
        intro h
        subst_vars
        apply he
        rw [Walk.edges_concat,List.concat_eq_append,List.mem_append]
        right
        simp [Sym2.eq_swap]
      have hqs : ∀ z∈q.support,z∈S := by
        intro z hz
        apply hS z
        · rw [Walk.support_cons,Walk.support_concat,List.mem_cons,List.mem_append]
          exact Or.inr (Or.inl hz)
        · exact fun hr=>hvq (hr ▸ hz)
      exact hc v _ _ hxy (hqs _ q.start_mem_support) (hqs _ q.end_mem_support)
        hvx (adj_symm hyv) (walk_support_connected q hqs)

theorem actual_cycle_closed_iff {m n : ℕ} (S : Set (Point m n)) :
    ActualCycleClosed S ↔ Closed S :=
  ⟨actual_cycle_closed_implies_closed,closed_implies_actual_cycle_closed⟩

def ActualHull {m n : ℕ} (T : Finset (Point m n)) (v : Point m n) : Prop :=
  ∀ S : Set (Point m n), (T : Set (Point m n))⊆S → ActualCycleClosed S → v∈S

theorem actual_hull_iff {m n : ℕ} (T : Finset (Point m n)) (v : Point m n) :
    ActualHull T v ↔ Hull T v := by
  constructor
  · intro h S hS hc
    exact h S hS (closed_implies_actual_cycle_closed hc)
  · intro h S hS hc
    exact h S hS (actual_cycle_closed_implies_closed hc)

def ActualCIndependent {m n : ℕ} (T : Finset (Point m n)) : Prop :=
  ∃ q,ActualHull T q ∧ ∀ a∈T,¬ActualHull (T.erase a) q

def ActualEIndependent {m n : ℕ} (S : Finset (Point m n)) : Prop :=
  S.card=1 ∨ ∃ p∈S,∃ q,ActualHull (S.erase p) q ∧
    ∀ a∈S.erase p,¬ActualHull (S.erase a) q

theorem actual_CIndependent_iff {m n : ℕ} (T : Finset (Point m n)) :
    ActualCIndependent T ↔ CIndependent T := by
  simp only [ActualCIndependent,CIndependent,actual_hull_iff]

theorem actual_EIndependent_iff {m n : ℕ} (T : Finset (Point m n)) :
    ActualEIndependent T ↔ EIndependent T := by
  simp only [ActualEIndependent,EIndependent,actual_hull_iff]

theorem actual_cycle_grid_counterexample :
    ∃ T S : Finset (Point 8 8),T.card=16 ∧ ActualCIndependent T ∧ S.card=17 ∧ ActualEIndependent S := by
  obtain ⟨T,S,hT,hC,hS,hE⟩ := grid_counterexample
  exact ⟨T,S,hT,(actual_CIndependent_iff T).2 hC,hS,(actual_EIndependent_iff S).2 hE⟩

theorem gridGraph_eq_box (m n : ℕ) : gridGraph m n=(pathGraph m).boxProd (pathGraph n) := by
  ext x y
  simp only [gridGraph,Adj,boxProd_adj,pathGraph_adj,Fin.ext_iff]
  tauto

theorem theorem18_false :
    ¬∀ T : Finset (Point 8 8),ActualCIndependent T → T.card≤8+8-1 := by
  intro h
  obtain ⟨T,S,hT,hC,hS,hE⟩ := actual_cycle_grid_counterexample
  have hh := h T hC
  omega

end ActualCycles
#print axioms hull_mono
#print axioms closed_square_add
#print axioms rectDist_comm
#print axioms rectDist_le_of_adj
#print axioms outside_unique_neighbor
#print axioms separated_dist
#print axioms adjacent_stays_rect
#print axioms connected_stays_rect
#print axioms separated_region_closed
#print axioms validSteps_generate
#print axioms seed_injective
#print axioms base_card
#print axioms pivot_not_seed
#print axioms anti_not_seed
#print axioms pivot_ne_anti
#print axioms rows_separated
#print axioms rows_cover
#print axioms rows_pivot
#print axioms rows_exclude_anti
#print axioms steps_valid
#print axioms steps_full
#print axioms base_full_hull
#print axioms base_resistant_hull
#print axioms resistant_CIndependent
#print axioms resistant_EIndependent
#print axioms base_pivot_resistant
#print axioms grid_counterexample
#print axioms adj_symm
#print axioms adj_ne
#print axioms insideGraph_le
#print axioms connected_iff_reachable
#print axioms inside_walk_support
#print axioms walk_support_connected
#print axioms actual_cycle_closed_implies_closed
#print axioms closed_implies_actual_cycle_closed
#print axioms actual_cycle_closed_iff
#print axioms actual_hull_iff
#print axioms actual_CIndependent_iff
#print axioms actual_EIndependent_iff
#print axioms actual_cycle_grid_counterexample
#print axioms gridGraph_eq_box
#print axioms theorem18_false

end
end GridCycle

