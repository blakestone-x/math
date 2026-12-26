import TriangleExtremal
import TriangleStructure
import Mathlib.Order.Preorder.Finite
open scoped BigOperators
namespace TriangleBridge
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (G H : SimpleGraph V) [DecidableRel G.Adj] [DecidableRel H.Adj]
def part8 (cl : V → Fin 8) (i : Fin 8) : Finset V := Finset.univ.filter fun v => cl v = i
def size8 (cl : V → Fin 8) (i : Fin 8) : ℤ := (part8 cl i).card

theorem representative (cl : V → Fin 8) (hs : Function.Surjective cl) (v : V) :
    ∃ e : Fin 8 ↪ V, (∀ i, cl (e i)=i) ∧ v ∈ Set.range e := by
  classical
  let f : Fin 8 → V := fun i => if i = cl v then v else Classical.choose (hs i)
  have hf : ∀ i, cl (f i)=i := by
    intro i
    by_cases hi : i = cl v
    · simp [f, hi]
    · simp [f, hi, Classical.choose_spec (hs i)]
  have hinj : Function.Injective f := by
    intro i j hij
    rw [← hf i,← hf j,hij]
  exact ⟨⟨f,hinj⟩,hf,⟨cl v,by simp [f]⟩⟩

theorem m8_adj_neighbors (i j : Fin 8) :
    TriangleStructure.m8Adj i j = true ↔
    j = TriangleM8.prev i ∨ j = TriangleM8.next i ∨ j = TriangleM8.opp i := by
  fin_cases i <;> fin_cases j <;> decide

theorem full_m8_degree (cl : V → Fin 8) (h : ∀ v w, H.Adj v w ↔ TriangleStructure.m8Adj (cl v) (cl w) = true) (v : V) :
    (H.degree v : ℤ) = size8 cl (TriangleM8.prev (cl v)) + size8 cl (TriangleM8.next (cl v)) + size8 cl (TriangleM8.opp (cl v)) := by
  classical
  have hne1 : TriangleM8.prev (cl v) ≠ TriangleM8.next (cl v) := by generalize cl v = i; fin_cases i <;> decide
  have hne2 : TriangleM8.prev (cl v) ≠ TriangleM8.opp (cl v) := by generalize cl v = i; fin_cases i <;> decide
  have hne3 : TriangleM8.next (cl v) ≠ TriangleM8.opp (cl v) := by generalize cl v = i; fin_cases i <;> decide
  let s := part8 cl (TriangleM8.prev (cl v))
  let t := part8 cl (TriangleM8.next (cl v))
  let u := part8 cl (TriangleM8.opp (cl v))
  have heq : H.neighborFinset v = s ∪ t ∪ u := by
    ext w
    simp [s,t,u,part8,h,m8_adj_neighbors]
  have hd1 : Disjoint s t := Finset.disjoint_left.mpr (by
    intro x hx hy
    simp [s,t,part8] at hx hy
    exact hne1 (hx.symm.trans hy))
  have hd2 : Disjoint (s ∪ t) u := Finset.disjoint_left.mpr (by
    intro x hx hy
    simp [s,t,u,part8] at hx hy
    rcases hx with hx|hx
    · exact hne2 (hx.symm.trans hy)
    · exact hne3 (hx.symm.trans hy))
  rw [← SimpleGraph.card_neighborFinset_eq_degree,heq,Finset.card_union_of_disjoint hd2,Finset.card_union_of_disjoint hd1]
  push_cast
  rfl

theorem class_sum (cl : V → Fin 8) (f : Fin 8 → ℤ) :
    (∑ i, size8 cl i * f i) = ∑ v, f (cl v) := by
  classical
  simp only [size8, part8, Finset.card_eq_sum_ones, Nat.cast_sum, Finset.sum_mul, Finset.sum_filter]
  rw [Finset.sum_comm]
  simp

theorem m8_blowup_excluded (hle : G ≤ H) (cl : V → Fin 8) (hs : Function.Surjective cl)
    (h : ∀ v w, H.Adj v w ↔ TriangleStructure.m8Adj (cl v) (cl w) = true)
    (hf : H.CliqueFree 3) (d : ℕ)
    (hdeg : ∀ v, G.degree v ≤ d)
    (heq : 8*d = 3*Fintype.card V + TriangleStructure.deficiency G d)
    (hT : (5*d : ℤ) - 2*Fintype.card V = -3)
    (hDpos : 0 < TriangleStructure.deficiency G d) : False := by
  classical
  have hdegEq : ∀ v, G.degree v = H.degree v := by
    intro v
    obtain ⟨e,he,⟨i,hi⟩⟩ := representative cl hs v
    have he' : ∀ a b, TriangleStructure.m8Adj a b = true → H.Adj (e a) (e b) := by
      intro a b hab
      exact (h _ _).mpr (by simpa only [he] using hab)
    have hh := (TriangleStructure.m8DeficiencySaturation G H hle e d hdeg hf he' heq).2 i
    change e i = v at hi
    rw [hi] at hh
    exact hh
  let A := size8 cl
  let δ : Fin 8 → ℤ := fun i => d - (A (TriangleM8.prev i)+A (TriangleM8.next i)+A (TriangleM8.opp i))
  have hδpoint : ∀ v, δ (cl v) = (d : ℤ) - G.degree v := by
    intro v
    rw [hdegEq v,full_m8_degree H cl h v]
  have hδ : ∀ i, 0 ≤ δ i := by
    intro i
    obtain ⟨v,hv⟩ := hs i
    rw [← hv,hδpoint]
    exact sub_nonneg.mpr (by exact_mod_cast hdeg v)
  have hsumA : (∑ i, A i) = Fintype.card V := by
    have hh := class_sum cl (fun _ => 1)
    simp [A] at hh ⊢
    exact hh
  have hsumδ : (∑ i, δ i) = (TriangleStructure.deficiency G d : ℤ) := by
    rw [TriangleM8.sum8]
    have hh := hsumA
    rw [TriangleM8.sum8] at hh
    simp only [δ,TriangleM8.prev0,TriangleM8.next0,TriangleM8.opp0,
      TriangleM8.prev1,TriangleM8.next1,TriangleM8.opp1,
      TriangleM8.prev2,TriangleM8.next2,TriangleM8.opp2,
      TriangleM8.prev3,TriangleM8.next3,TriangleM8.opp3,
      TriangleM8.prev4,TriangleM8.next4,TriangleM8.opp4,
      TriangleM8.prev5,TriangleM8.next5,TriangleM8.opp5,
      TriangleM8.prev6,TriangleM8.next6,TriangleM8.opp6,
      TriangleM8.prev7,TriangleM8.next7,TriangleM8.opp7]
    have heq' : (8*d : ℤ) = 3*Fintype.card V + TriangleStructure.deficiency G d := by exact_mod_cast heq
    linarith
  have hw : (∑ i, A i * δ i) = (TriangleStructure.deficiency G d : ℤ) := by
    rw [show (∑ i,A i*δ i) = ∑ v, δ (cl v) from class_sum cl δ]
    unfold TriangleStructure.deficiency
    push_cast
    apply Finset.sum_congr rfl
    intro v hv
    rw [hδpoint, Nat.cast_sub (hdeg v)]
  have heq' : (8*d : ℤ) = 3*Fintype.card V + TriangleStructure.deficiency G d := by exact_mod_cast heq
  exact TriangleM8.endpoint_impossible A δ d (Fintype.card V) (TriangleStructure.deficiency G d) hδ hsumδ hw
    (fun i => by simp only [δ]; ring) hT (by linarith) (by exact_mod_cast hDpos)
def andrasPos (k : ℕ) (i : Fin 8) : ℕ := ![0,k,2*k,1,k+1,2*k+1,k-1,2*k-1] i

def andrasAdjacent (k a b : ℕ) : Prop :=
  (a+k ≤ b ∧ b ≤ a+2*k-1) ∨ (b+k ≤ a ∧ a ≤ b+2*k-1)

theorem andrasPos_bound (k : ℕ) (hk : 3 ≤ k) (i : Fin 8) : andrasPos k i < 3*k-1 := by
  fin_cases i <;> simp [andrasPos] <;> omega

theorem andrasPos_injective (k : ℕ) (hk : 3 ≤ k) : Function.Injective (andrasPos k) := by
  intro i j h
  fin_cases i <;> fin_cases j
  · rfl
  · change 0 = k at h
    omega
  · change 0 = 2*k at h
    omega
  · change 0 = 1 at h
    omega
  · change 0 = k+1 at h
    omega
  · change 0 = 2*k+1 at h
    omega
  · change 0 = k-1 at h
    omega
  · change 0 = 2*k-1 at h
    omega
  · change k = 0 at h
    omega
  · rfl
  · change k = 2*k at h
    omega
  · change k = 1 at h
    omega
  · change k = k+1 at h
    omega
  · change k = 2*k+1 at h
    omega
  · change k = k-1 at h
    omega
  · change k = 2*k-1 at h
    omega
  · change 2*k = 0 at h
    omega
  · change 2*k = k at h
    omega
  · rfl
  · change 2*k = 1 at h
    omega
  · change 2*k = k+1 at h
    omega
  · change 2*k = 2*k+1 at h
    omega
  · change 2*k = k-1 at h
    omega
  · change 2*k = 2*k-1 at h
    omega
  · change 1 = 0 at h
    omega
  · change 1 = k at h
    omega
  · change 1 = 2*k at h
    omega
  · rfl
  · change 1 = k+1 at h
    omega
  · change 1 = 2*k+1 at h
    omega
  · change 1 = k-1 at h
    omega
  · change 1 = 2*k-1 at h
    omega
  · change k+1 = 0 at h
    omega
  · change k+1 = k at h
    omega
  · change k+1 = 2*k at h
    omega
  · change k+1 = 1 at h
    omega
  · rfl
  · change k+1 = 2*k+1 at h
    omega
  · change k+1 = k-1 at h
    omega
  · change k+1 = 2*k-1 at h
    omega
  · change 2*k+1 = 0 at h
    omega
  · change 2*k+1 = k at h
    omega
  · change 2*k+1 = 2*k at h
    omega
  · change 2*k+1 = 1 at h
    omega
  · change 2*k+1 = k+1 at h
    omega
  · rfl
  · change 2*k+1 = k-1 at h
    omega
  · change 2*k+1 = 2*k-1 at h
    omega
  · change k-1 = 0 at h
    omega
  · change k-1 = k at h
    omega
  · change k-1 = 2*k at h
    omega
  · change k-1 = 1 at h
    omega
  · change k-1 = k+1 at h
    omega
  · change k-1 = 2*k+1 at h
    omega
  · rfl
  · change k-1 = 2*k-1 at h
    omega
  · change 2*k-1 = 0 at h
    omega
  · change 2*k-1 = k at h
    omega
  · change 2*k-1 = 2*k at h
    omega
  · change 2*k-1 = 1 at h
    omega
  · change 2*k-1 = k+1 at h
    omega
  · change 2*k-1 = 2*k+1 at h
    omega
  · change 2*k-1 = k-1 at h
    omega
  · rfl

theorem andrasPos_edge (k : ℕ) (hk : 3 ≤ k) (i j : Fin 8)
    (h : TriangleStructure.m8Adj i j = true) : andrasAdjacent k (andrasPos k i) (andrasPos k j) := by
  fin_cases i <;> fin_cases j <;> simp_all [TriangleStructure.m8Adj,andrasPos,andrasAdjacent] <;> omega

def rotate (q t a : ℕ) := if a+t<q then a+t else a+t-q

theorem rotate_bound (q t a : ℕ) (ht : t<q) (ha : a<q) : rotate q t a<q := by
  unfold rotate
  split <;> omega

theorem rotate_injective (q t a b : ℕ) (ht : t<q) (ha : a<q) (hb : b<q)
    (h : rotate q t a=rotate q t b) : a=b := by
  unfold rotate at h
  split at h <;> split at h <;> omega

theorem rotate_edge (k t a b : ℕ) (hk : 3≤k) (ht : t<3*k-1) (ha : a<3*k-1) (hb : b<3*k-1)
    (h : andrasAdjacent k a b) : andrasAdjacent k (rotate (3*k-1) t a) (rotate (3*k-1) t b) := by
  unfold rotate
  unfold andrasAdjacent at h ⊢
  split <;> split <;> omega

def rotatedPos (k t : ℕ) (hk : 3≤k) (ht : t<3*k-1) (i : Fin 8) : Fin (3*k-1) :=
  ⟨rotate (3*k-1) t (andrasPos k i), rotate_bound _ _ _ ht (andrasPos_bound k hk i)⟩

theorem rotatedPos_injective (k t : ℕ) (hk : 3≤k) (ht : t<3*k-1) :
    Function.Injective (rotatedPos k t hk ht) := by
  intro i j h
  have he : rotate (3*k-1) t (andrasPos k i)=rotate (3*k-1) t (andrasPos k j) := congrArg Fin.val h
  exact andrasPos_injective k hk (rotate_injective _ _ _ _ ht (andrasPos_bound k hk _) (andrasPos_bound k hk _) he)

theorem rotatedPos_edge (k t : ℕ) (hk : 3≤k) (ht : t<3*k-1) (i j : Fin 8)
    (h : TriangleStructure.m8Adj i j = true) :
    andrasAdjacent k (rotatedPos k t hk ht i).val (rotatedPos k t hk ht j).val :=
  rotate_edge k t _ _ hk ht (andrasPos_bound k hk i) (andrasPos_bound k hk j) (andrasPos_edge k hk i j h)

theorem rotatedPos_avoids (k : ℕ) (hk : 4≤k) (r : Fin (3*k-1)) :
    ∃ t : ℕ, ∃ ht : t < 3*k-1, ∀ i, rotatedPos k t (by omega) ht i ≠ r := by
  let t := if r.val ≥ 2 then r.val-2 else r.val+(3*k-1)-2
  have hr := r.isLt
  have ht : t<3*k-1 := by dsimp [t]; split <;> omega
  have he : rotate (3*k-1) t 2 = r.val := by
    unfold rotate t
    split <;> split <;> omega
  refine ⟨t,ht,?_⟩
  intro i h
  have hi : rotate (3*k-1) t (andrasPos k i) = r.val := congrArg Fin.val h
  rw [← he] at hi
  have hp := rotate_injective _ _ _ _ ht (andrasPos_bound k (by omega) i) (by omega : 2<3*k-1) hi
  fin_cases i <;> simp_all [andrasPos] <;> omega

theorem andrasM8 (H : SimpleGraph V) (k : ℕ) (hk : 3≤k)
    (cl : V → Fin (3*k-1)) (hs : Function.Surjective cl)
    (he : ∀ x y, andrasAdjacent k (cl x).val (cl y).val → H.Adj x y) :
    ∃ e : Fin 8 ↪ V, ∀ i j, TriangleStructure.m8Adj i j = true → H.Adj (e i) (e j) := by
  classical
  let f : Fin 8 → V := fun i => Classical.choose (hs (rotatedPos k 0 hk (by omega) i))
  have hf : ∀ i, cl (f i)=rotatedPos k 0 hk (by omega) i := fun i => Classical.choose_spec (hs _)
  have hinj : Function.Injective f := by
    intro i j h
    apply rotatedPos_injective k 0 hk (by omega)
    rw [← hf i,← hf j,h]
  refine ⟨⟨f,hinj⟩,?_⟩
  intro i j h
  change H.Adj (f i) (f j)
  apply he
  rw [hf i,hf j]
  exact rotatedPos_edge k 0 hk (by omega) _ _ h

theorem andrasM8Avoidance (H : SimpleGraph V) (k : ℕ) (hk : 4≤k)
    (cl : V → Fin (3*k-1)) (hs : Function.Surjective cl)
    (he : ∀ x y, andrasAdjacent k (cl x).val (cl y).val → H.Adj x y) :
    ∀ v, ∃ e : Fin 8 ↪ V,
      v ∉ Set.range e ∧ ∀ i j, TriangleStructure.m8Adj i j = true → H.Adj (e i) (e j) := by
  classical
  intro v
  obtain ⟨t,ht,ha⟩ := rotatedPos_avoids k hk (cl v)
  let f : Fin 8 → V := fun i => Classical.choose (hs (rotatedPos k t (by omega) ht i))
  have hf : ∀ i, cl (f i)=rotatedPos k t (by omega) ht i := fun i => Classical.choose_spec (hs _)
  have hinj : Function.Injective f := by
    intro i j h
    apply rotatedPos_injective k t (by omega) ht
    rw [← hf i,← hf j,h]
  refine ⟨⟨f,hinj⟩,?_,?_⟩
  · rintro ⟨i,hi⟩
    change f i = v at hi
    exact ha i (by rw [← hf i,hi])
  · intro i j h
    change H.Adj (f i) (f j)
    apply he
    rw [hf i,hf j]
    exact rotatedPos_edge k t (by omega) ht _ _ h

def D4 (H : SimpleGraph V) [DecidableRel H.Adj] : Prop :=
  ∀ m : ℕ, 0 < m → m ≤ 4 → ∀ x : Fin (3*m) → V,
    ∃ v, m+1 ≤ (Finset.univ.filter fun j => H.Adj v (x j)).card

/-- Exactly the consequence of the cited strong structural classification
    for the nonbipartite maximal triangle-free extension, with its known
    Vega embedding and elementary cyclic relabeling at k=2,3.
    This proposition is an explicit theorem premise, not a new axiom. -/
def StructuralCases (H : SimpleGraph V) : Prop :=
  (∃ cl : V → Fin 5, Function.Surjective cl ∧
    ∀ x y, H.Adj x y → cl y = TriangleC5.prev (cl x) ∨ cl y = TriangleC5.next (cl x)) ∨
  (∃ e : Fin 11 ↪ V, ∀ i j, TriangleStructure.vegaAdj i j = true → H.Adj (e i) (e j)) ∨
  (∃ cl : V → Fin 8, Function.Surjective cl ∧
    ∀ x y, H.Adj x y ↔ TriangleStructure.m8Adj (cl x) (cl y) = true) ∨
  (∃ k : ℕ, 4 ≤ k ∧ ∃ cl : V → Fin (3*k-1), Function.Surjective cl ∧
    ∀ x y, andrasAdjacent k (cl x).val (cl y).val → H.Adj x y)

theorem counterexampleDeficiency (d i : ℕ) (hdeg : ∀ v, G.degree v ≤ d)
    (horder : Fintype.card V=2*i+1) (hnlo : 2*d+3≤Fintype.card V)
    (hbad : d*i+i-d+1<G.edgeFinset.card) :
    TriangleStructure.deficiency G d + Fintype.card V + 3 ≤ 3*d := by
  have hh := TriangleStructure.deficiency_degree_sum G d hdeg
  rw [horder] at hh
  have hsub : d ≤ d*i+i := by
    have hi : 1 ≤ i := by omega
    nlinarith
  have hb : d*i+i+1 < G.edgeFinset.card+d := by omega
  nlinarith

theorem m8_endpoint_data (d i D : ℕ)
    (hd : 7≤d) (hn : Fintype.card V=2*i+1)
    (hhi : if d%2=0 then (Fintype.card V : ℤ)≤2*(5*(d:ℤ)/4)-1
        else (Fintype.card V : ℤ)≤2*(5*((d:ℤ)+1)/4)-1)
    (hD : D+Fintype.card V+3≤3*d)
    (hM : 8*d≤3*Fintype.card V+D) :
    8*d=3*Fintype.card V+D ∧ (5*d : ℤ)-2*Fintype.card V = -3 ∧ 0<D := by
  by_cases he : d%2=0
  · rw [if_pos he] at hhi
    exfalso
    omega
  · rw [if_neg he] at hhi
    omega

theorem edge_bound_from_classification (hle : G≤H) (hf : H.CliqueFree 3)
    (hclass : D4 H → StructuralCases H)
    (d i : ℕ) (hdeg : ∀ v, G.degree v≤d) (hd : 7≤d)
    (horder : Fintype.card V=2*i+1)
    (hnlo : 2*d+3≤Fintype.card V)
    (hhi : if d%2=0 then (Fintype.card V : ℤ)≤2*(5*(d:ℤ)/4)-1
        else (Fintype.card V : ℤ)≤2*(5*((d:ℤ)+1)/4)-1) :
    G.edgeFinset.card ≤ d*i+i-d+1 := by
  by_contra! hbad
  have hD4 : D4 H := by
    intro m hm hm4 x
    exact TriangleStructure.counterexampleD4 G H hle d i m x hdeg hm horder hnlo hbad
  have hD := counterexampleDeficiency G d i hdeg horder hnlo hbad
  have hnhi : 2*Fintype.card V≤5*d+3 := by
    split at hhi <;> omega
  rcases hclass hD4 with hc|hv|hm|ha
  · obtain ⟨cl,hs,he⟩ := hc
    have hh := TriangleC5.graph_C5_edge_bound G cl (fun u v h => he u v (hle h)) hs d i hdeg hd horder hnlo hhi
    have hsub : d≤d*i+i := by
      have hi : 1 ≤ i := by omega
      nlinarith
    omega
  · obtain ⟨e,he⟩ := hv
    exact TriangleStructure.vegaExcluded_triangleFree G H hle e d hdeg hf he hd hnhi (by omega)
  · obtain ⟨cl,hs,he⟩ := hm
    obtain ⟨x,hx⟩ := hs 0
    obtain ⟨e,hecl,_⟩ := representative cl hs x
    have hed : ∀ a b, TriangleStructure.m8Adj a b = true → H.Adj (e a) (e b) := by
      intro a b hab
      exact (he _ _).mpr (by simpa only [hecl] using hab)
    have hM := TriangleStructure.m8WeightedBound_triangleFree G H hle e d hdeg hf hed
    obtain ⟨heq,hT,hpos⟩ := m8_endpoint_data (V:=V) d i _ hd horder hhi hD hM
    exact m8_blowup_excluded G H hle cl hs he hf d hdeg heq hT hpos
  · obtain ⟨k,hk,cl,hs,he⟩ := ha
    obtain ⟨e,hed⟩ := andrasM8 H k (by omega) cl hs he
    have hM := TriangleStructure.m8WeightedBound_triangleFree G H hle e d hdeg hf hed
    obtain ⟨heq,hT,hpos⟩ := m8_endpoint_data (V:=V) d i _ hd horder hhi hD hM
    exact TriangleStructure.m8AvoidanceImpossible G H hle d hdeg hf heq hpos (andrasM8Avoidance H k hk cl hs he)

def Nonbipartite (H : SimpleGraph V) : Prop :=
  ¬ ∃ c : V → Fin 2, ∀ x y, H.Adj x y → c x ≠ c y

theorem maximal_triangleFree_extension (hf : G.CliqueFree 3) :
    ∃ H : SimpleGraph V, G ≤ H ∧ Maximal (fun H => H.CliqueFree 3) H := by
  let S : Set (SimpleGraph V) := {H | G ≤ H ∧ H.CliqueFree 3}
  obtain ⟨H,hH⟩ := Set.Finite.exists_maximal S.toFinite (show S.Nonempty from ⟨G,le_rfl,hf⟩)
  refine ⟨H,hH.1.1,⟨hH.1.2,?_⟩⟩
  intro J hJ hle
  exact hH.2 ⟨hH.1.1.trans hle,hJ⟩ hle

/-- The cited external structural theorem's nonbipartite consequence,
    including the known Grötzsch inclusion in every Vega graph. -/
def StrongClassification (V : Type*) [Fintype V] [DecidableEq V] : Prop :=
  ∀ (H : SimpleGraph V) [DecidableRel H.Adj],
    Maximal (fun H => H.CliqueFree 3) H →
    Nonbipartite H → D4 H → StructuralCases H

/-- Main degree-deficiency graph theorem conditional on the precisely
    documented deep external structural classification. No arithmetic
    or structural exclusion after that premise is assumed. -/
theorem nonbipartite_edge_bound (hclass : StrongClassification V)
    (hf : G.CliqueFree 3) (hnb : Nonbipartite G)
    (d i : ℕ) (hdeg : ∀ v, G.degree v≤d) (hd : 7≤d)
    (horder : Fintype.card V=2*i+1)
    (hnlo : 2*d+3≤Fintype.card V)
    (hhi : if d%2=0 then (Fintype.card V : ℤ)≤2*(5*(d:ℤ)/4)-1
        else (Fintype.card V : ℤ)≤2*(5*((d:ℤ)+1)/4)-1) :
    G.edgeFinset.card ≤ d*i+i-d+1 := by
  classical
  obtain ⟨H,hle,hmax⟩ := maximal_triangleFree_extension G hf
  letI : DecidableRel H.Adj := Classical.decRel _
  have hnH : Nonbipartite H := by
    intro hn
    obtain ⟨c,hc⟩ := hn
    exact hnb ⟨c,fun x y hxy => hc x y (hle hxy)⟩
  exact edge_bound_from_classification G H hle hmax.1 (hclass H hmax hnH) d i hdeg hd horder hnlo hhi

end
end TriangleBridge
#print axioms TriangleBridge.representative
#print axioms TriangleBridge.m8_adj_neighbors
#print axioms TriangleBridge.full_m8_degree
#print axioms TriangleBridge.class_sum
#print axioms TriangleBridge.m8_blowup_excluded
#print axioms TriangleBridge.andrasPos_bound
#print axioms TriangleBridge.andrasPos_injective
#print axioms TriangleBridge.andrasPos_edge
#print axioms TriangleBridge.rotate_bound
#print axioms TriangleBridge.rotate_injective
#print axioms TriangleBridge.rotate_edge
#print axioms TriangleBridge.rotatedPos_injective
#print axioms TriangleBridge.rotatedPos_edge
#print axioms TriangleBridge.rotatedPos_avoids
#print axioms TriangleBridge.andrasM8
#print axioms TriangleBridge.andrasM8Avoidance
#print axioms TriangleBridge.counterexampleDeficiency
#print axioms TriangleBridge.m8_endpoint_data
#print axioms TriangleBridge.edge_bound_from_classification
#print axioms TriangleBridge.maximal_triangleFree_extension
#print axioms TriangleBridge.nonbipartite_edge_bound
