import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic
open scoped BigOperators
namespace BalanceCorrection
variable {I W : Type*} [Fintype I] [Fintype W] [DecidableEq I] [DecidableEq W]
abbrev V (I W : Type*) := W ⊕ (I × Bool)
def bit (b : Bool) : ℤ := if b then 1 else 0
def induced (E : Finset (V I W × V I W)) (x : V I W → Bool) : ℤ :=
  ∑ e ∈ E, bit (x e.1) * bit (x e.2)
def outsideEdges (O : Finset (W × W)) : Finset (V I W × V I W) :=
  O.image fun e => (Sum.inl e.1, Sum.inl e.2)
def neighborEdges (N : I → Bool → Finset W) : Finset (V I W × V I W) :=
  Finset.univ.biUnion fun i : I => Finset.univ.biUnion fun b : Bool =>
    (N i b).image fun w => (Sum.inr (i,b), Sum.inl w)
def matchingEdges : Finset (V I W × V I W) :=
  Finset.univ.image fun i : I => (Sum.inr (i,false), Sum.inr (i,true))
def graphEdges (O : Finset (W × W)) (N : I → Bool → Finset W) :=
  outsideEdges (I:=I) O ∪ neighborEdges N ∪ matchingEdges (I:=I) (W:=W)
def assignment (o : W → Bool) (s : I → Bool → Bool) : V I W → Bool :=
  Sum.elim o (fun p => s p.1 p.2)
def a (N : I → Bool → Finset W) (o : W → Bool) (i : I) (b : Bool) : ℤ :=
  ∑ w ∈ N i b, bit (o w)
def contribution (A B : ℤ) (l r : Bool) : ℤ :=
  A * bit l + B * bit r + bit l * bit r
theorem contribution_table (A B : ℤ) :
  contribution A B false false = 0 ∧ contribution A B true false = A ∧
  contribution A B false true = B ∧ contribution A B true true = A+B+1 := by
  simp [contribution, bit]
omit [Fintype I] [Fintype W] in
theorem outside_count (O : Finset (W × W)) (o : W → Bool) (s : I → Bool → Bool) :
  induced (outsideEdges (I:=I) O) (assignment o s) =
  ∑ e ∈ O, bit (o e.1) * bit (o e.2) := by
  classical
  unfold induced outsideEdges
  rw [Finset.sum_image]
  · rfl
  · intro x hx y hy h
    exact Prod.ext (by simpa using congrArg Prod.fst h) (by simpa using congrArg Prod.snd h)
omit [Fintype W] in
theorem matching_count (o : W → Bool) (s : I → Bool → Bool) :
  induced matchingEdges (assignment o s) =
  ∑ i : I, bit (s i false) * bit (s i true) := by
  classical
  unfold induced matchingEdges
  rw [Finset.sum_image]
  · rfl
  · intro x hx y hy h
    simpa using h
omit [Fintype W] in
theorem neighbor_count (N : I → Bool → Finset W) (o : W → Bool) (s : I → Bool → Bool) :
  induced (neighborEdges N) (assignment o s) =
  ∑ i : I, ∑ b : Bool, bit (s i b) * a N o i b := by
  classical
  unfold induced neighborEdges
  rw [Finset.sum_biUnion]
  · apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.sum_biUnion]
    · apply Finset.sum_congr rfl
      intro b hb
      rw [Finset.sum_image]
      · simp [assignment, a, Finset.mul_sum]
      · intro x hx y hy h
        simpa using h
    · intro b hb c hc hbc
      apply Finset.disjoint_left.mpr
      intro p hp hq
      simp only [Finset.mem_image] at hp hq
      obtain ⟨x,hx,rfl⟩ := hp
      obtain ⟨y,hy,he⟩ := hq
      exact hbc (by simpa using congrArg Prod.fst he.symm)
  · intro i hi j hj hij
    apply Finset.disjoint_left.mpr
    intro p hp hq
    simp only [Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_image] at hp hq
    obtain ⟨b,x,hx,rfl⟩ := hp
    obtain ⟨c,y,hy,he⟩ := hq
    exact hij (by simpa using congrArg (fun p => match p.1 with | Sum.inl _ => i | Sum.inr q => q.1) he.symm)
omit [Fintype W] in
theorem outside_neighbor_disjoint (O : Finset (W × W)) (N : I → Bool → Finset W) :
  Disjoint (outsideEdges (I:=I) O) (neighborEdges N) := by
  classical
  apply Finset.disjoint_left.mpr
  intro p hp hq
  simp only [outsideEdges, Finset.mem_image] at hp
  simp only [neighborEdges, Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_image] at hq
  obtain ⟨e,he,rfl⟩ := hp
  obtain ⟨i,b,w,hw,h⟩ := hq
  simp at h
omit [Fintype W] in
theorem graph_matching_disjoint (O : Finset (W × W)) (N : I → Bool → Finset W) :
  Disjoint (outsideEdges (I:=I) O ∪ neighborEdges N) (matchingEdges (I:=I) (W:=W)) := by
  classical
  apply Finset.disjoint_left.mpr
  intro p hp hq
  simp only [matchingEdges, Finset.mem_image, Finset.mem_univ, true_and] at hq
  obtain ⟨i,rfl⟩ := hq
  rcases Finset.mem_union.mp hp with hp|hp
  · simp [outsideEdges] at hp
  · simp [neighborEdges] at hp
omit [Fintype W] in
theorem exact_induced_count (O : Finset (W × W)) (N : I → Bool → Finset W)
  (o : W → Bool) (s : I → Bool → Bool) :
  induced (graphEdges O N) (assignment o s) =
  (∑ e ∈ O, bit (o e.1) * bit (o e.2)) +
  ∑ i : I, contribution (a N o i false) (a N o i true) (s i false) (s i true) := by
  classical
  unfold graphEdges induced
  rw [Finset.sum_union (graph_matching_disjoint O N), Finset.sum_union (outside_neighbor_disjoint O N)]
  change induced (outsideEdges O) (assignment o s) + induced (neighborEdges N) (assignment o s) +
    induced matchingEdges (assignment o s) = _
  rw [outside_count, neighbor_count, matching_count, add_assoc, ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  simp [contribution]
  ring
def reserveUpdate (s : I → Bool → Bool) (X Y Z : Finset I) (u v w : Bool × Bool) : I → Bool → Bool :=
  fun p b => if p ∈ X then (if b then u.2 else u.1)
             else if p ∈ Y then (if b then v.2 else v.1)
             else if p ∈ Z then (if b then w.2 else w.1) else s p b
theorem sum_ite_mem_const (X : Finset I) (c : ℤ) :
  ∑ p : I, (if p ∈ X then c else 0) = (X.card : ℤ) * c := by
  classical
  rw [Finset.sum_ite]
  simp
omit [Fintype W] in
theorem reserveCorrection (N : I → Bool → Finset W) (o : W → Bool) (s : I → Bool → Bool)
  (X Y Z : Finset I) (hxy : Disjoint X Y) (hxz : Disjoint X Z) (hyz : Disjoint Y Z)
  (hcard : X.card = Y.card ∧ Y.card = Z.card)
  (A B : ℤ)
  (ha : ∀ p ∈ X ∪ Y ∪ Z, a N o p false = A ∧ a N o p true = B)
  (u v w u' v' w' : Bool × Bool)
  (hX : ∀ p ∈ X, (s p false,s p true) = u)
  (hY : ∀ p ∈ Y, (s p false,s p true) = v)
  (hZ : ∀ p ∈ Z, (s p false,s p true) = w) (O : Finset (W × W)) :
  induced (graphEdges O N) (assignment o (reserveUpdate s X Y Z u' v' w')) -
  induced (graphEdges O N) (assignment o s) =
  (X.card : ℤ) * (contribution A B u'.1 u'.2 + contribution A B v'.1 v'.2 +
    contribution A B w'.1 w'.2 - contribution A B u.1 u.2 -
    contribution A B v.1 v.2 - contribution A B w.1 w.2) := by
  classical
  rw [exact_induced_count, exact_induced_count]
  let f (p : I) := contribution (a N o p false) (a N o p true)
    (reserveUpdate s X Y Z u' v' w' p false)
    (reserveUpdate s X Y Z u' v' w' p true)
  let g (p : I) := contribution (a N o p false) (a N o p true) (s p false) (s p true)
  let x := contribution A B u'.1 u'.2 - contribution A B u.1 u.2
  let y := contribution A B v'.1 v'.2 - contribution A B v.1 v.2
  let z := contribution A B w'.1 w'.2 - contribution A B w.1 w.2
  have HH : ∀ p : I, f p - g p =
    (if p ∈ X then x else 0) + (if p ∈ Y then y else 0) + (if p ∈ Z then z else 0) := by
    intro p
    by_cases hpX : p ∈ X
    · have hpY : p ∉ Y := fun hp => Finset.disjoint_left.mp hxy hpX hp
      have hpZ : p ∉ Z := fun hp => Finset.disjoint_left.mp hxz hpX hp
      obtain ⟨h1,h2⟩ := ha p (by simp [hpX])
      have hu1 : s p false = u.1 := congrArg Prod.fst (hX p hpX)
      have hu2 : s p true = u.2 := congrArg Prod.snd (hX p hpX)
      simp [f,g,x,reserveUpdate,hpX,hpY,hpZ,h1,h2,hu1,hu2]
    · by_cases hpY : p ∈ Y
      · have hpZ : p ∉ Z := fun hp => Finset.disjoint_left.mp hyz hpY hp
        obtain ⟨h1,h2⟩ := ha p (by simp [hpY])
        have hv1 : s p false = v.1 := congrArg Prod.fst (hY p hpY)
        have hv2 : s p true = v.2 := congrArg Prod.snd (hY p hpY)
        simp [f,g,y,reserveUpdate,hpX,hpY,hpZ,h1,h2,hv1,hv2]
      · by_cases hpZ : p ∈ Z
        · obtain ⟨h1,h2⟩ := ha p (by simp [hpZ])
          have hw1 : s p false = w.1 := congrArg Prod.fst (hZ p hpZ)
          have hw2 : s p true = w.2 := congrArg Prod.snd (hZ p hpZ)
          simp [f,g,z,reserveUpdate,hpX,hpY,hpZ,h1,h2,hw1,hw2]
        · simp [f,g,reserveUpdate,hpX,hpY,hpZ]
  have H : ∑ p : I, (f p - g p) = (X.card : ℤ) * x + (Y.card : ℤ) * y + (Z.card : ℤ) * z := by
    simp_rw [HH, Finset.sum_add_distrib, sum_ite_mem_const]
  rw [Finset.sum_sub_distrib, ← hcard.2, ← hcard.1] at H
  change (∑ e ∈ O, bit (o e.1) * bit (o e.2)) + ∑ p : I, f p -
    ((∑ e ∈ O, bit (o e.1) * bit (o e.2)) + ∑ p : I, g p) = _
  dsimp [x,y,z] at H
  ring_nf at H ⊢
  linarith
omit [Fintype W] in
theorem reserve_plus (N : I → Bool → Finset W) (o : W → Bool) (s : I → Bool → Bool)
  (X Y Z : Finset I) (hxy : Disjoint X Y) (hxz : Disjoint X Z) (hyz : Disjoint Y Z)
  (hcard : X.card = Y.card ∧ Y.card = Z.card)
  (A B : ℤ)
  (ha : ∀ p ∈ X ∪ Y ∪ Z, a N o p false = A ∧ a N o p true = B)
  (hX : ∀ p ∈ X, (s p false,s p true) = (false,false))
  (hY : ∀ p ∈ Y, (s p false,s p true) = (true,false))
  (hZ : ∀ p ∈ Z, (s p false,s p true) = (false,true)) (O : Finset (W × W)) :
  induced (graphEdges O N) (assignment o (reserveUpdate s X Y Z (true,true) (false,false) (false,false))) =
  induced (graphEdges O N) (assignment o s) + X.card := by
  have H := reserveCorrection N o s X Y Z hxy hxz hyz hcard A B ha
    (false,false) (true,false) (false,true) (true,true) (false,false) (false,false) hX hY hZ O
  simp [contribution,bit] at H
  ring_nf at H ⊢
  linarith
omit [Fintype W] in
theorem reserve_minus (N : I → Bool → Finset W) (o : W → Bool) (s : I → Bool → Bool)
  (X Y Z : Finset I) (hxy : Disjoint X Y) (hxz : Disjoint X Z) (hyz : Disjoint Y Z)
  (hcard : X.card = Y.card ∧ Y.card = Z.card)
  (A B : ℤ)
  (ha : ∀ p ∈ X ∪ Y ∪ Z, a N o p false = A ∧ a N o p true = B)
  (hX : ∀ p ∈ X, (s p false,s p true) = (true,true))
  (hY : ∀ p ∈ Y, (s p false,s p true) = (false,false))
  (hZ : ∀ p ∈ Z, (s p false,s p true) = (false,false)) (O : Finset (W × W)) :
  induced (graphEdges O N) (assignment o (reserveUpdate s X Y Z (false,false) (true,false) (false,true))) =
  induced (graphEdges O N) (assignment o s) - X.card := by
  have H := reserveCorrection N o s X Y Z hxy hxz hyz hcard A B ha
    (true,true) (false,false) (false,false) (false,false) (true,false) (false,true) hX hY hZ O
  simp [contribution,bit] at H
  ring_nf at H ⊢
  linarith
def statusClass (Q : Finset I) (s : I → Bool → Bool) (u : Bool × Bool) : Finset I :=
  Q.filter fun p => (s p false,s p true) = u
omit [Fintype I] [DecidableEq I] in
theorem status_disjoint (Q : Finset I) (s : I → Bool → Bool) {u v : Bool × Bool} (h : u ≠ v) :
  Disjoint (statusClass Q s u) (statusClass Q s v) := by
  apply Finset.disjoint_left.mpr
  intro p hp hq
  exact h ((Finset.mem_filter.mp hp).2.symm.trans (Finset.mem_filter.mp hq).2)
omit [Fintype W] in
theorem enough_reserve_plus (N : I → Bool → Finset W) (o : W → Bool) (s : I → Bool → Bool)
  (Q : Finset I) (A B : ℤ) (ha : ∀ p ∈ Q, a N o p false = A ∧ a N o p true = B)
  (t : ℕ) (h0 : t ≤ (statusClass Q s (false,false)).card)
  (h1 : t ≤ (statusClass Q s (true,false)).card) (h2 : t ≤ (statusClass Q s (false,true)).card)
  (O : Finset (W × W)) :
  ∃ s' : I → Bool → Bool, (∀ p ∉ Q, s' p = s p) ∧
    induced (graphEdges O N) (assignment o s') = induced (graphEdges O N) (assignment o s) + t := by
  classical
  obtain ⟨X,hX,cX⟩ := Finset.exists_subset_card_eq h0
  obtain ⟨Y,hY,cY⟩ := Finset.exists_subset_card_eq h1
  obtain ⟨Z,hZ,cZ⟩ := Finset.exists_subset_card_eq h2
  have hxy := (status_disjoint Q s (u:=(false,false)) (v:=(true,false)) (by decide)).mono hX hY
  have hxz := (status_disjoint Q s (u:=(false,false)) (v:=(false,true)) (by decide)).mono hX hZ
  have hyz := (status_disjoint Q s (u:=(true,false)) (v:=(false,true)) (by decide)).mono hY hZ
  have qX : X ⊆ Q := hX.trans (Finset.filter_subset _ _)
  have qY : Y ⊆ Q := hY.trans (Finset.filter_subset _ _)
  have qZ : Z ⊆ Q := hZ.trans (Finset.filter_subset _ _)
  refine ⟨reserveUpdate s X Y Z (true,true) (false,false) (false,false), ?_, ?_⟩
  · intro p hp
    funext b
    simp [reserveUpdate,show p ∉ X from fun h => hp (qX h),show p ∉ Y from fun h => hp (qY h),show p ∉ Z from fun h => hp (qZ h)]
  · rw [reserve_plus N o s X Y Z hxy hxz hyz ⟨cX.trans cY.symm,cY.trans cZ.symm⟩ A B
      (fun p hp => ha p ((Finset.union_subset (Finset.union_subset qX qY) qZ) hp))
      (fun p hp => (Finset.mem_filter.mp (hX hp)).2)
      (fun p hp => (Finset.mem_filter.mp (hY hp)).2)
      (fun p hp => (Finset.mem_filter.mp (hZ hp)).2) O, cX]
omit [Fintype W] in
theorem enough_reserve_minus (N : I → Bool → Finset W) (o : W → Bool) (s : I → Bool → Bool)
  (Q : Finset I) (A B : ℤ) (ha : ∀ p ∈ Q, a N o p false = A ∧ a N o p true = B)
  (t : ℕ) (h0 : t ≤ (statusClass Q s (true,true)).card)
  (h1 : 2*t ≤ (statusClass Q s (false,false)).card) (O : Finset (W × W)) :
  ∃ s' : I → Bool → Bool, (∀ p ∉ Q, s' p = s p) ∧
    induced (graphEdges O N) (assignment o s') = induced (graphEdges O N) (assignment o s) - t := by
  classical
  obtain ⟨X,hX,cX⟩ := Finset.exists_subset_card_eq h0
  obtain ⟨Y,hY,cY⟩ := Finset.exists_subset_card_eq (show t ≤ (statusClass Q s (false,false)).card by omega)
  have hS : t ≤ ((statusClass Q s (false,false)) \ Y).card := by
    rw [Finset.card_sdiff_of_subset hY,cY]
    omega
  obtain ⟨Z,hZ,cZ⟩ := Finset.exists_subset_card_eq hS
  have hZ' : Z ⊆ statusClass Q s (false,false) := hZ.trans Finset.sdiff_subset
  have hxy := (status_disjoint Q s (u:=(true,true)) (v:=(false,false)) (by decide)).mono hX hY
  have hxz := (status_disjoint Q s (u:=(true,true)) (v:=(false,false)) (by decide)).mono hX hZ'
  have hyz : Disjoint Y Z := by
    apply Finset.disjoint_left.mpr
    intro p hp hq
    exact (Finset.mem_sdiff.mp (hZ hq)).2 hp
  have qX : X ⊆ Q := hX.trans (Finset.filter_subset _ _)
  have qY : Y ⊆ Q := hY.trans (Finset.filter_subset _ _)
  have qZ : Z ⊆ Q := hZ'.trans (Finset.filter_subset _ _)
  refine ⟨reserveUpdate s X Y Z (false,false) (true,false) (false,true), ?_, ?_⟩
  · intro p hp
    funext b
    simp [reserveUpdate,show p ∉ X from fun h => hp (qX h),show p ∉ Y from fun h => hp (qY h),show p ∉ Z from fun h => hp (qZ h)]
  · rw [reserve_minus N o s X Y Z hxy hxz hyz ⟨cX.trans cY.symm,cY.trans cZ.symm⟩ A B
      (fun p hp => ha p ((Finset.union_subset (Finset.union_subset qX qY) qZ) hp))
      (fun p hp => (Finset.mem_filter.mp (hX hp)).2)
      (fun p hp => (Finset.mem_filter.mp (hY hp)).2)
      (fun p hp => (Finset.mem_filter.mp (hZ' hp)).2) O, cX]
def OrientedSimple {T : Type*} (E : Finset (T×T)) : Prop :=
  (∀ e ∈ E, e.1 ≠ e.2) ∧ (∀ e ∈ E, (e.2,e.1) ∉ E)
omit [Fintype W] in
theorem graphEdges_simple (O : Finset (W × W)) (N : I → Bool → Finset W)
  (hO : OrientedSimple O) : OrientedSimple (graphEdges O N) := by
  classical
  have edgeclass : ∀ p : V I W × V I W, p ∈ graphEdges O N ↔
    (∃ x y : W, (x,y) ∈ O ∧ p = (Sum.inl x, Sum.inl y)) ∨
    (∃ i : I, ∃ b : Bool, ∃ w : W, w ∈ N i b ∧ p = (Sum.inr (i,b), Sum.inl w)) ∨
    (∃ i : I, p = (Sum.inr (i,false), Sum.inr (i,true))) := by
    intro p
    simp only [graphEdges, Finset.mem_union, outsideEdges, neighborEdges, matchingEdges,
      Finset.mem_image, Finset.mem_biUnion, Finset.mem_univ, true_and]
    constructor
    · rintro ((⟨⟨x,y⟩,h,rfl⟩|⟨i,b,w,h,rfl⟩)|⟨i,rfl⟩)
      · exact Or.inl ⟨x,y,h,rfl⟩
      · exact Or.inr (Or.inl ⟨i,b,w,h,rfl⟩)
      · exact Or.inr (Or.inr ⟨i,rfl⟩)
    · rintro (⟨x,y,h,rfl⟩|⟨i,b,w,h,rfl⟩|⟨i,rfl⟩)
      · exact Or.inl (Or.inl ⟨(x,y),h,rfl⟩)
      · exact Or.inl (Or.inr ⟨i,b,w,h,rfl⟩)
      · exact Or.inr ⟨i,rfl⟩
  constructor
  · intro e he
    rcases (edgeclass e).mp he with ⟨x,y,h,rfl⟩|⟨i,b,w,h,rfl⟩|⟨i,rfl⟩
    · simpa using hO.1 (x,y) h
    · simp
    · simp
  · intro e he hr
    rcases (edgeclass e).mp he with ⟨x,y,h,rfl⟩|⟨i,b,w,h,rfl⟩|⟨i,rfl⟩
    · rcases (edgeclass _).mp hr with ⟨u,v,h',heq⟩|⟨j,b,w,h',heq⟩|⟨j,heq⟩
      · simp only [Prod.mk.injEq, Sum.inl.injEq] at heq
        obtain ⟨rfl,rfl⟩ := heq
        exact hO.2 (x,y) h h'
      · simp at heq
      · simp at heq
    · rcases (edgeclass _).mp hr with ⟨u,v,h',heq⟩|⟨j,c,z,h',heq⟩|⟨j,heq⟩ <;> simp at heq
    · rcases (edgeclass _).mp hr with ⟨u,v,h',heq⟩|⟨j,c,z,h',heq⟩|⟨j,heq⟩ <;> simp at heq
omit [Fintype W] in
theorem exact_target_with_reserves (N : I → Bool → Finset W) (o : W → Bool) (s : I → Bool → Bool)
  (Q : Finset I) (A B : ℤ) (ha : ∀ p ∈ Q, a N o p false = A ∧ a N o p true = B)
  (O : Finset (W × W)) (target : ℤ)
  (k : ℤ) (hk : target - induced (graphEdges O N) (assignment o s) = k)
  (h0 : k.toNat ≤ (statusClass Q s (false,false)).card)
  (h1 : k.toNat ≤ (statusClass Q s (true,false)).card)
  (h2 : k.toNat ≤ (statusClass Q s (false,true)).card)
  (h3 : (-k).toNat ≤ (statusClass Q s (true,true)).card)
  (h4 : 2 * (-k).toNat ≤ (statusClass Q s (false,false)).card) :
  ∃ s' : I → Bool → Bool, (∀ p ∉ Q, s' p = s p) ∧ induced (graphEdges O N) (assignment o s') = target := by
  by_cases hnon : 0 ≤ k
  · obtain ⟨s',hs',H⟩ := enough_reserve_plus N o s Q A B ha k.toNat h0 h1 h2 O
    refine ⟨s',hs',?_⟩
    rw [H,Int.toNat_of_nonneg hnon]
    omega
  · obtain ⟨s',hs',H⟩ := enough_reserve_minus N o s Q A B ha (-k).toNat h3 h4 O
    refine ⟨s',hs',?_⟩
    rw [H,Int.toNat_of_nonneg (show 0 ≤ -k by omega)]
    omega
end BalanceCorrection
#print axioms BalanceCorrection.V
#print axioms BalanceCorrection.bit
#print axioms BalanceCorrection.induced
#print axioms BalanceCorrection.outsideEdges
#print axioms BalanceCorrection.neighborEdges
#print axioms BalanceCorrection.matchingEdges
#print axioms BalanceCorrection.graphEdges
#print axioms BalanceCorrection.assignment
#print axioms BalanceCorrection.a
#print axioms BalanceCorrection.contribution
#print axioms BalanceCorrection.contribution_table
#print axioms BalanceCorrection.outside_count
#print axioms BalanceCorrection.matching_count
#print axioms BalanceCorrection.neighbor_count
#print axioms BalanceCorrection.outside_neighbor_disjoint
#print axioms BalanceCorrection.graph_matching_disjoint
#print axioms BalanceCorrection.exact_induced_count
#print axioms BalanceCorrection.reserveUpdate
#print axioms BalanceCorrection.sum_ite_mem_const
#print axioms BalanceCorrection.reserveCorrection
#print axioms BalanceCorrection.reserve_plus
#print axioms BalanceCorrection.reserve_minus
#print axioms BalanceCorrection.statusClass
#print axioms BalanceCorrection.status_disjoint
#print axioms BalanceCorrection.enough_reserve_plus
#print axioms BalanceCorrection.enough_reserve_minus
#print axioms BalanceCorrection.OrientedSimple
#print axioms BalanceCorrection.graphEdges_simple
#print axioms BalanceCorrection.exact_target_with_reserves
