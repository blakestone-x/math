import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

namespace SevenPalette
abbrev Color := Fin 7
abbrev Pair := Finset Color

def TwoFold {V : Type*} (G : SimpleGraph V) (c : V → Pair) : Prop :=
  (∀ v, (c v).card = 2) ∧ ∀ u v, G.Adj u v → Disjoint (c u) (c v)

def triangle (i : Fin 3) : Pair :=
  {⟨2*i.val, by omega⟩, ⟨2*i.val+1, by omega⟩}

def centre : Pair := {0,2}

def leaf (i : Fin 3) : Pair := {6, ⟨2*i.val+1, by omega⟩}

theorem triangle_card : ∀ i, (triangle i).card = 2 := by decide +kernel
theorem centre_card : centre.card = 2 := by decide +kernel
theorem leaf_card : ∀ i, (leaf i).card = 2 := by decide +kernel
theorem triangle_disjoint : ∀ i j : Fin 3, i ≠ j → Disjoint (triangle i) (triangle j) := by decide +kernel
theorem centre_leaf : ∀ i, Disjoint centre (leaf i) := by decide +kernel
theorem leaf_triangle : ∀ i j : Fin 3, i ≠ j → Disjoint (leaf i) (triangle j) := by decide +kernel

def allowed (s : Pair) : Pair := Finset.univ \ s

/-- Opposite-side allowed colors at a hexagonal face of the actual selected star. -/
def hexA (p _r q _a _b : Fin 3) : Pair := allowed (triangle p ∪ triangle q ∪ centre)
def hexB (_p r _q a b : Fin 3) : Pair := allowed (leaf a ∪ triangle r ∪ leaf b)

theorem hex_available : ∀ p r q a b : Fin 3,
    p ≠ r → p ≠ q → q ≠ r →
    2 ≤ (hexA p r q a b).card ∧ 2 ≤ (hexB p r q a b).card ∧
      Disjoint (hexA p r q a b) (hexB p r q a b) := by decide +kernel

/-- Quadrilateral face with the leaf missing the third triangle label. -/
def quadA (p _r q : Fin 3) : Pair := allowed (triangle p ∪ triangle q)
def quadB (_p r _q : Fin 3) : Pair := allowed (leaf r ∪ triangle r)

theorem quad_available : ∀ p r q : Fin 3,
    p ≠ r → p ≠ q → q ≠ r →
    2 ≤ (quadA p r q).card ∧ 2 ≤ (quadB p r q).card ∧
      Disjoint (quadA p r q) (quadB p r q) := by decide +kernel

theorem choose_disjoint_pairs {α : Type*} [DecidableEq α] (P R : Finset α)
    (hp : 2 ≤ P.card) (hr : 2 ≤ R.card) (hu : 4 ≤ (P ∪ R).card) :
    ∃ p ⊆ P, ∃ r ⊆ R, p.card = 2 ∧ r.card = 2 ∧ Disjoint p r := by
  by_cases hR : 4 ≤ R.card
  · obtain ⟨p,hp',hpc⟩ := Finset.exists_subset_card_eq hp
    have hrr : 2 ≤ (R \ p).card := by
      have := Finset.card_le_card_sdiff_add_card (s := R) (t := p)
      omega
    obtain ⟨r,hr',hrc⟩ := Finset.exists_subset_card_eq hrr
    exact ⟨p,hp',r,hr'.trans Finset.sdiff_subset,hpc,hrc,
      (Finset.disjoint_sdiff).mono_right hr'⟩
  by_cases hs : 2 ≤ (P \ R).card
  · obtain ⟨p,hp',hpc⟩ := Finset.exists_subset_card_eq hs
    obtain ⟨r,hr',hrc⟩ := Finset.exists_subset_card_eq hr
    exact ⟨p,hp'.trans Finset.sdiff_subset,r,hr',hpc,hrc,
      (Finset.sdiff_disjoint).mono hp' hr'⟩
  have hcard := Finset.card_sdiff_add_card P R
  have hR3 : R.card = 3 := by omega
  have hP1 : (P \ R).card = 1 := by omega
  obtain ⟨a,ha⟩ := Finset.card_pos.mp (by omega : 0 < (P \ R).card)
  have haP := (Finset.mem_sdiff.mp ha).1
  have haR := (Finset.mem_sdiff.mp ha).2
  obtain ⟨b,hb⟩ := Finset.card_pos.mp (by rw [Finset.card_erase_of_mem haP]; omega :
    0 < (P.erase a).card)
  have hba := (Finset.mem_erase.mp hb).1
  let p : Finset α := {a,b}
  have hpc : p.card = 2 := by simp [p, hba.symm]
  have hp' : p ⊆ P := by
    intro k hk
    rcases Finset.mem_insert.mp hk with rfl | hk
    · exact haP
    · rw [Finset.mem_singleton] at hk
      subst k
      exact Finset.mem_of_mem_erase hb
  have hdiff : R \ p = R \ {b} := by
    ext k
    simp [p]
    aesop
  have hrr : 2 ≤ (R \ p).card := by
    rw [hdiff]
    have := Finset.card_le_card_sdiff_add_card (s := R) (t := {b})
    simp at this
    omega
  obtain ⟨r,hr',hrc⟩ := Finset.exists_subset_card_eq hrr
  exact ⟨p,hp',r,hr'.trans Finset.sdiff_subset,hpc,hrc,
    (Finset.disjoint_sdiff).mono_right hr'⟩

def sideColors {V : Type*} [DecidableEq V] (B : Finset V) (side : V → Bool)
    (c : V → Pair) (s : Bool) : Pair :=
  (B.filter fun v => side v = s).biUnion c

theorem boundary_color_subset {V : Type*} [DecidableEq V] (B : Finset V)
    (side : V → Bool) (c : V → Pair) (v : V) (hv : v ∈ B) :
    c v ⊆ sideColors B side c (side v) := by
  intro a ha
  exact Finset.mem_biUnion.mpr ⟨v,Finset.mem_filter.mpr ⟨hv,rfl⟩,ha⟩

/-- A genuine finite bipartite graph extension, including arbitrary precolored
boundary chords. Every edge of the graph has opposite sides. -/
theorem disk_extension {V : Type*} [DecidableEq V] (G : SimpleGraph V)
    (B : Finset V) (side : V → Bool) (c : V → Pair)
    (hside : ∀ u v, G.Adj u v → side u ≠ side v)
    (hcard : ∀ v ∈ B, (c v).card = 2)
    (hedge : ∀ u ∈ B, ∀ v ∈ B, G.Adj u v → Disjoint (c u) (c v))
    (hP : 2 ≤ (allowed (sideColors B side c true)).card)
    (hR : 2 ≤ (allowed (sideColors B side c false)).card)
    (hU : 4 ≤ (allowed (sideColors B side c true) ∪
      allowed (sideColors B side c false)).card) :
    ∃ d : V → Pair, TwoFold G d ∧ ∀ v ∈ B, d v = c v := by
  obtain ⟨p,hp,r,hr,hpc,hrc,hdis⟩ := choose_disjoint_pairs _ _ hP hR hU
  let d : V → Pair := fun v => if v ∈ B then c v else if side v then r else p
  have hboundary : ∀ v ∈ B, d v = c v := by intro v hv; simp [d,hv]
  have hfalse : ∀ v ∈ B, side v = false → Disjoint r (c v) := by
    intro v hv hs
    have hsub := boundary_color_subset B side c v hv
    rw [hs] at hsub
    exact (Finset.sdiff_disjoint).mono hr hsub
  have htrue : ∀ v ∈ B, side v = true → Disjoint p (c v) := by
    intro v hv hs
    have hsub := boundary_color_subset B side c v hv
    rw [hs] at hsub
    exact (Finset.sdiff_disjoint).mono hp hsub
  refine ⟨d,⟨?_,?_⟩,hboundary⟩
  · intro v
    by_cases hv : v ∈ B
    · simp [d,hv,hcard v hv]
    · cases hs : side v <;> simp [d,hv,hs,hpc,hrc]
  · intro u v huv
    have hs := hside u v huv
    by_cases hu : u ∈ B <;> by_cases hv : v ∈ B
    · simpa [d,hu,hv] using hedge u hu v hv huv
    · cases huS : side u <;> cases hvS : side v <;> simp [huS,hvS] at hs
      · simpa [d,hu,hv,hvS] using (hfalse u hu huS).symm
      · simpa [d,hu,hv,hvS] using (htrue u hu huS).symm
    · cases huS : side u <;> cases hvS : side v <;> simp [huS,hvS] at hs
      · simpa [d,hu,hv,huS] using htrue v hv hvS
      · simpa [d,hu,hv,huS] using hfalse v hv hvS
    · cases huS : side u <;> cases hvS : side v <;> simp_all [d, hdis.symm]

def k4deleted (i : Fin 4) : Pair :=
  if i = 0 ∨ i = 1 then triangle 0 else if i = 2 then triangle 1 else triangle 2

theorem k4deleted_card : ∀ i : Fin 4, (k4deleted i).card = 2 := by decide +kernel

theorem k4deleted_edge :
    ∀ i j : Fin 4, i ≠ j → ¬ (i = 0 ∧ j = 1) → ¬ (i = 1 ∧ j = 0) →
      Disjoint (k4deleted i) (k4deleted j) := by decide +kernel

theorem k4deleted_face :
    ∀ a b c d : Fin 4, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    let p := allowed (k4deleted a ∪ k4deleted c)
    let r := allowed (k4deleted b ∪ k4deleted d)
    2 ≤ p.card ∧ 2 ≤ r.card ∧ 4 ≤ (p ∪ r).card := by decide +kernel

abbrev StarV (A : Type*) := Fin 3 ⊕ (Unit ⊕ A)

def starColor {A : Type*} (miss : A → Fin 3) : StarV A → Pair
  | .inl i => triangle i
  | .inr (.inl _) => centre
  | .inr (.inr a) => leaf (miss a)

/-- All actual edges on the star and triangle, including extra edges among
precolored vertices, are respected when each leaf has a missed triangle incidence.
The stable-leaf and no-centre-triangle hypotheses are the actual t-star ones. -/
theorem star_precolor {A : Type*} (G : SimpleGraph (StarV A)) (miss : A → Fin 3)
    (hstable : ∀ a b, ¬ G.Adj (.inr (.inr a)) (.inr (.inr b)))
    (hcentre : ∀ i, ¬ G.Adj (.inr (.inl ())) (.inl i))
    (hmiss : ∀ a, ¬ G.Adj (.inr (.inr a)) (.inl (miss a))) :
    TwoFold G (starColor miss) := by
  constructor
  · intro v
    rcases v with i | (u | a)
    · exact triangle_card i
    · exact centre_card
    · exact leaf_card (miss a)
  · intro u v h
    rcases u with i | (u | a) <;> rcases v with j | (v | b)
    · exact triangle_disjoint i j (fun he => by subst j; exact G.ne_of_adj h rfl)
    · cases v
      exact False.elim (hcentre i h.symm)
    · exact (leaf_triangle (miss b) i (fun e => hmiss b (e ▸ h.symm))).symm
    · cases u
      exact False.elim (hcentre j h)
    · cases u; cases v
      exact False.elim (G.ne_of_adj h rfl)
    · exact centre_leaf (miss b)
    · exact leaf_triangle (miss a) j (fun e => hmiss a (e ▸ h))
    · exact (centre_leaf (miss a)).symm
    · exact False.elim (hstable a b h)

/-- Lift a smaller graph coloring across a degree-two deletion (or any vertex
whose neighbors use at most five colors in total). All remaining edges are
preserved by the actual vertex map. -/
theorem deletion_lift {V W : Type*} [DecidableEq V] (G : SimpleGraph V)
    (H : SimpleGraph W) (x : V) (f : V → W) (c : W → Pair)
    (hc : TwoFold H c) (hmap : ∀ u v, G.Adj u v → u ≠ x → v ≠ x → H.Adj (f u) (f v))
    (used : Pair) (hused : ∀ v, G.Adj x v → c (f v) ⊆ used)
    (hspace : 2 ≤ (allowed used).card) : ∃ d : V → Pair, TwoFold G d := by
  obtain ⟨p,hp,hpc⟩ := Finset.exists_subset_card_eq hspace
  let d : V → Pair := fun v => if v = x then p else c (f v)
  refine ⟨d,⟨?_,?_⟩⟩
  · intro v
    by_cases hv : v = x
    · simp [d,hv,hpc]
    · simp [d,hv,hc.1]
  · intro u v huv
    by_cases hu : u = x
    · subst u
      have hv := G.ne_of_adj huv
      have hd : Disjoint p (c (f v)) := Finset.sdiff_disjoint.mono hp (hused v huv)
      simpa [d,hv.symm] using hd
    · by_cases hv : v = x
      · subst v
        have hd : Disjoint p (c (f u)) := Finset.sdiff_disjoint.mono hp (hused u huv.symm)
        simpa [d,hu] using hd.symm
      · simpa [d,hu,hv] using hc.2 (f u) (f v) (hmap u v huv hu hv)

/-- A genuine vertex-map version of the t-contraction coloring lift.
The stable neighbor class permits all neighbors to share the merged pair. -/
theorem star_contraction_lift {V W : Type*} [DecidableEq V] (G : SimpleGraph V)
    (H : SimpleGraph W) (x : V) (z : W) (f : V → W) (c : W → Pair)
    (hc : TwoFold H c)
    (hmap : ∀ u v, G.Adj u v → u ≠ x → v ≠ x → H.Adj (f u) (f v))
    (hmerge : ∀ v, G.Adj x v → f v = z) :
    ∃ d : V → Pair, TwoFold G d := by
  apply deletion_lift G H x f c hc hmap (c z)
  · intro v hv
    rw [hmerge v hv]
  · unfold allowed
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, hc.1]
    decide

abbrev WheelV := Unit ⊕ Fin 5

def wheelAdj : WheelV → WheelV → Prop
  | .inl _, .inl _ => False
  | .inl _, .inr _ => True
  | .inr _, .inl _ => True
  | .inr i, .inr j => (i.val+1)%5 = j.val ∨ (j.val+1)%5 = i.val

instance (u v : WheelV) : Decidable (wheelAdj u v) := by
  cases u <;> cases v <;> unfold wheelAdj <;> infer_instance

theorem wheel_symm : ∀ u v, wheelAdj u v → wheelAdj v u := by decide +kernel
theorem wheel_irrefl : ∀ u, ¬ wheelAdj u u := by decide +kernel

def wheel : SimpleGraph WheelV where
  Adj := wheelAdj
  symm := fun {_ _} h => wheel_symm _ _ h
  loopless := ⟨wheel_irrefl⟩

def wheelColor : WheelV → Pair
  | .inl _ => {5,6}
  | .inr i => {⟨i.val,by omega⟩,⟨(i.val+2)%5,by omega⟩}

theorem wheel_twofold : TwoFold wheel wheelColor := by
  constructor
  · decide +kernel
  · change ∀ u v, wheelAdj u v → Disjoint (wheelColor u) (wheelColor v)
    decide +kernel

def weight : WheelV → ℕ
  | .inl _ => 2
  | .inr _ => 1

def Independent (S : Finset WheelV) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, ¬ wheelAdj u v

instance (S : Finset WheelV) : Decidable (Independent S) := by
  unfold Independent
  infer_instance

theorem wheel_weight_total : ∑ v : WheelV, weight v = 7 := by decide +kernel

theorem wheel_independent_weight :
    ∀ S : Finset WheelV, Independent S → ∑ v ∈ S, weight v ≤ 2 := by decide +kernel

/-- Every k-fold cover of the actual odd wheel by independent classes
has at least 7k/2 classes. Integer weights are the doubled dual certificate. -/
theorem wheel_cover_lower {C : Type*} [Fintype C] (classes : C → Finset WheelV)
    (k : ℕ) (hind : ∀ i, Independent (classes i))
    (hcover : ∀ v : WheelV, k ≤ (Finset.univ.filter fun i => v ∈ classes i).card) :
    7*k ≤ 2*Fintype.card C := by
  classical
  have h1 : ∑ v : WheelV, k * weight v ≤
      ∑ v : WheelV, (Finset.univ.filter fun i => v ∈ classes i).card * weight v := by
    exact Finset.sum_le_sum (fun v _ => Nat.mul_le_mul_right _ (hcover v))
  have h2 : (∑ v : WheelV, (Finset.univ.filter fun i => v ∈ classes i).card * weight v) =
      ∑ i : C, ∑ v ∈ classes i, weight v := by
    simp only [Finset.card_filter, Finset.sum_mul]
    simp_rw [ite_mul, one_mul, zero_mul]
    rw [Finset.sum_comm]
    congr 1
    funext i
    rw [← Finset.sum_filter]
    simp
  have h3 : ∑ i : C, ∑ v ∈ classes i, weight v ≤ ∑ _i : C, 2 :=
    Finset.sum_le_sum (fun i _ => wheel_independent_weight _ (hind i))
  rw [← Finset.mul_sum, wheel_weight_total, h2] at h1
  simp at h3
  omega

/-- Odd rim of size 5+2m maps to C5 by one circuit and alternating
backtracks on edge 0-1. This explicitly represents every source wheel size. -/
def rimWalk {m : ℕ} (i : Fin (2*m+5)) : Fin 5 :=
  if h : i.val < 5 then ⟨i.val,h⟩ else if i.val % 2 = 1 then 0 else 1

theorem rimWalk_edge {m : ℕ} (i j : Fin (2*m+5))
    (h : j.val = (i.val+1) % (2*m+5)) :
    wheelAdj (.inr (rimWalk i)) (.inr (rimWalk j)) := by
  have hi := i.isLt
  have hj := j.isLt
  by_cases hw : i.val+1 = 2*m+5
  · rw [hw, Nat.mod_self] at h
    have j0 : j.val < 5 := by omega
    by_cases i5 : i.val < 5
    · have hi4 : i.val = 4 := by omega
      simp [wheelAdj,rimWalk,h,hi4]
    · have hi0 : i.val % 2 ≠ 1 := by omega
      simp [wheelAdj,rimWalk,i5,h,hi0]
  · rw [Nat.mod_eq_of_lt (by omega)] at h
    by_cases i5 : i.val < 5
    · by_cases j5 : j.val < 5
      · simp [wheelAdj,rimWalk,i5,j5]
        omega
      · have hi4 : i.val = 4 := by omega
        have hjodd : j.val % 2 = 1 := by omega
        simp [wheelAdj,rimWalk,j5,hi4,hjodd]
    · have j5 : ¬ j.val < 5 := by omega
      by_cases odd : i.val % 2 = 1
      · have jEven : j.val % 2 ≠ 1 := by omega
        simp [wheelAdj,rimWalk,i5,j5,odd,jEven]
      · have jOdd : j.val % 2 = 1 := by omega
        simp [wheelAdj,rimWalk,i5,j5,odd,jOdd]

abbrev OddWheelV (m : ℕ) := Unit ⊕ Fin (2*m+5)

def oddWheelAdj {m : ℕ} : OddWheelV m → OddWheelV m → Prop
  | .inl _, .inl _ => False
  | .inl _, .inr _ => True
  | .inr _, .inl _ => True
  | .inr i, .inr j => j.val = (i.val+1)%(2*m+5) ∨ i.val = (j.val+1)%(2*m+5)

def oddWheelMap {m : ℕ} : OddWheelV m → WheelV
  | .inl u => .inl u
  | .inr i => .inr (rimWalk i)

theorem oddWheelMap_adj {m : ℕ} (u v : OddWheelV m) (h : oddWheelAdj u v) :
    wheelAdj (oddWheelMap u) (oddWheelMap v) := by
  rcases u with u | i <;> rcases v with v | j <;> simp [oddWheelAdj,oddWheelMap,wheelAdj] at *
  rcases h with h | h
  · exact rimWalk_edge i j h
  · exact wheel_symm _ _ (rimWalk_edge j i h)

def oddWheel (m : ℕ) : SimpleGraph (OddWheelV m) where
  Adj := oddWheelAdj
  symm := by
    intro u v h
    rcases u with u | i <;> rcases v with v | j <;> simp [oddWheelAdj, or_comm] at *
    exact h
  loopless := ⟨fun u h => wheel_irrefl _ (oddWheelMap_adj u u h)⟩

theorem oddWheel_twofold (m : ℕ) :
    TwoFold (oddWheel m) (wheelColor ∘ oddWheelMap) := by
  constructor
  · intro u
    exact wheel_twofold.1 _
  · intro u v h
    exact wheel_twofold.2 _ _ (oddWheelMap_adj u v h)

end SevenPalette
#print axioms SevenPalette.Color
#print axioms SevenPalette.Pair
#print axioms SevenPalette.TwoFold
#print axioms SevenPalette.triangle
#print axioms SevenPalette.centre
#print axioms SevenPalette.leaf
#print axioms SevenPalette.triangle_card
#print axioms SevenPalette.centre_card
#print axioms SevenPalette.leaf_card
#print axioms SevenPalette.triangle_disjoint
#print axioms SevenPalette.centre_leaf
#print axioms SevenPalette.leaf_triangle
#print axioms SevenPalette.allowed
#print axioms SevenPalette.hexA
#print axioms SevenPalette.hexB
#print axioms SevenPalette.hex_available
#print axioms SevenPalette.quadA
#print axioms SevenPalette.quadB
#print axioms SevenPalette.quad_available
#print axioms SevenPalette.choose_disjoint_pairs
#print axioms SevenPalette.sideColors
#print axioms SevenPalette.boundary_color_subset
#print axioms SevenPalette.disk_extension
#print axioms SevenPalette.k4deleted
#print axioms SevenPalette.k4deleted_card
#print axioms SevenPalette.k4deleted_edge
#print axioms SevenPalette.k4deleted_face
#print axioms SevenPalette.StarV
#print axioms SevenPalette.starColor
#print axioms SevenPalette.star_precolor
#print axioms SevenPalette.deletion_lift
#print axioms SevenPalette.star_contraction_lift
#print axioms SevenPalette.WheelV
#print axioms SevenPalette.wheelAdj
#print axioms SevenPalette.wheel_symm
#print axioms SevenPalette.wheel_irrefl
#print axioms SevenPalette.wheel
#print axioms SevenPalette.wheelColor
#print axioms SevenPalette.wheel_twofold
#print axioms SevenPalette.weight
#print axioms SevenPalette.Independent
#print axioms SevenPalette.wheel_weight_total
#print axioms SevenPalette.wheel_independent_weight
#print axioms SevenPalette.wheel_cover_lower
#print axioms SevenPalette.rimWalk
#print axioms SevenPalette.rimWalk_edge
#print axioms SevenPalette.OddWheelV
#print axioms SevenPalette.oddWheelAdj
#print axioms SevenPalette.oddWheelMap
#print axioms SevenPalette.oddWheelMap_adj
#print axioms SevenPalette.oddWheel
#print axioms SevenPalette.oddWheel_twofold
