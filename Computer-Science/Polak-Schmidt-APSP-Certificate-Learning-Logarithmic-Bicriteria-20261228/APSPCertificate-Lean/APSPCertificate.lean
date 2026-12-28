import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Finset.Image
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

open scoped BigOperators
noncomputable section
namespace APSPCertificate

variable {V : Type*} [Fintype V] [DecidableEq V]

def good (p : ℕ) (score : V → ℕ) (C : Finset V) : Prop :=
  ∀ v, v ∉ C → p ≤ (C.filter fun c => score c ≤ score v).card

omit [Fintype V] [DecidableEq V] in
theorem good_mono (p : ℕ) (score : V → ℕ) {C D : Finset V}
    (hCD : C ⊆ D) (hC : good p score C) : good p score D := by
  intro v hv
  have h := hC v (fun h => hv (hCD h))
  exact h.trans (Finset.card_le_card (Finset.filter_subset_filter _ hCD))

def lower (score : V → ℕ) (θ : ℕ) : Finset V :=
  Finset.univ.filter fun v => score v < θ

def weak (score : V → ℕ) (θ : ℕ) : Finset V :=
  Finset.univ.filter fun v => score v ≤ θ

theorem threshold_iff (p : ℕ) (score : V → ℕ) (θ : ℕ) (C : Finset V)
    (hL : (lower score θ).card < p) (hT : p ≤ (weak score θ).card) :
    good p score C ↔ lower score θ ⊆ C ∧ p ≤ (C ∩ weak score θ).card := by
  constructor
  · intro h
    constructor
    · intro v hv
      by_contra hn
      have hv' : score v < θ := by simpa [lower] using hv
      have hs : C.filter (fun c => score c ≤ score v) ⊆ lower score θ := by
        intro c hc
        simp [lower]
        exact lt_of_le_of_lt (Finset.mem_filter.mp hc).2 hv'
      have := (h v hn).trans (Finset.card_le_card hs)
      omega
    · by_contra hn
      have hn' : (C ∩ weak score θ).card < p := by omega
      have he : ∃ v ∈ weak score θ, v ∉ C := by
        by_contra hh
        have hsub : weak score θ ⊆ C := by
          intro v hv
          by_contra hnv
          exact hh ⟨v,hv,hnv⟩
        have hEq : C ∩ weak score θ = weak score θ :=
          Finset.inter_eq_right.mpr hsub
        rw [hEq] at hn'
        omega
      obtain ⟨v,hv,hvc⟩ := he
      have hv' : score v ≤ θ := by simpa [weak] using hv
      have hs : C.filter (fun c => score c ≤ score v) ⊆ C ∩ weak score θ := by
        intro c hc
        have hh := Finset.mem_filter.mp hc
        simp [weak,hh.1,hh.2.trans hv']
      have := (h v hvc).trans (Finset.card_le_card hs)
      omega
  · rintro ⟨hLsub,hTcard⟩ v hv
    have hv' : θ ≤ score v := by
      by_contra hn
      exact hv (hLsub (by simp [lower]; omega))
    have hs : C ∩ weak score θ ⊆ C.filter (fun c => score c ≤ score v) := by
      intro c hc
      have hh := Finset.mem_inter.mp hc
      have hc' : score c ≤ θ := by simpa [weak] using hh.2
      exact Finset.mem_filter.mpr ⟨hh.1,hc'.trans hv'⟩
    exact hTcard.trans (Finset.card_le_card hs)

inductive Vertex (U : Type*) (p : ℕ)
  | s
  | t
  | middle : U → Vertex U p
  | left : Fin p → Vertex U p
  | right : Fin p → Vertex U p
  | low : Fin (p-3) → Vertex U p
  deriving DecidableEq, Fintype

variable {U : Type*} [Fintype U] [DecidableEq U] {p : ℕ}

abbrev G := Vertex U p

def d (E : Finset U) (a b : Vertex U p) : ℕ :=
  if a=b then 0 else
  match a,b with
  | .s,.left _ | .left _,.s | .t,.right _ | .right _,.t => 10
  | .s,.right _ | .right _,.s | .t,.left _ | .left _,.t => 19
  | .s,.low _ | .low _,.s | .t,.low _ | .low _,.t => 13
  | .s,.middle u | .middle u,.s | .t,.middle u | .middle u,.t =>
    if u ∈ E then 14 else 16
  | _,_ => 10

omit [Fintype U] in
theorem d_self (E : Finset U) (a : Vertex U p) : d E a a = 0 := by simp [d]

omit [Fintype U] in
theorem d_symm (E : Finset U) (a b : Vertex U p) : d E a b = d E b a := by
  by_cases hab : a=b
  · subst b; rfl
  · cases a <;> cases b <;> simp_all [d,Ne.symm hab]

omit [Fintype U] in
theorem d_bounds (E : Finset U) (a b : Vertex U p) (hab : a ≠ b) :
    10 ≤ d E a b ∧ d E a b ≤ 19 := by
  cases a <;> cases b <;> simp_all [d] <;> split <;> omega

omit [Fintype U] in
theorem d_triangle (E : Finset U) (a b c : Vertex U p) : d E a b ≤ d E a c + d E c b := by
  by_cases hab : a=b
  · subst b; simp [d_self]
  by_cases hac : a=c
  · subst c; simp [d_self]
  by_cases hcb : c=b
  · subst c; simp [d_self]
  have := d_bounds E a b hab
  have := d_bounds E a c hac
  have := d_bounds E c b hcb
  omega

omit [Fintype U] in
theorem d_strict_triangle (E : Finset U) (a b c : Vertex U p)
    (hab : a≠b) (hac : a≠c) (hcb : c≠b) :
    d E a b < d E a c + d E c b := by
  have := d_bounds E a b hab
  have := d_bounds E a c hac
  have := d_bounds E c b hcb
  omega

def score (E : Finset U) (a b v : Vertex U p) : ℕ := d E a v + d E v b

def lowSet : Finset (Vertex U p) :=
  insert .s (insert .t (Finset.univ.image Vertex.low))

def edgeSet (E : Finset U) : Finset (Vertex U p) := E.image Vertex.middle

omit [Fintype U] in
theorem lowSet_card (hp : 3 ≤ p) : (lowSet : Finset (Vertex U p)).card = p-1 := by
  have hs : Vertex.s ∉ (insert Vertex.t (Finset.univ.image Vertex.low) : Finset (Vertex U p)) := by simp
  have ht : Vertex.t ∉ (Finset.univ.image Vertex.low : Finset (Vertex U p)) := by simp
  rw [lowSet,Finset.card_insert_of_notMem hs,Finset.card_insert_of_notMem ht,
    Finset.card_image_of_injective _ (fun _ _ h => Vertex.low.inj h),Finset.card_univ,Fintype.card_fin]
  omega

omit [Fintype U] in
theorem edgeSet_card (E : Finset U) : (edgeSet E : Finset (Vertex U p)).card = E.card := by
  exact Finset.card_image_of_injective _ (fun _ _ h => Vertex.middle.inj h)

omit [Fintype U] in
theorem low_edge_disjoint (E : Finset U) : Disjoint (lowSet : Finset (Vertex U p)) (edgeSet E) := by
  rw [Finset.disjoint_left]
  intro v hv he
  cases v <;> simp_all [lowSet,edgeSet]

theorem target_lower (E : Finset U) :
    lower (score E (Vertex.s : Vertex U p) Vertex.t) 28 = lowSet := by
  ext v
  cases v <;> simp [lower,lowSet,score,d]; split <;> norm_num

theorem target_weak (E : Finset U) :
    weak (score E (Vertex.s : Vertex U p) Vertex.t) 28 = lowSet ∪ edgeSet E := by
  ext v
  cases v <;> simp [weak,lowSet,edgeSet,score,d]; split <;> simp_all


theorem target_good (E : Finset U) (hp : 3 ≤ p) (hE : E.Nonempty) (C : Finset (Vertex U p)) :
    good p (score E Vertex.s Vertex.t) C ↔ lowSet ⊆ C ∧
      ∃ u ∈ E, Vertex.middle u ∈ C := by
  have hLc := lowSet_card (U := U) hp
  have hEc := edgeSet_card (p := p) E
  have hTd : (lowSet ∪ edgeSet E : Finset (Vertex U p)).card = (p-1)+E.card := by
    rw [Finset.card_union_of_disjoint (low_edge_disjoint E),hLc,hEc]
  have hEpos := Finset.card_pos.mpr hE
  have hL : (lower (score E (Vertex.s : Vertex U p) Vertex.t) 28).card < p := by
    rw [target_lower,hLc]; omega
  have hT : p ≤ (weak (score E (Vertex.s : Vertex U p) Vertex.t) 28).card := by
    rw [target_weak,hTd]; omega
  rw [threshold_iff p _ 28 C hL hT,target_lower,target_weak]
  constructor
  · rintro ⟨hsub,hcard⟩
    refine ⟨hsub,?_⟩
    by_contra hn
    have hCs : C ∩ (lowSet ∪ edgeSet E) ⊆ lowSet := by
      intro v hv
      rcases Finset.mem_union.mp (Finset.mem_inter.mp hv).2 with hl|he
      · exact hl
      · obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp he
        exact (hn ⟨u,hu,(Finset.mem_inter.mp hv).1⟩).elim
    have := hcard.trans (Finset.card_le_card hCs)
    omega
  · rintro ⟨hsub,u,hu,huc⟩
    refine ⟨hsub,?_⟩
    have hn : Vertex.middle u ∉ (lowSet : Finset (Vertex U p)) := by simp [lowSet]
    have hI : insert (Vertex.middle u) lowSet ⊆ C ∩ (lowSet ∪ edgeSet E) := by
      intro v hv
      rcases Finset.mem_insert.mp hv with rfl|hl
      · exact Finset.mem_inter.mpr ⟨huc,Finset.mem_union_right _ (Finset.mem_image.mpr ⟨u,hu,rfl⟩)⟩
      · exact Finset.mem_inter.mpr ⟨hsub hl,Finset.mem_union_left _ hl⟩
    have hcard := Finset.card_le_card hI
    rw [Finset.card_insert_of_notMem hn,hLc] at hcard
    omega

def helpers (a b : Vertex U p) : Finset (Vertex U p) :=
  if a=Vertex.t ∨ b=Vertex.t then Finset.univ.image Vertex.right
  else Finset.univ.image Vertex.left

omit [Fintype U] in
theorem helper_card (a b : Vertex U p) : (helpers a b).card = p := by
  unfold helpers
  split <;> rw [Finset.card_image_of_injective _ (by intro x y h; cases h; rfl),
    Finset.card_univ,Fintype.card_fin]

omit [Fintype U] in
theorem helper_weights (E : Finset U) (a b v : Vertex U p)
    (h1 : ¬(a=Vertex.s ∧ b=Vertex.t)) (h2 : ¬(a=Vertex.t ∧ b=Vertex.s))
    (hv : v ∈ helpers a b) (hva : v≠a) (hvb : v≠b) :
    d E a v = 10 ∧ d E v b = 10 := by
  unfold helpers at hv
  split at hv
  · rename_i h
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hv
    cases a <;> cases b <;> simp_all [d]
    exact Ne.symm hva
  · rename_i h
    obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp hv
    cases a <;> cases b <;> simp_all [d] <;> exact Ne.symm hva

def endpoints (a b : Vertex U p) : Finset (Vertex U p) := {a,b}

omit [Fintype U] in
theorem endpoints_card (a b : Vertex U p) : (endpoints a b).card ≤ 2 := by
  unfold endpoints
  exact (Finset.card_insert_le _ _).trans (by simp)

omit [Fintype U] in
theorem endpoint_score (E : Finset U) (a b v : Vertex U p)
    (hv : v ∈ endpoints a b) : score E a b v ≤ 19 := by
  have hd : d E a b ≤ 19 := by
    by_cases h : a=b
    · subst b; simp [d_self]
    · exact (d_bounds E a b h).2
  simp [endpoints] at hv
  rcases hv with rfl|rfl <;> simpa [score,d_self] using hd

omit [Fintype U] in
theorem universal_other_list (a b : Vertex U p) (hp : 3 ≤ p)
    (h1 : ¬(a=Vertex.s ∧ b=Vertex.t)) (h2 : ¬(a=Vertex.t ∧ b=Vertex.s)) :
    ∃ C : Finset (Vertex U p), C.card=p ∧ ∀ E : Finset U, good p (score E a b) C := by
  let T := endpoints a b ∪ helpers a b
  have hs : endpoints a b ⊆ T := Finset.subset_union_left
  have hpT : p ≤ T.card := by
    have hcard := Finset.card_le_card (show helpers a b ⊆ T from Finset.subset_union_right)
    rw [helper_card] at hcard
    exact hcard
  obtain ⟨C,hEC,hCT,hC⟩ := Finset.exists_subsuperset_card_eq hs
    ((endpoints_card a b).trans (by omega)) hpT
  refine ⟨C,hC,?_⟩
  intro E v hv
  have hvE : v ∉ endpoints a b := fun h => hv (hEC h)
  have hva : v≠a := by intro h; subst v; exact hvE (by simp [endpoints])
  have hvb : v≠b := by intro h; subst v; exact hvE (by simp [endpoints])
  have hvlo : 20 ≤ score E a b v := by
    have h3 := (d_bounds E a v (Ne.symm hva)).1
    have h4 := (d_bounds E v b hvb).1
    unfold score; omega
  have hc : ∀ c ∈ C, score E a b c ≤ score E a b v := by
    intro c hcc
    have hct := hCT hcc
    rcases Finset.mem_union.mp hct with he|hh
    · have := endpoint_score E a b c he
      omega
    · by_cases hca : c=a
      · subst c
        have := endpoint_score E a b a (by simp [endpoints])
        omega
      by_cases hcb : c=b
      · subst c
        have := endpoint_score E a b b (by simp [endpoints])
        omega
      have ⟨h5,h6⟩ := helper_weights E a b c h1 h2 hh hca hcb
      unfold score at *
      omega
  rw [Finset.filter_eq_self.mpr hc,hC]


def relax (D : Vertex U p → Vertex U p → ℕ) (a b v : Vertex U p) :
    Vertex U p → Vertex U p → ℕ :=
  fun x y => if x=a ∧ y=b then min (D a b) (D a v + D v b) else D x y

omit [Fintype U] in
theorem relax_metric_fixed (E : Finset U) (a b v : Vertex U p) :
    relax (d E) a b v = d E := by
  funext x y
  by_cases h : x=a ∧ y=b
  · obtain ⟨rfl,rfl⟩ := h
    simp [relax,min_eq_left (d_triangle E _ _ v)]
  · simp [relax,h]

def runRelax (D : Vertex U p → Vertex U p → ℕ) (steps : List (Vertex U p × Vertex U p × Vertex U p)) :
    Vertex U p → Vertex U p → ℕ :=
  steps.foldl (fun D step => relax D step.1 step.2.1 step.2.2) D

omit [Fintype U] in
theorem arbitrary_relaxations_fixed (E : Finset U)
    (steps : List (Vertex U p × Vertex U p × Vertex U p)) :
    runRelax (d E) steps = d E := by
  induction steps with
  | nil => rfl
  | cons t ts ih =>
    simp only [runRelax,List.foldl_cons] at *
    rw [relax_metric_fixed,ih]

def Hitting (edges : Finset (Finset U)) (H : Finset U) : Prop :=
  ∀ E ∈ edges, ∃ u ∈ E, u ∈ H

def extract (C : Finset (Vertex U p)) : Finset U :=
  Finset.univ.filter fun u => Vertex.middle u ∈ C

theorem extract_card_bound (hp : 3 ≤ p) (C : Finset (Vertex U p))
    (hC : lowSet ⊆ C) : p-1+(extract C).card ≤ C.card := by
  have hsub : edgeSet (extract C) ⊆ C := by
    intro v hv
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hv
    exact (Finset.mem_filter.mp hu).2
  have hU : lowSet ∪ edgeSet (extract C) ⊆ C := Finset.union_subset hC hsub
  have h := Finset.card_le_card hU
  rw [Finset.card_union_of_disjoint (low_edge_disjoint _),lowSet_card hp,edgeSet_card] at h
  exact h

theorem extract_hitting (edges : Finset (Finset U)) (hp : 3 ≤ p)
    (hE : ∀ E ∈ edges, E.Nonempty) (C : Finset (Vertex U p))
    (h : ∀ E ∈ edges, good p (score E Vertex.s Vertex.t) C) :
    Hitting edges (extract C) := by
  intro E he
  obtain ⟨_,u,hu,huc⟩ := (target_good E hp (hE E he) C).mp (h E he)
  exact ⟨u,hu,Finset.mem_filter.mpr ⟨Finset.mem_univ _,huc⟩⟩

def Perfect (edges : Finset (Finset U)) (q : ℕ) : Prop :=
  ∃ C : Vertex U p → Vertex U p → Finset (Vertex U p),
    (∀ a b, (C a b).card=q) ∧ ∀ E ∈ edges, ∀ a b, good p (score E a b) (C a b)

theorem perfect_to_hitting (edges : Finset (Finset U)) (hp : 3 ≤ p)
    (hn : edges.Nonempty) (hE : ∀ E ∈ edges, E.Nonempty)
    (q : ℕ) (h : Perfect (p := p) edges q) :
    ∃ H : Finset U, Hitting edges H ∧ p-1+H.card ≤ q := by
  obtain ⟨C,hC,hgood⟩ := h
  obtain ⟨E,he⟩ := hn
  have hsub := ((target_good E hp (hE E he) (C Vertex.s Vertex.t)).mp
    (hgood E he Vertex.s Vertex.t)).1
  exact ⟨extract (C Vertex.s Vertex.t),extract_hitting edges hp hE _ (fun e he => hgood e he _ _),
    (extract_card_bound hp _ hsub).trans (hC _ _).le⟩

theorem hitting_to_perfect (edges : Finset (Finset U)) (hp : 3 ≤ p)
    (hE : ∀ E ∈ edges, E.Nonempty) (H : Finset U) (hH : Hitting edges H)
    (q : ℕ) (hq : p ≤ q) (hqH : p-1+H.card ≤ q) (hqn : q ≤ Fintype.card (Vertex U p)) :
    Perfect (p := p) edges q := by
  have hall : ∀ a b : Vertex U p, ∃ C : Finset (Vertex U p),
      C.card ≤ q ∧ ∀ E ∈ edges, good p (score E a b) C := by
    intro a b
    by_cases h1 : a=Vertex.s ∧ b=Vertex.t
    · obtain ⟨rfl,rfl⟩ := h1
      refine ⟨lowSet ∪ edgeSet H,?_ ,?_⟩
      · rw [Finset.card_union_of_disjoint (low_edge_disjoint H),lowSet_card hp,edgeSet_card]; exact hqH
      · intro E he
        obtain ⟨u,hu,hh⟩ := hH E he
        exact (target_good E hp (hE E he) _).mpr
          ⟨Finset.subset_union_left,u,hu,Finset.mem_union_right _ (Finset.mem_image.mpr ⟨u,hh,rfl⟩)⟩
    · by_cases h2 : a=Vertex.t ∧ b=Vertex.s
      · obtain ⟨rfl,rfl⟩ := h2
        refine ⟨lowSet ∪ edgeSet H,?_ ,?_⟩
        · rw [Finset.card_union_of_disjoint (low_edge_disjoint H),lowSet_card hp,edgeSet_card]; exact hqH
        · intro E he
          have hs : score E (Vertex.t : Vertex U p) Vertex.s = score E Vertex.s Vertex.t := by
            funext v
            unfold score
            rw [d_symm E Vertex.t v,d_symm E v Vertex.s,add_comm]
          rw [hs]
          obtain ⟨u,hu,hh⟩ := hH E he
          exact (target_good E hp (hE E he) _).mpr
            ⟨Finset.subset_union_left,u,hu,Finset.mem_union_right _ (Finset.mem_image.mpr ⟨u,hh,rfl⟩)⟩
      · obtain ⟨C,hC,hgood⟩ := universal_other_list a b hp h1 h2
        exact ⟨C,hC.le.trans hq,fun E _ => hgood E⟩
  have hpad : ∀ a b : Vertex U p, ∃ C : Finset (Vertex U p),
      C.card = q ∧ ∀ E ∈ edges, good p (score E a b) C := by
    intro a b
    obtain ⟨C,hC,hg⟩ := hall a b
    obtain ⟨D,hCD,hDU,hD⟩ := Finset.exists_subsuperset_card_eq (Finset.subset_univ C) hC (by simpa using hqn)
    exact ⟨D,hD,fun E he => good_mono p _ hCD (hg E he)⟩
  choose C hc hg using hpad
  exact ⟨C,hc,fun E he a b => hg a b E he⟩

theorem perfect_hitting_iff (edges : Finset (Finset U)) (hp : 3 ≤ p)
    (hn : edges.Nonempty) (hE : ∀ E ∈ edges, E.Nonempty)
    (q : ℕ) (hq : p ≤ q) (hqn : q ≤ Fintype.card (Vertex U p)) :
    Perfect (p := p) edges q ↔ ∃ H : Finset U, Hitting edges H ∧ H.card ≤ q-(p-1) := by
  constructor
  · intro h
    obtain ⟨H,hH,h⟩ := perfect_to_hitting edges hp hn hE q h
    exact ⟨H,hH,by omega⟩
  · rintro ⟨H,hH,h⟩
    exact hitting_to_perfect edges hp hE H hH q hq (by omega) hqn


theorem exact_perfect_minimum (edges : Finset (Finset U)) (hp : 3 ≤ p)
    (hn : edges.Nonempty) (hE : ∀ E ∈ edges, E.Nonempty)
    (H : Finset U) (hH : Hitting edges H)
    (hmin : ∀ K : Finset U, Hitting edges K → H.card ≤ K.card) :
    Perfect (p := p) edges (p-1+H.card) ∧
      ∀ q, Perfect (p := p) edges q → p-1+H.card ≤ q := by
  have hHp : 0 < H.card := by
    obtain ⟨E,he⟩ := hn
    obtain ⟨u,hu,huH⟩ := hH E he
    exact Finset.card_pos.mpr ⟨u,huH⟩
  have hq : p-1+H.card ≤ Fintype.card (Vertex U p) := by
    have hcard : (lowSet ∪ edgeSet H : Finset (Vertex U p)).card = p-1+H.card := by
      rw [Finset.card_union_of_disjoint (low_edge_disjoint H),lowSet_card hp,edgeSet_card]
    rw [← hcard]
    exact Finset.card_le_univ _
  refine ⟨hitting_to_perfect edges hp hE H hH _ (by omega) (by omega) hq,?_⟩
  intro q hq
  obtain ⟨K,hK,h⟩ := perfect_to_hitting edges hp hn hE q hq
  exact (Nat.add_le_add_left (hmin K hK) _).trans h


def pathWeight (E : Finset U) (a b : Vertex U p) : List (Vertex U p) → ℕ
  | [] => d E a b
  | v::vs => d E a v + pathWeight E v b vs

omit [Fintype U] in
theorem pathWeight_lower (E : Finset U) (a b : Vertex U p) (vs : List (Vertex U p)) :
    d E a b ≤ pathWeight E a b vs := by
  induction vs generalizing a with
  | nil => exact le_rfl
  | cons v vs ih =>
    exact (d_triangle E a b v).trans (Nat.add_le_add_left (ih v) _)

omit [Fintype U] in
theorem exact_shortest_path (E : Finset U) (a b : Vertex U p) :
    (∃ vs : List (Vertex U p), pathWeight E a b vs = d E a b) ∧
      ∀ vs : List (Vertex U p), d E a b ≤ pathWeight E a b vs :=
  ⟨⟨[],rfl⟩,pathWeight_lower E a b⟩

def isSourcePerfect (edges : Finset (Finset U)) (q : ℕ) : Prop :=
  ∃ C : Vertex U p → Vertex U p → Finset (Vertex U p),
    (∀ a b, (C a b).card=q) ∧
    ∀ E ∈ edges, ∀ steps : List (Vertex U p × Vertex U p × Vertex U p),
      (∀ t ∈ steps, t.2.2 ∈ C t.1 t.2.1) →
      (∀ a b, runRelax (d E) steps a b = d E a b ∧
        good p (fun v => runRelax (d E) steps a v + runRelax (d E) steps v b) (C a b))

omit [Fintype U] in
theorem source_perfect_iff (edges : Finset (Finset U)) (q : ℕ) :
    isSourcePerfect (p := p) edges q ↔ Perfect (p := p) edges q := by
  constructor
  · rintro ⟨C,hC,h⟩
    exact ⟨C,hC,fun E he a b => (h E he [] (by simp) a b).2⟩
  · rintro ⟨C,hC,h⟩
    refine ⟨C,hC,?_⟩
    intro E he steps hsteps a b
    rw [arbitrary_relaxations_fixed]
    exact ⟨rfl,h E he a b⟩

theorem actual_metric_source_reduction (edges : Finset (Finset U)) (hp : 3 ≤ p)
    (hn : edges.Nonempty) (hE : ∀ E ∈ edges, E.Nonempty)
    (q : ℕ) (hq : p ≤ q) (hqn : q ≤ Fintype.card (Vertex U p)) :
    isSourcePerfect (p := p) edges q ↔ ∃ H : Finset U, Hitting edges H ∧ H.card ≤ q-(p-1) := by
  rw [source_perfect_iff,perfect_hitting_iff edges hp hn hE q hq hqn]


def detour (D : Vertex U p → Vertex U p → ℕ) (a b v : Vertex U p) : ℕ :=
  D a v + D v b - D a b

omit [Fintype U] in
theorem detour_order_iff (E : Finset U) (a b v w : Vertex U p) :
    detour (d E) a b v ≤ detour (d E) a b w ↔ score E a b v ≤ score E a b w := by
  have h1 := d_triangle E a b v
  have h2 := d_triangle E a b w
  unfold detour score
  omega

omit [Fintype U] in
theorem good_detour_iff (E : Finset U) (a b : Vertex U p) (C : Finset (Vertex U p)) :
    good p (detour (d E) a b) C ↔ good p (score E a b) C := by
  unfold good
  simp_rw [detour_order_iff]

def ActualPerfect (edges : Finset (Finset U)) (q : ℕ) : Prop :=
  ∃ C : Vertex U p → Vertex U p → Finset (Vertex U p),
    (∀ a b, (C a b).card=q) ∧
    ∀ E ∈ edges, ∀ steps : List (Vertex U p × Vertex U p × Vertex U p),
      (∀ t ∈ steps, t.2.2 ∈ C t.1 t.2.1) →
      (∀ a b, runRelax (d E) steps a b = d E a b ∧
        good p (detour (runRelax (d E) steps) a b) (C a b))

omit [Fintype U] in
theorem actual_source_iff (edges : Finset (Finset U)) (q : ℕ) :
    ActualPerfect (p := p) edges q ↔ Perfect (p := p) edges q := by
  constructor
  · rintro ⟨C,hC,h⟩
    refine ⟨C,hC,?_⟩
    intro E he a b
    exact (good_detour_iff E a b _).mp ((h E he [] (by simp) a b).2)
  · rintro ⟨C,hC,h⟩
    refine ⟨C,hC,?_⟩
    intro E he steps hsteps a b
    rw [arbitrary_relaxations_fixed]
    exact ⟨rfl,(good_detour_iff E a b _).mpr (h E he a b)⟩

theorem exact_actual_perfect_minimum (edges : Finset (Finset U)) (hp : 3 ≤ p)
    (hn : edges.Nonempty) (hE : ∀ E ∈ edges, E.Nonempty)
    (H : Finset U) (hH : Hitting edges H)
    (hmin : ∀ K : Finset U, Hitting edges K → H.card ≤ K.card) :
    ActualPerfect (p := p) edges (p-1+H.card) ∧
      ∀ q, ActualPerfect (p := p) edges q → p-1+H.card ≤ q := by
  simp_rw [actual_source_iff]
  exact exact_perfect_minimum edges hp hn hE H hH hmin


variable {X : Type*} [DecidableEq X]

theorem top_quota_complement (T J K : Finset X) (x : X → ℝ)
    (hJ : J ⊆ T) (hK : K ⊆ T) (hcard : J.card = K.card)
    (htop : ∀ u ∈ J, ∀ v ∈ T\J, x v ≤ x u) :
    ∑ v ∈ T\J, x v ≤ ∑ v ∈ T\K, x v := by
  let A := J\K
  let B := K\J
  have hcardAB : A.card = B.card := by
    dsimp [A,B]
    have h1 := Finset.card_sdiff_add_card_inter J K
    have h2 := Finset.card_sdiff_add_card_inter K J
    rw [Finset.inter_comm K J] at h2
    omega
  have hAB : ∀ u ∈ A, ∀ v ∈ B, x v ≤ x u := by
    intro u hu v hv
    exact htop u (Finset.mem_sdiff.mp hu).1 v
      (Finset.mem_sdiff.mpr ⟨hK (Finset.mem_sdiff.mp hv).1,(Finset.mem_sdiff.mp hv).2⟩)
  have hsum : ∑ v ∈ B, x v ≤ ∑ u ∈ A, x u := by
    by_cases ha : A.card=0
    · have hbe : B = ∅ := Finset.card_eq_zero.mp (by omega)
      have hae : A = ∅ := Finset.card_eq_zero.mp ha
      simp [hae,hbe]
    · have hp : 0 < (A.card:ℝ) := by exact_mod_cast (Nat.pos_of_ne_zero ha)
      have hh : (∑ u ∈ A, ∑ v ∈ B, x v) ≤ ∑ u ∈ A, ∑ v ∈ B, x u :=
        Finset.sum_le_sum fun u hu => Finset.sum_le_sum fun v hv => hAB u hu v hv
      simp only [Finset.sum_const,nsmul_eq_mul,← Finset.mul_sum] at hh
      rw [← hcardAB] at hh
      exact le_of_mul_le_mul_left hh hp
  have hJsplit : (∑ u ∈ J\K, x u) + ∑ u ∈ J∩K, x u = ∑ u ∈ J, x u := by
    have he : J\(J∩K) = J\K := by ext u; simp
    have h := Finset.sum_sdiff (Finset.inter_subset_left : J∩K ⊆ J) (f := x)
    rwa [he] at h
  have hKsplit : (∑ u ∈ K\J, x u) + ∑ u ∈ J∩K, x u = ∑ u ∈ K, x u := by
    rw [Finset.inter_comm J K]
    have he : K\(K∩J) = K\J := by ext u; simp
    have h := Finset.sum_sdiff (Finset.inter_subset_left : K∩J ⊆ K) (f := x)
    rwa [he] at h
  have hJs := Finset.sum_sdiff hJ (f := x)
  have hKs := Finset.sum_sdiff hK (f := x)
  change (∑ v ∈ K\J, x v) ≤ ∑ u ∈ J\K, x u at hsum
  linarith


theorem top_subset_exists (T : Finset X) (x : X → ℝ) (r : ℕ) (hr : r ≤ T.card) :
    ∃ J ⊆ T, J.card = r ∧ ∀ u ∈ J, ∀ v ∈ T\J, x v ≤ x u := by
  obtain ⟨J,hJ,hmax⟩ := Finset.exists_max_image (T.powersetCard r)
    (fun J => ∑ u ∈ J, x u) (Finset.powersetCard_nonempty.mpr hr)
  have ⟨hsub,hcard⟩ := Finset.mem_powersetCard.mp hJ
  refine ⟨J,hsub,hcard,?_⟩
  intro u hu v hv
  have hvT := (Finset.mem_sdiff.mp hv).1
  have hvJ := (Finset.mem_sdiff.mp hv).2
  let K := insert v (J.erase u)
  have hvErase : v ∉ J.erase u := fun hh => hvJ (Finset.mem_of_mem_erase hh)
  have hKT : K ⊆ T := by
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl|hhh
    · exact hvT
    · exact hsub (Finset.mem_of_mem_erase hhh)
  have hcK : K.card = r := by
    rw [show K = insert v (J.erase u) from rfl,Finset.card_insert_of_notMem hvErase,
      Finset.card_erase_of_mem hu,hcard]
    have := Finset.card_pos.mpr ⟨u,hu⟩
    omega
  have hle := hmax K (Finset.mem_powersetCard.mpr ⟨hKT,hcK⟩)
  have he : ∑ j ∈ K, x j = x v + ∑ j ∈ J.erase u, x j :=
    Finset.sum_insert hvErase
  have he' : (∑ j ∈ J.erase u, x j) + x u = ∑ j ∈ J, x j :=
    Finset.sum_erase_add _ _ hu
  linarith

theorem quota_separation (T : Finset X) (x : X → ℝ) (r : ℕ) (hr : r ≤ T.card)
    (b : ℝ) :
    (∀ K ⊆ T, K.card=r → b ≤ ∑ v ∈ T\K, x v) ↔
      ∃ J ⊆ T, J.card=r ∧
        (∀ u ∈ J, ∀ v ∈ T\J, x v ≤ x u) ∧ b ≤ ∑ v ∈ T\J, x v := by
  constructor
  · intro h
    obtain ⟨J,hJT,hJ,htop⟩ := top_subset_exists T x r hr
    exact ⟨J,hJT,hJ,htop,h J hJT hJ⟩
  · rintro ⟨J,hJT,hJ,htop,hb⟩ K hKT hK
    exact hb.trans (top_quota_complement T J K x hJT hKT (hJ.trans hK.symm) htop)

end APSPCertificate

#print axioms APSPCertificate.good_mono
#print axioms APSPCertificate.threshold_iff
#print axioms APSPCertificate.d_self
#print axioms APSPCertificate.d_symm
#print axioms APSPCertificate.d_bounds
#print axioms APSPCertificate.d_triangle
#print axioms APSPCertificate.d_strict_triangle
#print axioms APSPCertificate.lowSet_card
#print axioms APSPCertificate.edgeSet_card
#print axioms APSPCertificate.low_edge_disjoint
#print axioms APSPCertificate.target_lower
#print axioms APSPCertificate.target_weak
#print axioms APSPCertificate.target_good
#print axioms APSPCertificate.helper_card
#print axioms APSPCertificate.helper_weights
#print axioms APSPCertificate.endpoints_card
#print axioms APSPCertificate.endpoint_score
#print axioms APSPCertificate.universal_other_list
#print axioms APSPCertificate.relax_metric_fixed
#print axioms APSPCertificate.arbitrary_relaxations_fixed
#print axioms APSPCertificate.extract_card_bound
#print axioms APSPCertificate.extract_hitting
#print axioms APSPCertificate.perfect_to_hitting
#print axioms APSPCertificate.hitting_to_perfect
#print axioms APSPCertificate.perfect_hitting_iff
#print axioms APSPCertificate.exact_perfect_minimum
#print axioms APSPCertificate.pathWeight_lower
#print axioms APSPCertificate.exact_shortest_path
#print axioms APSPCertificate.source_perfect_iff
#print axioms APSPCertificate.actual_metric_source_reduction
#print axioms APSPCertificate.detour_order_iff
#print axioms APSPCertificate.good_detour_iff
#print axioms APSPCertificate.actual_source_iff
#print axioms APSPCertificate.exact_actual_perfect_minimum
#print axioms APSPCertificate.top_quota_complement
#print axioms APSPCertificate.top_subset_exists
#print axioms APSPCertificate.quota_separation
