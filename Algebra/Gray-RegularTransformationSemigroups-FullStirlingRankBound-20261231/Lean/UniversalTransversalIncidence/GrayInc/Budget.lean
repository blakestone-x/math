import GrayInc.Incidence
namespace GrayInc
open Finset
open scoped BigOperators
variable {α : Type*} [Fintype α] [DecidableEq α]
noncomputable section

def allPartitions (r : ℕ) : Finset (Finset (Finset α)) := by
  classical
  exact univ.filter fun P=>valid P ∧ P.card=r

def neighbors (U : Finset (Finset α)) : Finset (Finset (Finset α)) := by
  classical
  exact univ.filter fun P=>valid P ∧ ∃ Y∈U,transversal P Y

omit [DecidableEq α] in
theorem mem_allPartitions (r : ℕ) (P : Finset (Finset α)) :
    P∈allPartitions r↔valid P ∧ P.card=r := by
  classical
  simp [allPartitions]

omit [DecidableEq α] in
theorem mem_neighbors (U : Finset (Finset α)) (P : Finset (Finset α)) :
    P∈neighbors U↔valid P ∧ ∃ Y∈U,transversal P Y := by
  classical
  simp [neighbors]

omit [DecidableEq α] in
theorem neighbors_card (U : Finset (Finset α)) : Nat.card (Neighborhood U)=(neighbors U).card := by
  classical
  let e : Neighborhood U ≃ ↥(neighbors U) :=
    ⟨fun P=>⟨P.val,(mem_neighbors U P.val).mpr P.property⟩,
     fun P=>⟨P.val,(mem_neighbors U P.val).mp P.property⟩,
     fun _=>rfl,fun _=>rfl⟩
  rw [Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_coe]

theorem neighbors_subset {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r) :
    neighbors U⊆allPartitions r := by
  intro P hp
  obtain ⟨hP,Y,hY,hT⟩ := (mem_neighbors U P).mp hp
  exact (mem_allPartitions r P).mpr ⟨hP,(transversal_part_card hP hT).trans (hU Y hY)⟩

theorem neighbor_budget {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r)
    (C : Finset (Finset (Finset α))) (hC : C⊆allPartitions r)
    (hdisj : ∀ P∈C,∀ Y∈U,¬transversal P Y) :
    (neighbors U).card+C.card≤(allPartitions (α:=α) r).card := by
  have hd : Disjoint (neighbors U) C := by
    rw [disjoint_left]
    intro P hp hc
    obtain ⟨_,Y,hY,ht⟩ := (mem_neighbors U P).mp hp
    exact hdisj P hc Y hY ht
  rw [←card_union_of_disjoint hd]
  exact card_le_card (union_subset (neighbors_subset hU) hC)

def groupBound (r : ℕ) : ℕ := if r=2 then 1 else max 2 (r/2)

theorem three_power (d : ℕ) (hd : 2≤d) : 2*2^d≤3^d := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases h : 2≤d
    · have hp := ih h
      rw [pow_succ,pow_succ]
      omega
    · have he : d=1 := by omega
      subst d
      decide

theorem groupBound_scale (r d : ℕ) (hr : 2≤r) (hd : 0<d) (hex : r≠3∨2≤d) :
    groupBound r*2^d≤r^d := by
  by_cases h2 : r=2
  · subst r; simp [groupBound]
  by_cases h3 : r=3
  · subst r
    have h := hex.resolve_left (by simp)
    exact three_power d h
  have h4 : 4≤r := by omega
  have hg : 2≤r/2 := by omega
  have hge : groupBound r=r/2 := by simp [groupBound,h2,max_eq_right hg]
  rw [hge]
  have hle : 2*(r/2)≤r := by omega
  have hpow : (2*(r/2))^d≤r^d := Nat.pow_le_pow_left hle d
  rw [mul_pow] at hpow
  have hbase : r/2≤(r/2)^d := by
    calc
      _ = (r/2)^1 := by simp
      _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)
  calc
    _ = 2^d*(r/2) := Nat.mul_comm _ _
    _ ≤ 2^d*(r/2)^d := Nat.mul_le_mul_left _ hbase
    _ ≤ _ := hpow

theorem expansion_group_cost {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r)
    (hr : 2≤r) (hn : r<Fintype.card α) (hex : r≠3∨2≤Fintype.card α-r) :
    U.card*groupBound r≤(neighbors U).card := by
  have hscale := groupBound_scale r (Fintype.card α-r) hr (by omega) hex
  have h := transversal_expansion hU
  rw [neighbors_card] at h
  have he : U.card*groupBound r*2^(Fintype.card α-r)≤(neighbors U).card*2^(Fintype.card α-r) := by
    rw [Nat.mul_assoc]
    exact (Nat.mul_le_mul_left _ hscale).trans h
  exact Nat.le_of_mul_le_mul_right he (by positivity)

theorem budget_group_cost {U : Finset (Finset α)} {r : ℕ} (hU : ∀ Y∈U,Y.card=r)
    (hr : 2≤r) (hn : r<Fintype.card α) (hex : r≠3∨2≤Fintype.card α-r)
    (C : Finset (Finset (Finset α))) (hC : C⊆allPartitions r)
    (hdisj : ∀ P∈C,∀ Y∈U,¬transversal P Y) :
    U.card*groupBound r+C.card≤(allPartitions (α:=α) r).card := by
  exact (Nat.add_le_add_right (expansion_group_cost hU hr hn hex) _).trans (neighbor_budget hU C hC hdisj)

end
end GrayInc

#print axioms GrayInc.allPartitions
#print axioms GrayInc.neighbors
#print axioms GrayInc.mem_allPartitions
#print axioms GrayInc.mem_neighbors
#print axioms GrayInc.neighbors_card
#print axioms GrayInc.neighbors_subset
#print axioms GrayInc.neighbor_budget
#print axioms GrayInc.groupBound
#print axioms GrayInc.three_power
#print axioms GrayInc.groupBound_scale
#print axioms GrayInc.expansion_group_cost
#print axioms GrayInc.budget_group_cost
