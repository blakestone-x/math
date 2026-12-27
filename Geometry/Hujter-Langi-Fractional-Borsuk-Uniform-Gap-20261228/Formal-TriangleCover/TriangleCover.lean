import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Tactic
open Finset
open scoped BigOperators
namespace TriangleCover
variable {V : Type*} [Fintype V] [DecidableEq V]
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

abbrev Color := Bool ⊕ ((Fin 3 × Bool) ⊕ Fin 3)
def outside (T : Fin 3→V) (v : V) : Prop := ∀ i, v≠T i
def singleMiss (G : SimpleGraph V) (T : Fin 3→V) (v : V) (i : Fin 3) : Prop :=
  ∀ j, ¬G.Adj v (T j) ↔ j=i

def cover (G : SimpleGraph V) (T : Fin 3→V) (side : V→Bool) : Color→V→Prop
  | .inl c, v => outside T v ∧ side v=c
  | .inr (.inl (i,c)), v => v=T i ∨ (outside T v ∧ side v=c ∧ ¬G.Adj v (T i))
  | .inr (.inr i), v => v=T i ∨ (outside T v ∧ singleMiss G T v i)

def independent (G : SimpleGraph V) (P : V→Prop) : Prop :=
  ∀ v w, P v → P w → ¬G.Adj v w

theorem no_four (G : SimpleGraph V) (h : G.CliqueFree 4) (a b c d : V)
    (hab : G.Adj a b) (hac : G.Adj a c) (had : G.Adj a d)
    (hbc : G.Adj b c) (hbd : G.Adj b d) (hcd : G.Adj c d) : False := by
  classical
  apply h {a,b,c,d}
  constructor
  · intro x hx y hy hxy
    simp only [Finset.mem_coe,mem_insert,mem_singleton] at hx hy
    rcases hx with rfl|rfl|rfl|rfl <;> rcases hy with rfl|rfl|rfl|rfl <;>
      first | contradiction | assumption | exact G.symm ‹_›
  · simp [hab.ne,hac.ne,had.ne,hbc.ne,hbd.ne,hcd.ne]
theorem missed_exists (G : SimpleGraph V) (T : Fin 3→V)
    (hT : ∀ i j, i≠j → G.Adj (T i) (T j)) (h : G.CliqueFree 4) (v : V) :
    ∃ i, ¬G.Adj v (T i) := by
  by_contra! hn
  exact no_four G h v (T 0) (T 1) (T 2) (hn 0) (hn 1) (hn 2)
    (hT 0 1 (by decide)) (hT 0 2 (by decide)) (hT 1 2 (by decide))
theorem singleton_no_edge (G : SimpleGraph V) (T : Fin 3→V)
    (hT : ∀ i j, i≠j → G.Adj (T i) (T j)) (h : G.CliqueFree 4)
    (v w : V) (i : Fin 3) (hv : singleMiss G T v i) (hw : singleMiss G T w i) :
    ¬G.Adj v w := by
  intro hvw
  have hnV : ∀ j, j≠i → G.Adj v (T j) := fun j hj => Classical.byContradiction (fun hn => hj ((hv j).mp hn))
  have hnW : ∀ j, j≠i → G.Adj w (T j) := fun j hj => Classical.byContradiction (fun hn => hj ((hw j).mp hn))
  fin_cases i
  · exact no_four G h v w (T 1) (T 2) hvw (hnV 1 (by decide)) (hnV 2 (by decide))
      (hnW 1 (by decide)) (hnW 2 (by decide)) (hT 1 2 (by decide))
  · exact no_four G h v w (T 0) (T 2) hvw (hnV 0 (by decide)) (hnV 2 (by decide))
      (hnW 0 (by decide)) (hnW 2 (by decide)) (hT 0 2 (by decide))
  · exact no_four G h v w (T 0) (T 1) hvw (hnV 0 (by decide)) (hnV 1 (by decide))
      (hnW 0 (by decide)) (hnW 1 (by decide)) (hT 0 1 (by decide))

theorem cover_independent (G : SimpleGraph V) (T : Fin 3→V) (side : V→Bool)
    (hSide : ∀ v w, outside T v → outside T w → side v=side w → ¬G.Adj v w)
    (hSingle : ∀ v w i, outside T v → outside T w → singleMiss G T v i → singleMiss G T w i → ¬G.Adj v w) :
    ∀ c, independent G (cover G T side c) := by
  intro c v w hv hw
  rcases c with c|⟨⟨i,c⟩|i⟩
  · exact hSide v w hv.1 hw.1 (hv.2.trans hw.2.symm)
  · rcases hv with hv|hv <;> rcases hw with hw|hw
    · rw [hv,hw]; exact fun h => G.irrefl h
    · rw [hv]; exact fun h => hw.2.2 (G.symm h)
    · rw [hw]; exact hv.2.2
    · exact hSide v w hv.1 hw.1 (hv.2.1.trans hw.2.1.symm)
  · rcases hv with hv|hv <;> rcases hw with hw|hw
    · rw [hv,hw]; exact fun h => G.irrefl h
    · rw [hv]; exact fun h => (hw.2 i).mpr rfl (G.symm h)
    · rw [hw]; exact (hv.2 i).mpr rfl
    · exact hSingle v w i hv.1 hw.1 hv.2 hw.2

noncomputable def colorsAt (G : SimpleGraph V) (T : Fin 3→V) (side : V→Bool) (v : V) : Finset Color :=
  open Classical in univ.filter (fun c => cover G T side c v)
theorem three_color_count (G : SimpleGraph V) (T : Fin 3→V) (side : V→Bool)
    (hMiss : ∀ v, outside T v → ∃ i, ¬G.Adj v (T i)) :
    ∀ v, 3≤(colorsAt G T side v).card := by
  classical
  intro v
  by_cases hv : outside T v
  · obtain ⟨i,hi⟩ := hMiss v hv
    by_cases hsi : singleMiss G T v i
    · let S : Finset Color := {.inl (side v), .inr (.inl (i,side v)), .inr (.inr i)}
      have hs : S ⊆ colorsAt G T side v := by
        intro c hc
        simp [S] at hc
        rcases hc with rfl|rfl|rfl <;> simp [colorsAt,cover,hv,hi,hsi]
      have hh := card_le_card hs
      simpa [S] using hh
    · have hj : ∃ j, j≠i ∧ ¬G.Adj v (T j) := by
        by_contra! hn
        apply hsi
        intro j
        constructor
        · intro h
          exact Classical.byContradiction (fun hji => h (hn j hji))
        · rintro rfl; exact hi
      obtain ⟨j,hji,hj⟩ := hj
      let S : Finset Color := {.inl (side v), .inr (.inl (i,side v)), .inr (.inl (j,side v))}
      have hs : S ⊆ colorsAt G T side v := by
        intro c hc
        simp [S] at hc
        rcases hc with rfl|rfl|rfl <;> simp [colorsAt,cover,hv,hi,hj]
      have hh := card_le_card hs
      simpa [S,hji,hji.symm] using hh
  · unfold outside at hv
    push Not at hv
    obtain ⟨i,rfl⟩ := hv
    let S : Finset Color := {.inr (.inl (i,true)), .inr (.inl (i,false)), .inr (.inr i)}
    have hs : S ⊆ colorsAt G T side (T i) := by
      intro c hc
      simp [S] at hc
      rcases hc with rfl|rfl|rfl <;> simp [colorsAt,cover]
    have hh := card_le_card hs
    simpa [S] using hh

theorem color_card : Fintype.card Color=11 := by decide
/-- Literal 3-fold 11-coloring of any triangle-plus-bipartite K4-free graph. -/
theorem triangle_cover (G : SimpleGraph V) (T : Fin 3→V) (side : V→Bool)
    (hT : ∀ i j, i≠j → G.Adj (T i) (T j)) (h : G.CliqueFree 4)
    (hSide : ∀ v w, outside T v → outside T w → side v=side w → ¬G.Adj v w) :
    ∃ P : Color→V→Prop, (∀ c, independent G (P c)) ∧
      ∀ v, 3 ≤ (open Classical in univ.filter (fun c => P c v)).card := by
  refine ⟨cover G T side,?_,?_⟩
  · exact cover_independent G T side hSide (fun v w i hv hw h1 h2 => singleton_no_edge G T hT h v w i h1 h2)
  · exact three_color_count G T side (fun v _ => missed_exists G T hT h v)


abbrev UVertex := Fin 3 ⊕ (Bool × Fin 7)
def maskMiss (m : Fin 7) (i : Fin 3) : Prop := ((m.val+1).testBit i.val)=true
instance (m : Fin 7) (i : Fin 3) : Decidable (maskMiss m i) := by unfold maskMiss; infer_instance
def maskSingle (m : Fin 7) (i : Fin 3) : Prop := ∀ j, maskMiss m j ↔ j=i
instance (m : Fin 7) (i : Fin 3) : Decidable (maskSingle m i) := by unfold maskSingle; infer_instance
def uAdj : UVertex→UVertex→Prop
  | .inl i,.inl j => i≠j
  | .inl i,.inr (_,m) => ¬maskMiss m i
  | .inr (_,m),.inl i => ¬maskMiss m i
  | .inr (s,m),.inr (c,n) => s≠c ∧ ¬∃ i, maskSingle m i ∧ maskSingle n i
instance : DecidableRel uAdj := by
  intro a b
  rcases a with i|⟨c,m⟩ <;> rcases b with j|⟨d,n⟩ <;> unfold uAdj maskSingle maskMiss <;> infer_instance
def U : SimpleGraph UVertex where
  Adj := uAdj
  symm := by
    intro a b h
    rcases a with i|⟨c,m⟩ <;> rcases b with j|⟨d,n⟩
    · exact h.symm
    · exact h
    · exact h
    · exact ⟨h.1.symm,fun ⟨i,hi,hj⟩ => h.2 ⟨i,hj,hi⟩⟩
  loopless := by
    constructor
    intro a h
    rcases a with i|⟨c,m⟩
    · exact h rfl
    · exact h.1 rfl
instance : DecidableRel U.Adj := inferInstanceAs (DecidableRel uAdj)
def UT : Fin 3→UVertex := Sum.inl
def USide : UVertex→Bool
  | .inl _ => false
  | .inr (s,_) => s

theorem U_outside (v : UVertex) : outside UT v ↔ ∃ c m, v=Sum.inr (c,m) := by
  rcases v with i|⟨c,m⟩
  · constructor
    · intro h; exact False.elim (h i rfl)
    · rintro ⟨c,m,h⟩; cases h
  · constructor
    · intro _; exact ⟨c,m,rfl⟩
    · intro _ i h; cases h
theorem U_single (c : Bool) (m : Fin 7) (i : Fin 3) :
    singleMiss U UT (Sum.inr (c,m)) i ↔ maskSingle m i := by
  unfold singleMiss maskSingle
  simp [U,uAdj,UT]
theorem mask_nonempty : ∀ m : Fin 7, ∃ i : Fin 3, maskMiss m i := by decide +kernel
theorem mask_single_label (m : Fin 7) (i j : Fin 3) (hi : maskSingle m i) (hj : maskSingle m j) : i=j :=
  (hj i).mp ((hi i).mpr rfl)

theorem U_miss (v : UVertex) (hv : outside UT v) : ∃ i, ¬U.Adj v (UT i) := by
  obtain ⟨c,m,rfl⟩ := (U_outside v).mp hv
  obtain ⟨i,hi⟩ := mask_nonempty m
  exact ⟨i,fun h => h hi⟩
theorem U_side (v w : UVertex) (hv : outside UT v) (hw : outside UT w)
    (h : USide v=USide w) : ¬U.Adj v w := by
  obtain ⟨c,m,rfl⟩ := (U_outside v).mp hv
  obtain ⟨d,n,rfl⟩ := (U_outside w).mp hw
  exact fun hh => hh.1 h
theorem U_single_no_edge (v w : UVertex) (i : Fin 3) (hv : outside UT v) (hw : outside UT w)
    (h1 : singleMiss U UT v i) (h2 : singleMiss U UT w i) : ¬U.Adj v w := by
  obtain ⟨c,m,rfl⟩ := (U_outside v).mp hv
  obtain ⟨d,n,rfl⟩ := (U_outside w).mp hw
  exact fun h => h.2 ⟨i,(U_single c m i).mp h1,(U_single d n i).mp h2⟩

theorem U_cover : (∀ c, independent U (cover U UT USide c)) ∧ ∀ v, 3≤(colorsAt U UT USide v).card :=
  ⟨cover_independent U UT USide U_side U_single_no_edge,three_color_count U UT USide U_miss⟩
theorem U_card : Fintype.card UVertex=17 := by decide

/-- Every independent set in the universal template is contained in one
    of the eleven explicit independent sets. -/
theorem U_independent_subset (s : Finset UVertex)
    (hs : ∀ v∈s, ∀ w∈s, ¬U.Adj v w) : ∃ c : Color, ∀ v∈s, cover U UT USide c v := by
  classical
  by_cases hcross : ∃ m n : Fin 7, Sum.inr (true,m) ∈ s ∧ Sum.inr (false,n) ∈ s
  · obtain ⟨m,n,hm,hn⟩ := hcross
    have hpair : ∃ i, maskSingle m i ∧ maskSingle n i := by
      by_contra h
      exact hs _ hm _ hn ⟨by decide,h⟩
    obtain ⟨i,hi,hj⟩ := hpair
    refine ⟨.inr (.inr i),?_⟩
    intro v hv
    rcases v with j|⟨c,k⟩
    · left
      have hh : maskMiss m j := by
        by_contra hh
        exact hs _ hm _ hv hh
      exact congrArg Sum.inl ((hi j).mp hh)
    · right
      refine ⟨(U_outside _).mpr ⟨c,k,rfl⟩,(U_single c k i).mpr ?_⟩
      cases c
      · have hp : ∃ l, maskSingle m l ∧ maskSingle k l := by
          by_contra h
          exact hs _ hm _ hv ⟨by decide,h⟩
        obtain ⟨l,hl,hk⟩ := hp
        rw [← mask_single_label m l i hl hi]
        exact hk
      · have hp : ∃ l, maskSingle k l ∧ maskSingle n l := by
          by_contra h
          exact hs _ hv _ hn ⟨by decide,h⟩
        obtain ⟨l,hk,hl⟩ := hp
        rw [← mask_single_label n l i hl hj]
        exact hk
  · have hside : ∃ c : Bool, ∀ d m, Sum.inr (d,m)∈s → d=c := by
      by_cases h : ∃ m : Fin 7, Sum.inr (true,m)∈s
      · obtain ⟨m,hm⟩ := h
        refine ⟨true,?_⟩
        intro d n hn
        cases d
        · exact False.elim (hcross ⟨m,n,hm,hn⟩)
        · rfl
      · refine ⟨false,?_⟩
        intro d n hn
        cases d
        · rfl
        · exact False.elim (h ⟨n,hn⟩)
    obtain ⟨c,hc⟩ := hside
    by_cases ht : ∃ i : Fin 3, Sum.inl i∈s
    · obtain ⟨i,hi⟩ := ht
      refine ⟨.inr (.inl (i,c)),?_⟩
      intro v hv
      rcases v with j|⟨d,m⟩
      · left
        have h : j=i := Classical.byContradiction (fun hj => hs _ hv _ hi hj)
        exact congrArg Sum.inl h
      · right
        exact ⟨(U_outside _).mpr ⟨d,m,rfl⟩,hc d m hv,hs _ hv _ hi⟩
    · refine ⟨.inl c,?_⟩
      intro v hv
      rcases v with j|⟨d,m⟩
      · exact False.elim (ht ⟨j,hv⟩)
      · exact ⟨(U_outside _).mpr ⟨d,m,rfl⟩,hc d m hv⟩

/-- Integer numerator of the source fractional-dual weight (denominator 9). -/
def maskWeight (m : Fin 7) : ℕ :=
  if m.val=0 ∨ m.val=1 ∨ m.val=3 then 2
  else if m.val=2 ∨ m.val=4 ∨ m.val=5 then 1 else 0
def weight : UVertex→ℕ
  | .inl _ => 5
  | .inr (_,m) => maskWeight m
theorem weight_total : ∑ v : UVertex, weight v=33 := by decide +kernel
instance uCoverDecidable : ∀ c v, Decidable (cover U UT USide c v) := by
  intro c v
  rcases c with c|⟨⟨i,c⟩|i⟩ <;> unfold cover outside singleMiss <;> infer_instance
noncomputable def UCoverFin (c : Color) : Finset UVertex :=
  open Classical in univ.filter (fun v => cover U UT USide c v)

theorem UCover_weight_bound : ∀ c : Color, (∑ v∈UCoverFin c,weight v)≤9 := by
  have h : ∀ c : Color, (∑ v : UVertex, if cover U UT USide c v then weight v else 0)≤9 := by
    decide +kernel
  intro c
  have hh := h c
  simpa [UCoverFin,Finset.sum_filter] using hh

theorem independent_weight_bound (s : Finset UVertex)
    (hs : ∀ v∈s, ∀ w∈s, ¬U.Adj v w) : (∑ v∈s,weight v)≤9 := by
  obtain ⟨c,hc⟩ := U_independent_subset s hs
  have hsub : s ⊆ UCoverFin c := fun v hv => mem_filter.mpr ⟨mem_univ _,hc v hv⟩
  exact (sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _)).trans (UCover_weight_bound c)


/-- Exact fractional-dual certificate for every indexed multicoloring.
    Weights are the integers nine times the rational source weights. -/
theorem U_multicolor_lower {C : Type*} [Fintype C] [DecidableEq C]
    (P : C→UVertex→Prop) (k : ℕ) (hind : ∀ c, independent U (P c))
    (hcover : ∀ v, k≤(open Classical in univ.filter (fun c => P c v)).card) :
    33*k ≤ 9*Fintype.card C := by
  classical
  have hlo : ∑ v : UVertex, weight v*k ≤ ∑ v : UVertex, weight v*(univ.filter (fun c => P c v)).card :=
    sum_le_sum (fun v _ => Nat.mul_le_mul_left _ (hcover v))
  have hswap : (∑ v : UVertex, weight v*(univ.filter (fun c => P c v)).card) =
        ∑ c : C, ∑ v ∈ univ.filter (fun v => P c v),weight v := by
    calc
      _ = ∑ v : UVertex, ∑ c∈univ.filter (fun c => P c v),weight v := by
        apply sum_congr rfl
        intro v _
        simp [sum_const,nsmul_eq_mul,mul_comm]
      _ = _ := by simp_rw [sum_filter]; rw [sum_comm]
  have hup : (∑ c : C, ∑ v∈univ.filter (fun v => P c v),weight v)≤∑ c : C,9 := by
    apply sum_le_sum
    intro c _
    apply independent_weight_bound
    intro v hv w hw
    exact hind c v w (mem_filter.mp hv).2 (mem_filter.mp hw).2
  rw [← sum_mul,weight_total,hswap] at hlo
  simpa [mul_comm] using hlo.trans hup

/-- A general k-fold indexed cover yields the clique-size bound by disjoint
    color sets. Applied to U's 3-fold cover this proves U is K4-free. -/
theorem U_cliqueFree : U.CliqueFree 4 := by
  classical
  intro s hs
  have hsum : (∑ v∈s,(colorsAt U UT USide v).card)≤Fintype.card Color := by
    have hd : ∀ a ∈ s, ∀ b ∈ s, a≠b → Disjoint (colorsAt U UT USide a) (colorsAt U UT USide b) := by
      intro a ha b hb hab
      rw [Finset.disjoint_left]
      intro c hca hcb
      have hca' : cover U UT USide c a := by simpa [colorsAt] using hca
      have hcb' : cover U UT USide c b := by simpa [colorsAt] using hcb
      exact U_cover.1 c a b hca' hcb' (hs.1 ha hb hab)
    have he : (s.biUnion (colorsAt U UT USide)).card =
        ∑ v∈s,(colorsAt U UT USide v).card := card_biUnion hd
    rw [← he]
    exact card_le_univ _
  have hlo : (∑ _v∈s,3)≤∑ v∈s,(colorsAt U UT USide v).card :=
    sum_le_sum (fun v _ => U_cover.2 v)
  simp [hs.2,color_card] at hlo hsum
  omega


noncomputable def rationalWeight (v : UVertex) : ℚ := (weight v:ℚ)/9
theorem rationalWeight_total : ∑ v : UVertex,rationalWeight v=11/3 := by
  unfold rationalWeight
  rw [← sum_div,← Nat.cast_sum,weight_total]
  norm_num
theorem rationalWeight_independent (s : Finset UVertex)
    (hs : ∀ v∈s, ∀ w∈s, ¬U.Adj v w) :
    ∑ v∈s,rationalWeight v≤1 := by
  unfold rationalWeight
  rw [← sum_div,← Nat.cast_sum,div_le_iff₀ (by norm_num : (0:ℚ)<9)]
  exact_mod_cast (independent_weight_bound s hs)

theorem U_triangle : ∀ i j, i≠j → U.Adj (UT i) (UT j) := by
  intro i j h
  exact h
/-- Exact sharp certificate, using actual finite independent families and
    rational weights; no geometric embedding is asserted. -/
theorem U_sharp :
    U.CliqueFree 4 ∧ (∀ i j, i≠j → U.Adj (UT i) (UT j)) ∧
    (∀ v w, outside UT v → outside UT w → USide v=USide w → ¬U.Adj v w) ∧
    (∃ P : Color→UVertex→Prop, (∀ c, independent U (P c)) ∧
      ∀ v, 3≤(open Classical in univ.filter (fun c => P c v)).card) ∧
    ∀ {C : Type} [Fintype C] [DecidableEq C] (P : C→UVertex→Prop) (k : ℕ),
      (∀ c, independent U (P c)) →
      (∀ v, k≤(open Classical in univ.filter (fun c => P c v)).card) →
      11*k≤3*Fintype.card C := by
  refine ⟨U_cliqueFree,U_triangle,U_side,⟨cover U UT USide,U_cover.1,U_cover.2⟩,?_⟩
  intro C _ _ P k h1 h2
  have hh := U_multicolor_lower P k h1 h2
  omega


/-- This sharp abstract template has two vertex-disjoint triangles.
Hence its 11/3 dual does not purport to be a geometric diameter witness. -/
theorem U_two_disjoint_triangles :
    ∃ A B : Finset UVertex, U.IsNClique 3 A ∧ U.IsNClique 3 B ∧ Disjoint A B := by
  let A : Finset UVertex := {Sum.inl 0,Sum.inr (true,1),Sum.inr (false,3)}
  let B : Finset UVertex := {Sum.inl 1,Sum.inr (true,0),Sum.inr (false,4)}
  refine ⟨A,B,?_,?_,?_⟩
  · constructor
    · intro a ha b hb hne
      simp [A] at ha hb
      rcases ha with rfl|rfl|rfl <;> rcases hb with rfl|rfl|rfl <;>
        first | contradiction | decide +kernel
    · decide +kernel
  · constructor
    · intro a ha b hb hne
      simp [B] at ha hb
      rcases ha with rfl|rfl|rfl <;> rcases hb with rfl|rfl|rfl <;>
        first | contradiction | decide +kernel
    · decide +kernel
  · decide +kernel


theorem mask_realization : ∀ p : Fin 3→Bool, (∃ i,p i=true) →
    ∃ m : Fin 7, ∀ i, maskMiss m i ↔ p i=true := by decide +kernel

theorem triangle_label_exists (T : Fin 3→V) (v : V) (h : ¬outside T v) :
    ∃ i, v=T i := by
  unfold outside at h
  push Not at h
  exact h

/-- Universal template homomorphism by side and exact missing labels. -/
theorem universal_template (G : SimpleGraph V) (T : Fin 3→V) (side : V→Bool)
    (hT : ∀ i j, i≠j → G.Adj (T i) (T j)) (h : G.CliqueFree 4)
    (hSide : ∀ v w, outside T v → outside T w → side v=side w → ¬G.Adj v w) :
    Nonempty (G →g U) := by
  classical
  have exMask : ∀ v, ∃ m : Fin 7, ∀ i, maskMiss m i ↔ ¬G.Adj v (T i) := by
    intro v
    obtain ⟨i,hi⟩ := missed_exists G T hT h v
    obtain ⟨m,hm⟩ := mask_realization (fun i => decide (¬G.Adj v (T i))) ⟨i,by simpa using hi⟩
    exact ⟨m,fun i => by simpa using hm i⟩
  choose m hm using exMask
  let map : V→UVertex := fun v => if hv : outside T v then .inr (side v,m v)
    else .inl (Classical.choose (triangle_label_exists T v hv))
  refine ⟨⟨map,?_⟩⟩
  intro v w hvw
  by_cases hv : outside T v <;> by_cases hw : outside T w
  · change U.Adj (map v) (map w)
    simp only [map,hv,hw,dite_true]
    change side v≠side w ∧ ¬∃ i, maskSingle (m v) i ∧ maskSingle (m w) i
    refine ⟨fun he => hSide v w hv hw he hvw,?_⟩
    rintro ⟨i,hi,hj⟩
    have hi' : singleMiss G T v i := fun j => (hm v j).symm.trans (hi j)
    have hj' : singleMiss G T w i := fun j => (hm w j).symm.trans (hj j)
    exact singleton_no_edge G T hT h v w i hi' hj' hvw
  · change U.Adj (map v) (map w)
    simp only [map,hv,hw,dite_true,dite_false]
    let j := Classical.choose (triangle_label_exists T w hw)
    have hj : w=T j := Classical.choose_spec (triangle_label_exists T w hw)
    change ¬maskMiss (m v) j
    intro hn
    exact (hm v j).mp hn (hj ▸ hvw)
  · change U.Adj (map v) (map w)
    simp only [map,hv,hw,dite_true,dite_false]
    let i := Classical.choose (triangle_label_exists T v hv)
    have hi : v=T i := Classical.choose_spec (triangle_label_exists T v hv)
    change ¬maskMiss (m w) i
    intro hn
    exact (hm w i).mp hn (hi ▸ G.symm hvw)
  · change U.Adj (map v) (map w)
    simp only [map,hv,hw,dite_false]
    let i := Classical.choose (triangle_label_exists T v hv)
    let j := Classical.choose (triangle_label_exists T w hw)
    have hi : v=T i := Classical.choose_spec (triangle_label_exists T v hv)
    have hj : w=T j := Classical.choose_spec (triangle_label_exists T w hw)
    change i≠j
    intro he
    apply hvw.ne
    rw [hi,hj,he]

end TriangleCover

#print axioms TriangleCover.Color
#print axioms TriangleCover.outside
#print axioms TriangleCover.singleMiss
#print axioms TriangleCover.cover
#print axioms TriangleCover.independent
#print axioms TriangleCover.no_four
#print axioms TriangleCover.missed_exists
#print axioms TriangleCover.singleton_no_edge
#print axioms TriangleCover.cover_independent
#print axioms TriangleCover.colorsAt
#print axioms TriangleCover.three_color_count
#print axioms TriangleCover.color_card
#print axioms TriangleCover.triangle_cover
#print axioms TriangleCover.UVertex
#print axioms TriangleCover.maskMiss
#print axioms TriangleCover.maskSingle
#print axioms TriangleCover.uAdj
#print axioms TriangleCover.U
#print axioms TriangleCover.UT
#print axioms TriangleCover.USide
#print axioms TriangleCover.U_outside
#print axioms TriangleCover.U_single
#print axioms TriangleCover.mask_nonempty
#print axioms TriangleCover.mask_single_label
#print axioms TriangleCover.U_miss
#print axioms TriangleCover.U_side
#print axioms TriangleCover.U_single_no_edge
#print axioms TriangleCover.U_cover
#print axioms TriangleCover.U_card
#print axioms TriangleCover.U_independent_subset
#print axioms TriangleCover.maskWeight
#print axioms TriangleCover.weight
#print axioms TriangleCover.weight_total
#print axioms TriangleCover.UCoverFin
#print axioms TriangleCover.UCover_weight_bound
#print axioms TriangleCover.independent_weight_bound
#print axioms TriangleCover.U_multicolor_lower
#print axioms TriangleCover.U_cliqueFree
#print axioms TriangleCover.rationalWeight
#print axioms TriangleCover.rationalWeight_total
#print axioms TriangleCover.rationalWeight_independent
#print axioms TriangleCover.U_triangle
#print axioms TriangleCover.U_sharp
#print axioms TriangleCover.U_two_disjoint_triangles
#print axioms TriangleCover.mask_realization
#print axioms TriangleCover.triangle_label_exists
#print axioms TriangleCover.universal_template
