import Chain.Extension
namespace ChainExt
noncomputable section
open Classical
variable {I : Type*} [Fintype I] {B : ℕ}
/-- A radius t can be replaced by its fractional part, without increasing objective. -/
theorem reduce_radius {f : Grid I B→ℝ} (hf : Discrete f) {x : I→ℝ} (hx : Box B x)
    {t : ℝ} (ht : 0≤t) : ∃ u : ℝ,0≤u∧u<1∧f (closest B x u)+u≤f (closest B x t)+t := by
  let k := ⌊t⌋₊
  let u := t-(k:ℝ)
  have hu0 : 0≤u := sub_nonneg.mpr (Nat.floor_le ht)
  have hu1 : u<1 := by
    have h := Nat.lt_floor_add_one t
    dsimp [u,k]
    linarith
  have h : ∀ i,(closest B x u i).val≤(closest B x t i).val+k := by
    intro i
    rw [closest_val hx hu0]
    apply Nat.ceil_le.mpr
    push_cast
    have hh := (radius_le_iff ht).mp (closest_feasible hx ht) i
    unfold embed at hh
    dsimp [u]
    linarith
  refine ⟨u,hu0,hu1,?_⟩
  have h' := hf (closest B x t) (closest B x u) k h
  dsimp [u]
  linarith

def frac (a : ℝ) : ℝ := a-⌊a⌋₊
theorem frac_nonneg {a : ℝ} (ha : 0≤a) : 0≤frac a := sub_nonneg.mpr (Nat.floor_le ha)
theorem frac_lt_one (a : ℝ) : frac a<1 := by unfold frac; linarith [Nat.lt_floor_add_one a]
/-- Ceiling on one unit interval has exactly its one possible breakpoint. -/
theorem ceil_sub_fraction {a u : ℝ} (ha : 0≤a) (hu : 0≤u) (hu1 : u<1) :
    ⌈a-u⌉₊=if frac a≤u then ⌊a⌋₊ else ⌊a⌋₊+1 := by
  unfold frac
  split_ifs with h
  · by_cases hn : ⌊a⌋₊=0
    · rw [hn,Nat.ceil_eq_zero]
      simpa [hn] using h
    · apply (Nat.ceil_eq_iff hn).2
      rw [Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr hn),Nat.cast_one]
      constructor
      · linarith [Nat.floor_le ha]
      · linarith
  · apply (Nat.ceil_eq_iff (Nat.succ_ne_zero _)).2
    rw [Nat.succ_sub_one,Nat.cast_succ]
    constructor
    · linarith [lt_of_not_ge h]
    · linarith [Nat.lt_floor_add_one a]
def breakpoints (x : I→ℝ) : Finset ℝ := insert 0 (Finset.univ.image fun i=>frac (x i))
theorem breakpoints_card (x : I→ℝ) : (breakpoints x).card≤Fintype.card I+1 := by
  unfold breakpoints
  exact (Finset.card_insert_le _ _).trans (Nat.add_le_add_right (by simpa using (Finset.card_image_le (s:=Finset.univ) (f:=fun i=>frac (x i)))) 1)
theorem breakpoint_bounds {x : I→ℝ} (hx : Box B x) {u : ℝ} (hu : u∈breakpoints x) : 0≤u∧u<1 := by
  rcases Finset.mem_insert.mp hu with rfl|hu
  · norm_num
  · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hu
    exact ⟨frac_nonneg (hx i).1,frac_lt_one _⟩
theorem breakpoint_representative {x : I→ℝ} (hx : Box B x) {u : ℝ} (hu : 0≤u) (hu1 : u<1) :
    ∃ s∈breakpoints x,s≤u∧closest B x s=closest B x u := by
  let S := (breakpoints x).filter fun s=>s≤u
  have hS : S.Nonempty := ⟨0,Finset.mem_filter.mpr ⟨Finset.mem_insert_self _ _,hu⟩⟩
  let s := S.max' hS
  have hsS := Finset.max'_mem S hS
  obtain ⟨hsQ,hsu⟩ := Finset.mem_filter.mp hsS
  have hs0 := (breakpoint_bounds hx hsQ).1
  refine ⟨s,hsQ,hsu,?_⟩
  funext i
  apply Fin.ext
  rw [closest_val hx hs0,closest_val hx hu]
  rw [ceil_sub_fraction (hx i).1 hs0 (hsu.trans_lt hu1),ceil_sub_fraction (hx i).1 hu hu1]
  have hiff : frac (x i)≤s ↔ frac (x i)≤u := by
    constructor
    · exact fun h=>h.trans hsu
    · intro hi
      apply Finset.le_max' S
      exact Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨i,Finset.mem_univ i,rfl⟩),hi⟩
  change (if frac (x i)≤s then ⌊x i⌋₊ else ⌊x i⌋₊+1)=(if frac (x i)≤u then ⌊x i⌋₊ else ⌊x i⌋₊+1)
  by_cases h : frac (x i)≤u
  · simp [h,hiff.mpr h]
  · have hn : ¬frac (x i)≤s := fun hs=>h (hiff.mp hs)
    simp [h,hn]
/-- Exact finite query witness for the apparent exponentially large McShane minimum. -/
theorem exact_breakpoint_min {f : Grid I B→ℝ} (hf : Discrete f) {x : I→ℝ} (hx : Box B x) :
    (∀ s∈breakpoints x,ext f x≤f (closest B x s)+s) ∧
      ∃ s∈breakpoints x,ext f x=f (closest B x s)+s := by
  constructor
  · exact fun s hs=>ext_le_at_radius f hx (breakpoint_bounds hx hs).1
  · obtain ⟨t,ht,he⟩ := radius_witness hf hx
    obtain ⟨u,hu,hu1,hred⟩ := reduce_radius hf hx ht
    obtain ⟨s,hsQ,hsu,hclose⟩ := breakpoint_representative hx hu hu1
    refine ⟨s,hsQ,le_antisymm (ext_le_at_radius f hx (breakpoint_bounds hx hsQ).1) ?_⟩
    rw [hclose,he]
    linarith
end
end ChainExt

#print axioms ChainExt.reduce_radius
#print axioms ChainExt.frac
#print axioms ChainExt.frac_nonneg
#print axioms ChainExt.frac_lt_one
#print axioms ChainExt.ceil_sub_fraction
#print axioms ChainExt.breakpoints
#print axioms ChainExt.breakpoints_card
#print axioms ChainExt.breakpoint_bounds
#print axioms ChainExt.breakpoint_representative
#print axioms ChainExt.exact_breakpoint_min
