import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Data.Fintype.Pi
open scoped BigOperators
namespace TriangleStructure
noncomputable section
set_option maxHeartbeats 2000000
set_option maxRecDepth 8192
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (G : SimpleGraph V) [DecidableRel G.Adj]

def deficiency (d : ℕ) : ℕ := ∑ v, (d - G.degree v)

def weightedNeighbors (w : V → ℕ) (v : V) : ℕ :=
  ∑ u ∈ G.neighborFinset v, w u

theorem weightedDoubleCount (w : V → ℕ) :
    (∑ v, weightedNeighbors G w v) = ∑ u, w u * G.degree u := by
  classical
  simp only [weightedNeighbors, SimpleGraph.neighborFinset_eq_filter]
  simp only [Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro u hu
  simp_rw [G.adj_comm]
  rw [← Finset.sum_filter]
  rw [← SimpleGraph.neighborFinset_eq_filter, Finset.sum_const, nsmul_eq_mul, SimpleGraph.card_neighborFinset_eq_degree, Nat.mul_comm]
  rfl

theorem weightedDeficiency (d b : ℕ) (w : V → ℕ)
    (hdeg : ∀ v, G.degree v ≤ d) (hw : ∀ v, w v ≤ b) :
    d * (∑ v, w v) ≤ (∑ v, weightedNeighbors G w v) + b * deficiency G d := by
  rw [weightedDoubleCount, deficiency, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro v hv
  have hvdeg := hdeg v
  have he : G.degree v + (d - G.degree v) = d := by omega
  calc
    d * w v = w v * (G.degree v + (d - G.degree v)) := by rw [he, Nat.mul_comm]
    _ = w v * G.degree v + w v * (d - G.degree v) := by ring
    _ ≤ w v * G.degree v + b * (d - G.degree v) := Nat.add_le_add_left (Nat.mul_le_mul_right _ (hw v)) _

theorem positiveDegree (d : ℕ) (hD : deficiency G d < d) (v : V) :
    0 < G.degree v := by
  have hle : d - G.degree v ≤ deficiency G d := by
    unfold deficiency
    exact Finset.single_le_sum (f := fun x => d - G.degree x) (fun _ _ => Nat.zero_le _) (Finset.mem_univ v)
  omega

theorem weightedD (d m : ℕ) (w : V → ℕ)
    (hdeg : ∀ v, G.degree v ≤ d) (hm : 0 < m)
    (hD : deficiency G d < d)
    (hsmall : deficiency G d + Fintype.card V < 3*d)
    (hw : (∑ v, w v) = 3*m) :
    ∃ v, m < weightedNeighbors G w v := by
  classical
  by_cases hb : ∀ v, w v ≤ m
  · by_contra hn
    push Not at hn
    have hsum : (∑ v, weightedNeighbors G w v) ≤ Fintype.card V * m := by
      calc
        _ ≤ ∑ _v : V, m := Finset.sum_le_sum (fun v _ => hn v)
        _ = _ := by simp
    have hbnd := weightedDeficiency G d m w hdeg hb
    rw [hw] at hbnd
    have hh := Nat.mul_lt_mul_of_pos_left hsmall hm
    nlinarith
  · push Not at hb
    obtain ⟨v,hv⟩ := hb
    have hp := positiveDegree G d hD v
    have hs : 0 < (G.neighborFinset v).card := hp
    obtain ⟨u,hu⟩ := Finset.card_pos.mp hs
    have huv : v ∈ G.neighborFinset u := by
      simpa [SimpleGraph.mem_neighborFinset, G.adj_comm] using hu
    refine ⟨u,lt_of_lt_of_le hv ?_⟩
    unfold weightedNeighbors
    exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) huv
def multiplicity {k : ℕ} (x : Fin k → V) (v : V) : ℕ :=
  (Finset.univ.filter fun j => x j = v).card

theorem multiplicity_sum {k : ℕ} (x : Fin k → V) :
    ∑ v, multiplicity x v = k := by
  classical
  simp only [multiplicity, Finset.card_eq_sum_ones, Finset.sum_filter]
  rw [Finset.sum_comm]
  simp

theorem weightedNeighbors_multiplicity {k : ℕ} (x : Fin k → V) (v : V) :
    weightedNeighbors G (multiplicity x) v = (Finset.univ.filter fun j => G.Adj v (x j)).card := by
  classical
  simp only [weightedNeighbors, multiplicity, Finset.card_eq_sum_ones, Finset.sum_filter]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  simp only [← Finset.sum_filter]
  by_cases h : x j ∈ G.neighborFinset v
  · have he : (G.neighborFinset v).filter (fun u => x j = u) = {x j} := by
      ext u
      simp only [Finset.mem_filter, Finset.mem_singleton]
      constructor
      · exact fun h => h.2.symm
      · intro hu; subst u; exact ⟨h,rfl⟩
    have ha : G.Adj v (x j) := by simpa using h
    simp [he,ha]
  · have he : (G.neighborFinset v).filter (fun u => x j = u) = ∅ := by
      ext u
      simp only [Finset.mem_filter, Finset.notMem_empty, iff_false]
      intro hu; obtain rfl := hu.2; exact h hu.1
    have ha : ¬ G.Adj v (x j) := by simpa using h
    simp [he,ha]

theorem multisetCommonNeighbor (d m : ℕ) (x : Fin (3*m) → V)
    (hdeg : ∀ v, G.degree v ≤ d) (hm : 0 < m)
    (hD : deficiency G d < d)
    (hsmall : deficiency G d + Fintype.card V < 3*d) :
    ∃ v, m+1 ≤ (Finset.univ.filter fun j => G.Adj v (x j)).card := by
  obtain ⟨v,hv⟩ := weightedD G d m (multiplicity x) hdeg hm hD hsmall (multiplicity_sum x)
  rw [weightedNeighbors_multiplicity] at hv
  exact ⟨v,Nat.succ_le_of_lt hv⟩

theorem multisetCommonNeighbor_supergraph (H : SimpleGraph V) [DecidableRel H.Adj]
    (hle : G ≤ H) (d m : ℕ) (x : Fin (3*m) → V)
    (hdeg : ∀ v, G.degree v ≤ d) (hm : 0 < m)
    (hD : deficiency G d < d)
    (hsmall : deficiency G d + Fintype.card V < 3*d) :
    ∃ v, m+1 ≤ (Finset.univ.filter fun j => H.Adj v (x j)).card := by
  obtain ⟨v,hv⟩ := multisetCommonNeighbor G d m x hdeg hm hD hsmall
  refine ⟨v,hv.trans (Finset.card_le_card ?_)⟩
  intro j hj
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
  exact hle hj
def vegaWeight (i : Fin 11) : ℕ := if 5 ≤ i.val ∧ i.val < 10 then 2 else 3

def vegaAdj (i j : Fin 11) : Bool :=
  let a := i.val; let b := j.val
  if a < 5 then
    if b < 5 then decide ((a+1)%5=b ∨ (b+1)%5=a)
    else if b < 10 then decide ((a+1)%5=b-5 ∨ (b-4)%5=a)
    else false
  else if a < 10 then
    if b < 5 then decide ((b+1)%5=a-5 ∨ (a-4)%5=b)
    else decide (b=10)
  else decide (5 ≤ b ∧ b < 10)

def m8Adj (i j : Fin 8) : Bool := decide ((i.val+1)%8=j.val ∨ (j.val+1)%8=i.val ∨ (i.val+4)%8=j.val)

def independentBits {k : ℕ} (adj : Fin k → Fin k → Bool) (b : Fin k → Bool) : Prop :=
  ∀ i j, b i = true → b j = true → adj i j = false

def bitWeight {k : ℕ} (w : Fin k → ℕ) (b : Fin k → Bool) : ℕ :=
  ∑ i, if b i then w i else 0

theorem vega_independence : ∀ b : Fin 11 → Bool, independentBits vegaAdj b → bitWeight vegaWeight b ≤ 10 := by
  unfold independentBits
  decide +kernel

theorem m8_independence : ∀ b : Fin 8 → Bool, independentBits m8Adj b → bitWeight (fun _ => 1) b ≤ 3 := by
  unfold independentBits
  decide +kernel
def embedWeight {k : ℕ} (e : Fin k ↪ V) (w : Fin k → ℕ) (v : V) : ℕ :=
  ∑ i, if e i = v then w i else 0

theorem embedWeight_sum {k : ℕ} (e : Fin k ↪ V) (w : Fin k → ℕ) :
    ∑ v, embedWeight e w v = ∑ i, w i := by
  classical
  unfold embedWeight
  rw [Finset.sum_comm]
  simp

theorem embedWeight_le {k b : ℕ} (e : Fin k ↪ V) (w : Fin k → ℕ) (hw : ∀ i, w i ≤ b) (v : V) :
    embedWeight e w v ≤ b := by
  classical
  unfold embedWeight
  by_cases h : ∃ i, e i = v
  · obtain ⟨i,hi⟩ := h
    subst v
    simp only [e.injective.eq_iff]
    simpa using hw i
  · push Not at h
    simp [h]

def neighborBits {k : ℕ} (e : Fin k ↪ V) (v : V) : Fin k → Bool :=
  fun i => decide (G.Adj v (e i))

theorem weightedNeighbors_embed {k : ℕ} (e : Fin k ↪ V) (w : Fin k → ℕ) (v : V) :
    weightedNeighbors G (embedWeight e w) v = bitWeight w (neighborBits G e v) := by
  classical
  unfold weightedNeighbors embedWeight bitWeight neighborBits
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.sum_ite_eq]
  simp [SimpleGraph.mem_neighborFinset]

theorem weightedNeighbors_mono (H : SimpleGraph V) [DecidableRel H.Adj]
    (hle : G ≤ H) (w : V → ℕ) (v : V) :
    weightedNeighbors G w v ≤ weightedNeighbors H w v := by
  unfold weightedNeighbors
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro x hx
    simp only [SimpleGraph.mem_neighborFinset] at hx ⊢
    exact hle hx
  · simp

theorem weightedConfiguration (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    {k : ℕ} (e : Fin k ↪ V) (adj : Fin k → Fin k → Bool) (w : Fin k → ℕ)
    (d b A : ℕ)
    (hdeg : ∀ v, G.degree v ≤ d) (hw : ∀ i, w i ≤ b)
    (htri : ∀ u v z, H.Adj u v → H.Adj u z → ¬ H.Adj v z)
    (he : ∀ i j, adj i j = true → H.Adj (e i) (e j))
    (ha : ∀ B, independentBits adj B → bitWeight w B ≤ A) :
    d * (∑ i, w i) ≤ Fintype.card V * A + b * deficiency G d := by
  have hbnd := weightedDeficiency G d b (embedWeight e w) hdeg (embedWeight_le e w hw)
  rw [embedWeight_sum] at hbnd
  have hh : ∀ v, weightedNeighbors G (embedWeight e w) v ≤ A := by
    intro v
    apply (weightedNeighbors_mono G H hle _ v).trans
    rw [weightedNeighbors_embed]
    apply ha
    intro i j hi hj
    have hv1 : H.Adj v (e i) := of_decide_eq_true hi
    have hv2 : H.Adj v (e j) := of_decide_eq_true hj
    cases hb : adj i j
    · rfl
    · exact False.elim (htri v (e i) (e j) hv1 hv2 (he i j hb))
  have hs : (∑ v, weightedNeighbors G (embedWeight e w) v) ≤ Fintype.card V * A := by
    calc
      _ ≤ ∑ _v : V, A := Finset.sum_le_sum (fun v _ => hh v)
      _ = _ := by simp
  exact hbnd.trans (Nat.add_le_add_right hs _)

theorem vegaExcluded (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    (e : Fin 11 ↪ V) (d : ℕ)
    (hdeg : ∀ v, G.degree v ≤ d)
    (htri : ∀ u v z, H.Adj u v → H.Adj u z → ¬ H.Adj v z)
    (he : ∀ i j, vegaAdj i j = true → H.Adj (e i) (e j))
    (hd : 7 ≤ d) (hn : 2*Fintype.card V ≤ 5*d+3)
    (hD : deficiency G d + Fintype.card V + 1 < 3*d) : False := by
  have hew : ∀ i, vegaWeight i ≤ 3 := by decide +kernel
  have hs : (∑ i, vegaWeight i) = 28 := by decide +kernel
  have hh := weightedConfiguration G H hle e vegaAdj vegaWeight d 3 10 hdeg hew htri he vega_independence
  rw [hs] at hh
  omega

theorem m8WeightedBound (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    (e : Fin 8 ↪ V) (d : ℕ)
    (hdeg : ∀ v, G.degree v ≤ d)
    (htri : ∀ u v z, H.Adj u v → H.Adj u z → ¬ H.Adj v z)
    (he : ∀ i j, m8Adj i j = true → H.Adj (e i) (e j)) :
    8*d ≤ 3*Fintype.card V + deficiency G d := by
  have hh := weightedConfiguration G H hle e m8Adj (fun _ => 1) d 1 3 hdeg (fun _ => le_rfl) htri he m8_independence
  simpa [Nat.mul_comm] using hh
theorem triangleFree_neighborhood (H : SimpleGraph V) (hf : H.CliqueFree 3) :
    ∀ u v z, H.Adj u v → H.Adj u z → ¬ H.Adj v z := by
  intro u v z huv huz hvz
  exact hf {u,v,z} (SimpleGraph.is3Clique_triple_iff.mpr (by simp [huv,huz,hvz]))

theorem vegaExcluded_triangleFree (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    (e : Fin 11 ↪ V) (d : ℕ)
    (hdeg : ∀ v, G.degree v ≤ d)
    (hf : H.CliqueFree 3)
    (he : ∀ i j, vegaAdj i j = true → H.Adj (e i) (e j))
    (hd : 7 ≤ d) (hn : 2*Fintype.card V ≤ 5*d+3)
    (hD : deficiency G d + Fintype.card V + 1 < 3*d) : False :=
  vegaExcluded G H hle e d hdeg (triangleFree_neighborhood H hf) he hd hn hD

theorem m8WeightedBound_triangleFree (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    (e : Fin 8 ↪ V) (d : ℕ)
    (hdeg : ∀ v, G.degree v ≤ d)
    (hf : H.CliqueFree 3)
    (he : ∀ i j, m8Adj i j = true → H.Adj (e i) (e j)) :
    8*d ≤ 3*Fintype.card V + deficiency G d :=
  m8WeightedBound G H hle e d hdeg (triangleFree_neighborhood H hf) he
theorem weightedNeighbor_embed_total {k : ℕ} (e : Fin k ↪ V) (w : Fin k → ℕ) :
    (∑ v, weightedNeighbors G (embedWeight e w) v) = ∑ i, w i * G.degree (e i) := by
  rw [weightedDoubleCount]
  simp only [embedWeight, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  simp only [ite_mul, zero_mul]
  simp

theorem m8DegreeSum (e : Fin 8 ↪ V)
    (hf : G.CliqueFree 3)
    (he : ∀ i j, m8Adj i j = true → G.Adj (e i) (e j)) :
    ∑ i, G.degree (e i) ≤ 3*Fintype.card V := by
  have hh : ∀ v, weightedNeighbors G (embedWeight e (fun _ => 1)) v ≤ 3 := by
    intro v
    rw [weightedNeighbors_embed]
    apply m8_independence
    intro i j hi hj
    have hv1 : G.Adj v (e i) := of_decide_eq_true hi
    have hv2 : G.Adj v (e j) := of_decide_eq_true hj
    cases hb : m8Adj i j
    · rfl
    · exact False.elim (triangleFree_neighborhood G hf v (e i) (e j) hv1 hv2 (he i j hb))
  have hs : (∑ v, weightedNeighbors G (embedWeight e (fun _ => 1)) v) ≤ Fintype.card V * 3 := by
    calc
      _ ≤ ∑ _v : V, 3 := Finset.sum_le_sum (fun v _ => hh v)
      _ = _ := by simp
  rw [weightedNeighbor_embed_total] at hs
  simpa [Nat.mul_comm] using hs

theorem m8DeficiencySaturation (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    (e : Fin 8 ↪ V) (d : ℕ)
    (hdeg : ∀ v, G.degree v ≤ d)
    (hf : H.CliqueFree 3)
    (he : ∀ i j, m8Adj i j = true → H.Adj (e i) (e j))
    (heq : 8*d = 3*Fintype.card V + deficiency G d) :
    (∀ v, 0 < d - G.degree v → v ∈ Set.range e) ∧
    (∀ i, G.degree (e i) = H.degree (e i)) := by
  classical
  let S : Finset V := Finset.univ.map e
  have hdef : (∑ i, (d - G.degree (e i))) = ∑ v ∈ S, (d-G.degree v) := by
    simp [S, Finset.sum_map]
  have hsum : (∑ i, G.degree (e i)) + (∑ i, (d - G.degree (e i))) = 8*d := by
    rw [← Finset.sum_add_distrib]
    have hv : ∀ i, G.degree (e i) + (d - G.degree (e i)) = d := fun i => by
      have hh := hdeg (e i)
      omega
    simp [hv]
  have hdefle : (∑ i, (d - G.degree (e i))) ≤ deficiency G d := by
    rw [hdef, deficiency]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun _ _ _ => Nat.zero_le _)
  have hledeg : ∀ v, G.degree v ≤ H.degree v := by
    intro v
    change (G.neighborFinset v).card ≤ (H.neighborFinset v).card
    apply Finset.card_le_card
    intro u hu
    simp only [SimpleGraph.mem_neighborFinset] at hu ⊢
    exact hle hu
  have hsumle : (∑ i, G.degree (e i)) ≤ ∑ i, H.degree (e i) := Finset.sum_le_sum (fun i _ => hledeg (e i))
  have hupper := m8DegreeSum H e hf he
  have hdefeq : (∑ i, (d - G.degree (e i))) = deficiency G d := by omega
  have hdegeq : (∑ i, G.degree (e i)) = ∑ i, H.degree (e i) := by omega
  constructor
  · intro v hv
    by_contra hnot
    have hnot' : v ∉ S := by simpa [S, Set.mem_range] using hnot
    have hsub : insert v S ⊆ Finset.univ := Finset.subset_univ _
    have hlarge : (∑ u ∈ insert v S, (d - G.degree u)) ≤ deficiency G d :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _)
    rw [Finset.sum_insert hnot', ← hdef, hdefeq] at hlarge
    omega
  · intro i
    exact le_antisymm (hledeg _) ((Finset.sum_eq_sum_iff_of_le (fun j _ => hledeg (e j))).mp hdegeq i (Finset.mem_univ i) |>.ge)

theorem deficiency_degree_sum (d : ℕ) (hdeg : ∀ v, G.degree v ≤ d) :
    deficiency G d + 2*G.edgeFinset.card = Fintype.card V*d := by
  rw [← G.sum_degrees_eq_twice_card_edges]
  unfold deficiency
  rw [← Finset.sum_add_distrib]
  have hh : ∀ v, d - G.degree v + G.degree v = d := fun v => by
    have h := hdeg v
    omega
  simp [hh]

theorem counterexampleD4 (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    (d i m : ℕ) (x : Fin (3*m) → V)
    (hdeg : ∀ v, G.degree v ≤ d) (hm : 0 < m)
    (hn : Fintype.card V = 2*i+1) (hnlo : 2*d+3 ≤ Fintype.card V)
    (hbad : d*i+i-d+1 < G.edgeFinset.card) :
    ∃ v, m+1 ≤ (Finset.univ.filter fun j => H.Adj v (x j)).card := by
  have hs := deficiency_degree_sum G d hdeg
  have hsub : d ≤ d*i+i := by
    have hi : 1 ≤ i := by omega
    nlinarith
  have hsmall : deficiency G d + Fintype.card V + 1 < 3*d := by
    rw [hn] at hs
    have hbad' : d*i+i+1 < G.edgeFinset.card+d := by omega
    nlinarith
  have hD : deficiency G d < d := by omega
  exact multisetCommonNeighbor_supergraph G H hle d m x hdeg hm hD (by omega)

theorem m8AvoidanceImpossible (H : SimpleGraph V) [DecidableRel H.Adj] (hle : G ≤ H)
    (d : ℕ) (hdeg : ∀ v, G.degree v ≤ d)
    (hf : H.CliqueFree 3)
    (heq : 8*d = 3*Fintype.card V + deficiency G d)
    (hD : 0 < deficiency G d)
    (havoid : ∀ v : V, ∃ e : Fin 8 ↪ V,
      v ∉ Set.range e ∧ ∀ i j, m8Adj i j = true → H.Adj (e i) (e j)) : False := by
  have hpos : ∃ v, 0 < d-G.degree v := by
    by_contra hn
    push Not at hn
    have hzero : ∀ v, d-G.degree v = 0 := fun v => by have hh := hn v; omega
    simp [deficiency, hzero] at hD
  obtain ⟨v,hv⟩ := hpos
  obtain ⟨e,hnot,he⟩ := havoid v
  exact hnot ((m8DeficiencySaturation G H hle e d hdeg hf he heq).1 v hv)

end
end TriangleStructure

#print axioms TriangleStructure.weightedDoubleCount
#print axioms TriangleStructure.weightedDeficiency
#print axioms TriangleStructure.positiveDegree
#print axioms TriangleStructure.weightedD
#print axioms TriangleStructure.multiplicity_sum
#print axioms TriangleStructure.weightedNeighbors_multiplicity
#print axioms TriangleStructure.multisetCommonNeighbor
#print axioms TriangleStructure.multisetCommonNeighbor_supergraph
#print axioms TriangleStructure.vega_independence
#print axioms TriangleStructure.m8_independence
#print axioms TriangleStructure.embedWeight_sum
#print axioms TriangleStructure.embedWeight_le
#print axioms TriangleStructure.weightedNeighbors_embed
#print axioms TriangleStructure.weightedNeighbors_mono
#print axioms TriangleStructure.weightedConfiguration
#print axioms TriangleStructure.vegaExcluded
#print axioms TriangleStructure.m8WeightedBound
#print axioms TriangleStructure.triangleFree_neighborhood
#print axioms TriangleStructure.vegaExcluded_triangleFree
#print axioms TriangleStructure.m8WeightedBound_triangleFree
#print axioms TriangleStructure.weightedNeighbor_embed_total
#print axioms TriangleStructure.m8DegreeSum
#print axioms TriangleStructure.m8DeficiencySaturation
#print axioms TriangleStructure.deficiency_degree_sum
#print axioms TriangleStructure.counterexampleD4
#print axioms TriangleStructure.m8AvoidanceImpossible
