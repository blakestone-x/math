import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

set_option linter.unusedSectionVars false

namespace RobustDomination
open Finset SimpleGraph
noncomputable section
local instance classicalDec (p : Prop) : Decidable p := Classical.propDecidable p
variable {V C : Type*} [DecidableEq V] [Fintype C] [DecidableEq C]

def missed (good : V→C→Prop) (W : Finset V) (S : Finset C) : Finset V :=
  by classical exact W.filter (fun v=>∀ c∈S,¬good v c)

def badClones (good : V→C→Prop) (v : V) : Finset C :=
  by classical exact univ.filter (fun c=>¬good v c)

@[simp] theorem mem_missed (good : V→C→Prop) (W : Finset V) (S : Finset C) (v : V) :
    v∈missed good W S ↔ v∈W ∧ ∀ c∈S,¬good v c := by classical simp [missed]

@[simp] theorem mem_badClones (good : V→C→Prop) (v : V) (c : C) :
    c∈badClones good v ↔ ¬good v c := by classical simp [badClones]

theorem missed_singleton (good : V→C→Prop) (W : Finset V) (c : C) :
    missed good W {c}=W.filter (fun v=>¬good v c) := by
  classical
  ext v
  simp only [mem_missed,mem_singleton,mem_filter]
  aesop

theorem missed_insert (good : V→C→Prop) (W : Finset V) (S : Finset C) (c : C) :
    missed good W (insert c S)=missed good (missed good W {c}) S := by
  ext v
  simp only [mem_missed,mem_insert,mem_singleton]
  aesop

theorem sum_missed_singletons (good : V→C→Prop) (W : Finset V) :
    ∑ c : C,(missed good W {c}).card=∑ v∈W,(badClones good v).card := by
  classical
  simp_rw [missed_singleton,card_filter]
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro v hv
  simp [badClones,card_filter]

-- Deterministic averaging replaces sampling without replacement. Repeated
-- choices are harmless, since only the resulting selected-set size matters.
theorem exists_shrinking_clone (good : V→C→Prop) (W : Finset V) (D : ℕ)
    (hC : 0<Fintype.card C) (hD : ∀ v∈W,(badClones good v).card≤D) :
    ∃ c : C,Fintype.card C*(missed good W {c}).card≤D*W.card := by
  classical
  by_contra! h
  have hs : ∑ c : C,(D*W.card) < ∑ c : C,Fintype.card C*(missed good W {c}).card := by
    apply Finset.sum_lt_sum_of_nonempty
    · exact Finset.univ_nonempty_iff.mpr (Fintype.card_pos_iff.mp hC)
    · intro c hc
      exact h c
  rw [←Finset.mul_sum] at hs
  have hright : ∑ c : C,Fintype.card C*(missed good W {c}).card = Fintype.card C*(∑ c : C,(missed good W {c}).card) := (Finset.mul_sum _ _ _).symm
  rw [hright,sum_missed_singletons] at hs
  have hsum : ∑ v∈W,(badClones good v).card≤D*W.card := by
    calc
      _ ≤ ∑ v∈W,D := Finset.sum_le_sum hD
      _ = _ := by simp [Nat.mul_comm]
  have hh := Nat.mul_le_mul_left (Fintype.card C) hsum
  simp at hs
  rw [show D*(Fintype.card C*W.card)=Fintype.card C*(D*W.card) by ring] at hs
  exact (not_lt_of_ge hh) hs

theorem choose_few_clones (good : V→C→Prop) (W : Finset V) (D t : ℕ)
    (hC : 0<Fintype.card C) (hD : ∀ v∈W,(badClones good v).card≤D) :
    ∃ S : Finset C,S.card≤t ∧
      (Fintype.card C)^t*(missed good W S).card≤D^t*W.card := by
  induction t generalizing W with
  | zero =>
    refine ⟨∅,by simp,?_⟩
    simp [missed]
  | succ t ih =>
    obtain ⟨c,hc⟩ := exists_shrinking_clone good W D hC hD
    let W' := missed good W {c}
    have hW' : W'⊆W := by intro v hv; exact (mem_missed _ _ _ _).1 hv |>.1
    obtain ⟨S,hS,hb⟩ := ih W' (fun v hv=>hD v (hW' hv))
    refine ⟨insert c S,(card_insert_le _ _).trans (Nat.add_le_add_right hS 1),?_⟩
    rw [missed_insert, pow_succ, pow_succ]
    change Fintype.card C ^ t * Fintype.card C * (missed good W' S).card≤D^t*D*W.card
    calc
      _ = Fintype.card C*(Fintype.card C^t*(missed good W' S).card) := by ring
      _ ≤ Fintype.card C*(D^t*W'.card) := Nat.mul_le_mul_left _ hb
      _ = D^t*(Fintype.card C*W'.card) := by ring
      _ ≤ D^t*(D*W.card) := Nat.mul_le_mul_left _ hc
      _ = _ := by ring

theorem covering_few_clones (good : V→C→Prop) (W : Finset V) (D t : ℕ)
    (hC : 0<Fintype.card C) (hD : ∀ v∈W,(badClones good v).card≤D)
    (hbudget : D^t*W.card<(Fintype.card C)^t) :
    ∃ S : Finset C,S.card≤t ∧ ∀ v∈W,∃ c∈S,good v c := by
  classical
  obtain ⟨S,hS,hb⟩ := choose_few_clones good W D t hC hD
  refine ⟨S,hS,?_⟩
  have he : (missed good W S).card=0 := by
    by_contra hn
    have h := Nat.mul_le_mul_left ((Fintype.card C)^t) (show 1≤(missed good W S).card by omega)
    omega
  intro v hv
  by_contra! hh
  have hm : v∈missed good W S := (mem_missed _ _ _ _).2 ⟨hv,hh⟩
  exact (card_eq_zero.1 he ▸ hm : v∈(∅:Finset V)) |> notMem_empty v

section Split
variable {I U : Type*} [Fintype I] [DecidableEq I] [Fintype U] [DecidableEq U]

abbrev Vertex (I U C : Type*) := (I×C) ⊕ (U×C)

def splitGraph (inc : I→U→Prop) : SimpleGraph (Vertex I U C) where
  Adj x y := match x,y with
    | Sum.inl a,Sum.inl b => a≠b
    | Sum.inl a,Sum.inr b => inc a.1 b.1
    | Sum.inr a,Sum.inl b => inc b.1 a.1
    | Sum.inr _,Sum.inr _ => False
  symm := by
    intro x y h
    cases x <;> cases y
    · exact Ne.symm h
    · exact h
    · exact h
    · exact h
  loopless := ⟨fun x=>by cases x <;> simp⟩

def closedAdj {X : Type*} (G : SimpleGraph X) (x y : X) : Prop := x=y ∨ G.Adj x y

def Dominates {X : Type*} (G : SimpleGraph X) (S : Finset X) : Prop :=
  ∀ v,∃ s∈S,closedAdj G v s

def Covers (inc : I→U→Prop) (J : Finset I) : Prop :=
  ∀ x,∃ i∈J,inc i x

def edits {X : Type*} (G H : SimpleGraph X) : SimpleGraph X := (G \ H) ⊔ (H \ G)
local instance (X : Type*) (G : SimpleGraph X) : DecidableRel G.Adj := Classical.decRel _

def EditBound {X : Type*} [Fintype X] (G H : SimpleGraph X) (D : ℕ) : Prop :=
  ∀ x,(edits G H).degree x≤D

theorem closedAdj_deleted {X : Type*} {G H : SimpleGraph X} {x y : X}
    (hg : closedAdj G x y) (hh : ¬closedAdj H x y) :
    (edits G H).Adj x y := by
  change (G.Adj x y ∧ ¬H.Adj x y) ∨ (H.Adj x y ∧ ¬G.Adj x y)
  unfold closedAdj at *
  tauto

theorem closedAdj_added {X : Type*} {G H : SimpleGraph X} {x y : X}
    (hg : ¬closedAdj G x y) (hh : closedAdj H x y) :
    (edits G H).Adj x y := by
  change (G.Adj x y ∧ ¬H.Adj x y) ∨ (H.Adj x y ∧ ¬G.Adj x y)
  unfold closedAdj at *
  tauto

theorem closed_block_neighbors (inc : I→U→Prop) {J : Finset I}
    (hcov : Covers inc J) (hJ : J.Nonempty) (v : Vertex I U C) :
    ∃ j∈J,∀ c : C,closedAdj (splitGraph inc) v (Sum.inl (j,c)) := by
  cases v with
  | inl a =>
    obtain ⟨j,hj⟩ := hJ
    refine ⟨j,hj,?_⟩
    intro c
    change Sum.inl a=Sum.inl (j,c) ∨ a≠(j,c)
    simpa using em (a=(j,c))
  | inr a =>
    obtain ⟨j,hj,hinc⟩ := hcov a.1
    exact ⟨j,hj,fun c=>Or.inr hinc⟩

theorem bad_clone_bound (inc : I→U→Prop) (H : SimpleGraph (Vertex I U C)) (D : ℕ)
    (hD : EditBound (splitGraph inc) H D) (v : Vertex I U C) (j : I)
    (hgood : ∀ c : C,closedAdj (splitGraph inc) v (Sum.inl (j,c))) :
    (badClones (fun v c=>closedAdj H v (Sum.inl (j,c))) v).card≤D := by
  let W:=badClones (fun v c=>closedAdj H v (Sum.inl (j,c))) v
  let f : W → (edits (splitGraph inc) H).neighborSet v := fun x=>
    ⟨Sum.inl (j,x.val),closedAdj_deleted (hgood x.val) ((mem_badClones (fun v c=>closedAdj H v (Sum.inl (j,c))) v x.val).1 x.property)⟩
  have hi : Function.Injective f := by
    intro x y he
    apply Subtype.ext
    exact (Prod.mk.inj (Sum.inl.inj (congrArg Subtype.val he))).2
  have h := Fintype.card_le_of_injective f hi
  rw [Fintype.card_coe,card_neighborSet_eq_degree] at h
  exact h.trans (hD v)

theorem robust_complete (inc : I→U→Prop) (H : SimpleGraph (Vertex I U C))
    (D t : ℕ) (J : Finset I) (hcov : Covers inc J) (hJ : J.Nonempty)
    (hC : 0<Fintype.card C) (hD : EditBound (splitGraph inc) H D)
    (hbudget : D^t*Fintype.card (Vertex I U C)<(Fintype.card C)^t) :
    ∃ S : Finset (Vertex I U C),S.card≤t*J.card ∧ Dominates H S := by
  classical
  have hdes (v : Vertex I U C) := closed_block_neighbors inc hcov hJ v
  let j : Vertex I U C→I := fun v=>Classical.choose (hdes v)
  have hj (v : Vertex I U C) : j v∈J ∧ ∀ c : C,closedAdj (splitGraph inc) v (Sum.inl (j v,c)) :=
    Classical.choose_spec (hdes v)
  let W (i : I) := univ.filter (fun v=>j v=i)
  have hchoose (i : I) :
      ∃ T : Finset C,T.card≤t ∧ ∀ v∈W i,∃ c∈T,closedAdj H v (Sum.inl (i,c)) := by
    apply covering_few_clones _ _ D t hC
    · intro v hv
      have he : j v=i := (mem_filter.1 hv).2
      exact bad_clone_bound inc H D hD v i (by simpa [he] using (hj v).2)
    · exact lt_of_le_of_lt (Nat.mul_le_mul_left _ (card_le_univ _)) hbudget
  let T (i : I) := Classical.choose (hchoose i)
  have hT (i : I) := Classical.choose_spec (hchoose i)
  let A (i : I) : Finset (Vertex I U C) := (T i).image (fun c=>Sum.inl (i,c))
  let S := J.biUnion A
  refine ⟨S,?_,?_⟩
  · calc
      _ ≤ ∑ i∈J,(A i).card := Finset.card_biUnion_le
      _ ≤ ∑ i∈J,t := Finset.sum_le_sum (fun i hi=>(card_image_le).trans (hT i).1)
      _ = _ := by simp [Nat.mul_comm]
  · intro v
    have hv : v∈W (j v) := by simp [W]
    obtain ⟨c,hc,hgood⟩ := (hT (j v)).2 v hv
    exact ⟨Sum.inl (j v,c),mem_biUnion.2 ⟨j v,(hj v).1,mem_image.2 ⟨c,hc,rfl⟩⟩,hgood⟩

def chosenLabel (f : U→I) (s : Vertex I U C) : I :=
  match s with
  | Sum.inl a=>a.1
  | Sum.inr a=>f a.1

def elementBlock (x : U) : Finset (Vertex I U C) :=
  univ.image (fun c : C=>Sum.inr (x,c))

theorem elementBlock_card (x : U) : (elementBlock (I:=I) (C:=C) x).card=Fintype.card C := by
  rw [elementBlock,card_image_of_injective,card_univ]
  intro a b he
  exact (Prod.mk.inj (Sum.inr.inj he)).2

theorem uncovered_block_never_closed (inc : I→U→Prop) (f : U→I)
    (hf : ∀ x,inc (f x) x) (S : Finset (Vertex I U C)) (x : U)
    (hx : ∀ i∈S.image (chosenLabel f),¬inc i x)
    {v s : Vertex I U C} (hv : v∈elementBlock x) (hs : s∈S) :
    ¬closedAdj (splitGraph inc) v s := by
  obtain ⟨c,_,rfl⟩ := mem_image.1 hv
  have hs' : chosenLabel f s∈S.image (chosenLabel f) := mem_image.2 ⟨s,hs,rfl⟩
  have hn := hx _ hs'
  cases s with
  | inl a =>
    intro h
    exact h.elim (by simp) (fun ha=>hn ha)
  | inr a =>
    intro h
    rcases h with he|he
    · have h := (Prod.mk.inj (Sum.inr.inj he)).1
      subst x
      exact hn (hf a.1)
    · exact he

theorem robust_sound (inc : I→U→Prop) (H : SimpleGraph (Vertex I U C))
    (D K : ℕ) (f : U→I) (hf : ∀ x,inc (f x) x)
    (hNO : ∀ J : Finset I,J.card≤K → ¬Covers inc J)
    (hD : EditBound (splitGraph inc) H D) (hb : K*D<Fintype.card C) :
    ∀ S : Finset (Vertex I U C),S.card≤K → ¬Dominates H S := by
  classical
  intro S hS hdom
  let J := S.image (chosenLabel f)
  have hJ : J.card≤K := card_image_le.trans hS
  have hn := hNO J hJ
  unfold Covers at hn
  push Not at hn
  obtain ⟨x,hx⟩ := hn
  let E := elementBlock (I:=I) (C:=C) x
  let N (v : Vertex I U C) := (edits (splitGraph inc) H).neighborFinset v
  have hsub : E⊆S.biUnion N := by
    intro v hv
    obtain ⟨s,hs,hclosed⟩ := hdom v
    have hnot := uncovered_block_never_closed inc f hf S x hx hv hs
    have he := closedAdj_added hnot hclosed
    exact mem_biUnion.2 ⟨s,hs,(mem_neighborFinset _ _ _).2 he.symm⟩
  have hh : E.card≤K*D := calc
    _ ≤ (S.biUnion N).card := card_le_card hsub
    _ ≤ ∑ v∈S,(N v).card := card_biUnion_le
    _ ≤ ∑ v∈S,D := Finset.sum_le_sum (fun v _=>by rw [card_neighborFinset_eq_degree]; exact hD v)
    _ = S.card*D := by simp
    _ ≤ K*D := Nat.mul_le_mul_right D hS
  rw [show E.card=Fintype.card C by exact elementBlock_card x] at hh
  omega

-- Both sides at the exact finite resource inequalities.
theorem split_robust_gap (inc : I→U→Prop) (H : SimpleGraph (Vertex I U C))
    (D t k : ℕ) (f : U→I) (hf : ∀ x,inc (f x) x)
    (hC : 0<Fintype.card C) (hD : EditBound (splitGraph inc) H D)
    (hcomp : D^t*Fintype.card (Vertex I U C)<(Fintype.card C)^t)
    (hsound : (t*k)*D<Fintype.card C) :
    ((∃ J : Finset I,J.Nonempty ∧ J.card≤k ∧ Covers inc J) →
      ∃ S : Finset (Vertex I U C),S.card≤t*k ∧ Dominates H S) ∧
    ((∀ J : Finset I,J.card≤t*k → ¬Covers inc J) →
      ∀ S : Finset (Vertex I U C),S.card≤t*k → ¬Dominates H S) := by
  constructor
  · rintro ⟨J,hn,hk,hcov⟩
    obtain ⟨S,hS,hdom⟩ := robust_complete inc H D t J hcov hn hC hD hcomp
    exact ⟨S,hS.trans (Nat.mul_le_mul_left t hk),hdom⟩
  · intro hno
    exact robust_sound inc H D (t*k) f hf hno hD hsound

end Split

-- Explicit integer choice sufficient for every exponent 1−1/b (b≥2).
-- A smaller target radius only weakens the adversary.
theorem integer_radius_bound {m b D : ℕ} (hb : 1≤b)
    (hD : D^b≤(m^(4*b))^(b-1)) :
    D≤m^(4*b-4) := by
  have he : (4*b)*(b-1)=(4*b-4)*b := by
    have h : 4*b-4=4*(b-1) := by omega
    rw [h]
    ring
  rw [←pow_mul,he,pow_mul] at hD
  by_contra! h
  exact (not_lt_of_ge hD) (Nat.pow_lt_pow_left h (by omega))

theorem integer_resource_bounds {m b k D : ℕ} (hb : 1≤b)
    (hm : 3*b+2≤m) (hk : k≤m)
    (hD : D≤m^(4*b-4)) :
    D^(3*b)*(m*m^(4*b-1)) < (m^(4*b-1))^(3*b) ∧
      (3*b*k)*D<m^(4*b-1) := by
  let e:=4*b-4
  have h1 : 4*b-1=e+3 := by dsimp [e]; omega
  have h2 : e+4=4*b := by dsimp [e]; omega
  have hm' : 1<m := by omega
  have hpos : 0<m^e := Nat.pow_pos (by omega)
  constructor
  · calc
      _ ≤ (m^e)^(3*b)*(m*m^(4*b-1)) := Nat.mul_le_mul_right _
        (Nat.pow_le_pow_left hD _)
      _ = m^(e*(3*b)+e+4) := by rw [←pow_mul,h1,←pow_succ',←pow_add]; congr 1
      _ < (m^(4*b-1))^(3*b) := by
        rw [←pow_mul,h1]
        apply Nat.pow_lt_pow_right hm'
        have heq : (e+3)*(3*b)=e*(3*b)+9*b := by ring
        rw [heq]
        omega
  · calc
      _ ≤ (3*b*m)*m^e := Nat.mul_le_mul (Nat.mul_le_mul_left _ hk) hD
      _ < (m*m)*m^e := Nat.mul_lt_mul_of_pos_right
        (Nat.mul_lt_mul_of_pos_right (by omega) (by omega)) hpos
      _ ≤ m^(4*b-1) := by
        rw [h1,pow_add]
        have h : m*m≤m^3 := by rw [show m^3=m*m*m by ring]; exact Nat.le_mul_of_pos_right _ (by omega)
        exact (Nat.mul_le_mul_right (m^e) h).trans_eq (Nat.mul_comm _ _)

theorem finite_clone_budget {a u b k D : ℕ} (hb : 1≤b)
    (hm : 3*b+2≤a+u) (hk : k≤a+u)
    (hD : D^b≤(((a+u)^(4*b))^(b-1))) :
    let L:=(a+u)^(4*b-1)
    D^(3*b)*((a+u)*L)<L^(3*b) ∧ (3*b*k)*D<L := by
  exact integer_resource_bounds hb hm hk (integer_radius_bound hb hD)

-- Specialize the actual split graph to the explicit integer blow-up.
theorem explicit_power_split_gap {I U : Type*} [Fintype I] [DecidableEq I]
    [Fintype U] [DecidableEq U]
    (inc : I→U→Prop) (b k D : ℕ) (f : U→I) (hf : ∀ x,inc (f x) x)
    (hb : 1≤b) (hm : 3*b+2≤Fintype.card I+Fintype.card U) (hk : k≤Fintype.card I+Fintype.card U)
    (hD : D^b≤((Fintype.card I+Fintype.card U)^(4*b))^(b-1))
    (H : SimpleGraph (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1)))))
    (hE : EditBound (splitGraph inc) H D) :
    ((∃ J : Finset I,J.Nonempty ∧ J.card≤k ∧ Covers inc J) →
      ∃ S : Finset (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1)))),
        S.card≤3*b*k ∧ Dominates H S) ∧
    ((∀ J : Finset I,J.card≤3*b*k → ¬Covers inc J) →
      ∀ S : Finset (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1)))),
        S.card≤3*b*k → ¬Dominates H S) := by
  have h := finite_clone_budget hb hm hk hD
  dsimp at h
  apply split_robust_gap inc H D (3*b) k f hf _ hE _ _
  · simp only [Fintype.card_fin]
    exact Nat.pow_pos (by omega)
  · simp only [Vertex,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
    rw [←Nat.add_mul]
    exact h.1
  · simpa using h.2

theorem floor_radius_power (N b : ℕ) (hb : 0<b) :
    (⌊(N:ℝ)^((b-1:ℕ)/(b:ℝ))⌋₊)^b≤N^(b-1) := by
  have hN : 0≤(N:ℝ) := by positivity
  have hnon : 0≤(N:ℝ)^((b-1:ℕ)/(b:ℝ)) := Real.rpow_nonneg hN _
  have hf := Nat.floor_le hnon
  have hp : ((⌊(N:ℝ)^((b-1:ℕ)/(b:ℝ))⌋₊:ℕ):ℝ)^b ≤
      ((N:ℝ)^((b-1:ℕ)/(b:ℝ)))^b :=
    pow_le_pow_left₀ (by positivity) hf _
  rw [←Real.rpow_mul_natCast hN,show ((b-1:ℕ):ℝ)/(b:ℝ)*(b:ℝ)=((b-1:ℕ):ℝ) by field_simp,Real.rpow_natCast] at hp
  exact_mod_cast hp

theorem actual_floor_power_budget {a u b k : ℕ} (hb : 1≤b)
    (hm : 3*b+2≤a+u) (hk : k≤a+u) :
    let L:=(a+u)^(4*b-1)
    let N:=(a+u)^(4*b)
    let D:=⌊(N:ℝ)^((b-1:ℕ)/(b:ℝ))⌋₊
    D^(3*b)*((a+u)*L)<L^(3*b) ∧ (3*b*k)*D<L := by
  dsimp
  exact finite_clone_budget hb hm hk (floor_radius_power _ _ (by omega))

theorem explicit_vertex_count {I U : Type*} [Fintype I] [Fintype U] (b : ℕ) (hb : 1≤b) :
    Fintype.card (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1))))=
      (Fintype.card I+Fintype.card U)^(4*b) := by
  simp only [Vertex,Fintype.card_sum,Fintype.card_prod,Fintype.card_fin]
  rw [←Nat.add_mul,←pow_succ',show 4*b-1+1=4*b by omega]

theorem actual_frozen_floor_split_gap {I U : Type*} [Fintype I] [DecidableEq I]
    [Fintype U] [DecidableEq U]
    (inc : I→U→Prop) (b k : ℕ) (f : U→I) (hf : ∀ x,inc (f x) x)
    (hb : 1≤b) (hm : 3*b+2≤Fintype.card I+Fintype.card U) (hk : k≤Fintype.card I+Fintype.card U)
    (H : SimpleGraph (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1)))))
    (hE : EditBound (splitGraph inc) H
      ⌊(Fintype.card (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1)))):ℝ)^
        ((b-1:ℕ)/(b:ℝ))⌋₊) :
    ((∃ J : Finset I,J.Nonempty ∧ J.card≤k ∧ Covers inc J) →
      ∃ S : Finset (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1)))),
        S.card≤3*b*k ∧ Dominates H S) ∧
    ((∀ J : Finset I,J.card≤3*b*k → ¬Covers inc J) →
      ∀ S : Finset (Vertex I U (Fin ((Fintype.card I+Fintype.card U)^(4*b-1)))),
        S.card≤3*b*k → ¬Dominates H S) := by
  have hcount := explicit_vertex_count (I:=I) (U:=U) b hb
  rw [hcount] at hE
  exact explicit_power_split_gap inc b k _ f hf hb hm hk (floor_radius_power _ _ (by omega)) H hE

#print axioms mem_missed
#print axioms mem_badClones
#print axioms missed_singleton
#print axioms missed_insert
#print axioms sum_missed_singletons
#print axioms exists_shrinking_clone
#print axioms choose_few_clones
#print axioms covering_few_clones
#print axioms closedAdj_deleted
#print axioms closedAdj_added
#print axioms closed_block_neighbors
#print axioms bad_clone_bound
#print axioms robust_complete
#print axioms elementBlock_card
#print axioms uncovered_block_never_closed
#print axioms robust_sound
#print axioms split_robust_gap
#print axioms integer_radius_bound
#print axioms integer_resource_bounds
#print axioms finite_clone_budget
#print axioms explicit_power_split_gap
#print axioms floor_radius_power
#print axioms actual_floor_power_budget
#print axioms explicit_vertex_count
#print axioms actual_frozen_floor_split_gap

end
end RobustDomination

