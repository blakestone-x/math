import SunletOrbit
namespace SunletJC
open SunletOrbit Finset
open Polynomial
open scoped BigOperators
variable {G K : Type*} [AddCommGroup G] [Fintype G] [DecidableEq G] [Field K] [CharZero K]
set_option maxHeartbeats 1000000
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
def oneArray : G → K := fun _ => 1
def zeroArray : G → K := fun _ => 0
def nzTag (a : G) : Bool := decide (a≠0)

theorem orbit_value (B : Set (G ≃+ G)) (f : orbitTangent (K:=K) B)
    (htrans : ∀ a b : G, a≠0 → b≠0 → ∃ e∈B, e a=b)
    (i : Fin 5) (a b : G) (h : (a=0 ↔ b=0)) :
    f.val i a=f.val i b := by
  by_cases ha : a=0
  · rw [ha,h.mp ha]
  · have hb : b≠0 := fun hb => ha (h.mpr hb)
    obtain ⟨e,he,rfl⟩ := htrans a b ha hb
    exact (f.property e he i a).symm

theorem d_value (a b : G) (h : (a=0 ↔ b=0)) : d (2:K) a=d 2 b := by
  by_cases ha : a=0
  · have hb := h.mp ha
    simp [d,ha,hb]
  · have hb : b≠0 := fun hb => ha (h.mpr hb)
    simp [d,ha,hb]
theorem same_pattern_row (B : Set (G ≃+ G)) (htrans : ∀ a b : G, a≠0 → b≠0 → ∃ e∈B, e a=b)
    (f : orbitTangent (K:=K) B) (a b a' b' : G)
    (h1 : a=0 ↔ a'=0) (h2 : b=0 ↔ b'=0) (h3 : b+a=0 ↔ b'+a'=0) :
    jacMap B (oneArray : G→K) zeroArray f (a,b)=
    jacMap B (oneArray : G→K) zeroArray f (a',b') := by
  change jacRow 2 oneArray zeroArray (f.val 0) (f.val 1) (f.val 2) (f.val 3) (f.val 4) a b =
    jacRow 2 oneArray zeroArray (f.val 0) (f.val 1) (f.val 2) (f.val 3) (f.val 4) a' b'
  simp only [jacRow,oneArray,zeroArray,mul_one,mul_zero,zero_add,add_zero]
  rw [d_value (K:=K) b b' h2,d_value (K:=K) (b+a) (b'+a') h3,
    orbit_value B f htrans 0 b b' h2,
    orbit_value B f htrans 1 (b+a) (b'+a') h3,
    orbit_value B f htrans 2 (b+a) (b'+a') h3,
    orbit_value B f htrans 3 a a' h1,
    orbit_value B f htrans 4 a a' h1]

def reps (c b : G) : Fin 5 → G×G := ![(0,0),(0,c),(c,0),(c,-c),(c,b)]

theorem pattern_complete (c b : G) (hc : c≠0) (hb : b≠0) (hbc : b+c≠0) (x y : G) :
    ∃ i : Fin 5, (x=0 ↔ (reps c b i).1=0) ∧
      (y=0 ↔ (reps c b i).2=0) ∧
      (y+x=0 ↔ (reps c b i).2+(reps c b i).1=0) := by
  by_cases hx : x=0
  · by_cases hy : y=0
    · exact ⟨0,by simp [reps,hx,hy]⟩
    · exact ⟨1,by simp [reps,hx,hy,hc]⟩
  · by_cases hy : y=0
    · exact ⟨2,by simp [reps,hx,hy,hc]⟩
    · by_cases hxy : y+x=0
      · exact ⟨3,by simp [reps,hx,hy,hxy,hc]⟩
      · exact ⟨4,by simp [reps,hx,hy,hxy,hc,hb,hbc]⟩

noncomputable def rowEval (B : Set (G ≃+ G)) (c b : G) :
    (jacMap B (oneArray : G→K) zeroArray).range →ₗ[K] (Fin 5→K) where
  toFun f i := f.val (reps c b i)
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

theorem rowEval_injective (B : Set (G ≃+ G))
    (htrans : ∀ a b : G, a≠0 → b≠0 → ∃ e∈B, e a=b)
    (c b : G) (hc : c≠0) (hb : b≠0) (hbc : b+c≠0) :
    Function.Injective (rowEval (K:=K) B c b) := by
  intro f g h
  apply Subtype.ext
  funext ab
  obtain ⟨f',hf'⟩ := f.property
  obtain ⟨g',hg'⟩ := g.property
  obtain ⟨i,h1,h2,h3⟩ := pattern_complete c b hc hb hbc ab.1 ab.2
  have hi := congrFun h i
  change f.val (reps c b i)=g.val (reps c b i) at hi
  rw [← hf',← hg'] at hi ⊢
  calc
    jacMap B (oneArray : G→K) zeroArray f' ab =
        jacMap B oneArray zeroArray f' (reps c b i) :=
      same_pattern_row B htrans f' ab.1 ab.2 (reps c b i).1 (reps c b i).2 h1 h2 h3
    _ = jacMap B oneArray zeroArray g' (reps c b i) := hi
    _ = jacMap B oneArray zeroArray g' ab :=
      (same_pattern_row B htrans g' ab.1 ab.2 (reps c b i).1 (reps c b i).2 h1 h2 h3).symm

/-- Vary five source tangent coefficients S0,S1,T1,v0,w0, set all
other tangent coefficients to zero. -/
noncomputable def jcArray (p : Fin 5 → K) : Fin 5→G→K :=
  ![fun a => if a=0 then p 3 else 0,fun a => if a=0 then p 4 else 0,fun _ => 0,
    fun a => if a=0 then p 0 else p 1,fun a => if a=0 then 0 else p 2]
theorem jcArray_orbit (B : Set (G ≃+ G)) (p : Fin 5→K) :
    jcArray (G:=G) p ∈ orbitTangent (K:=K) B := by
  intro e he i a
  have hz : e a=0 ↔ a=0 := by
    constructor
    · intro h
      apply e.injective
      simpa using h
    · intro h
      simp [h]
  fin_cases i <;> simp [jcArray,hz]
noncomputable def jcArrayMap (B : Set (G ≃+ G)) : (Fin 5→K) →ₗ[K] orbitTangent (K:=K) B where
  toFun p := ⟨jcArray p,jcArray_orbit B p⟩
  map_add' := by
    intro p q
    apply Subtype.ext
    funext i a
    change jcArray (p+q) i a=jcArray p i a+jcArray q i a
    fin_cases i <;> by_cases h : a=0 <;> simp [jcArray,h]
  map_smul' := by
    intro c p
    apply Subtype.ext
    funext i a
    change jcArray (c • p) i a=c*jcArray p i a
    fin_cases i <;> by_cases h : a=0 <;> simp [jcArray,h]

noncomputable def jcIntoRange (B : Set (G ≃+ G)) :
    (Fin 5→K) →ₗ[K] (jacMap B (oneArray : G→K) zeroArray).range :=
  (jacMap B oneArray zeroArray).rangeRestrict.comp (jcArrayMap B)

theorem jcIntoRange_injective (B : Set (G ≃+ G)) (c b : G) (hc : c≠0) (hb : b≠0) (hbc : b+c≠0) :
    Function.Injective (jcIntoRange (K:=K) B) := by
  apply LinearMap.ker_eq_bot.mp
  rw [LinearMap.ker_eq_bot']
  intro p hp
  have h : ∀ a b : G, jacRow 2 (oneArray : G→K) zeroArray (jcArray p 0)
      (jcArray p 1) (jcArray p 2) (jcArray p 3) (jcArray p 4) a b=0 := by
    intro a b
    have hh := congrArg (fun f : (jacMap B (oneArray : G→K) zeroArray).range => f.val (a,b)) hp
    exact hh
  have h0 := h 0 0
  have h1 := h 0 c
  have h2 := h c 0
  have h3 := h c (-c)
  have h4 := h c b
  simp [jacRow,jcArray,oneArray,zeroArray,d,hc,hb,hbc] at h0 h1 h2 h3 h4
  funext i
  fin_cases i
  · change p 0=0
    linear_combination h1
  · change p 1=0
    linear_combination h0-2*h1-2*h2-h3+5*h4
  · change p 2=0
    linear_combination -h0+2*h1+2*h2+h3-4*h4
  · change p 3=0
    linear_combination h0-2*h1-h2-h3+3*h4
  · change p 4=0
    linear_combination -h0/2+h1+h2+h3-3*h4

theorem jc_rank_five (B : Set (G ≃+ G))
    (htrans : ∀ a b : G, a≠0 → b≠0 → ∃ e∈B, e a=b)
    (c b : G) (hc : c≠0) (hb : b≠0) (hbc : b+c≠0) :
    Module.finrank K (jacMap B (oneArray : G→K) zeroArray).range=5 := by
  have hlow := LinearMap.finrank_le_finrank_of_injective (jcIntoRange_injective (K:=K) B c b hc hb hbc)
  have hu := LinearMap.finrank_le_finrank_of_injective (rowEval_injective (K:=K) B htrans c b hc hb hbc)
  simp [Module.finrank_pi] at hlow hu
  exact le_antisymm hu hlow


theorem exists_reps (hcard : 3 ≤ Fintype.card G) :
    ∃ c b : G, c≠0 ∧ b≠0 ∧ b+c≠0 := by
  obtain ⟨c,hc⟩ := Fintype.exists_ne_of_one_lt_card (α:=G) (by omega) 0
  refine ⟨c,?_⟩
  by_contra! h
  have hsub : (univ : Finset G) ⊆ {0,-c} := by
    intro b _
    by_cases hb : b=0
    · simp [hb]
    · have hh := h b hc hb
      have hbc : b=-c := eq_neg_of_add_eq_zero_left hh
      simp [hbc]
  have hcard' := card_le_card hsub
  simp [hc] at hcard'
  omega

theorem jc_rank_five_card (B : Set (G ≃+ G))
    (htrans : ∀ a b : G, a≠0 → b≠0 → ∃ e∈B, e a=b)
    (hcard : 3 ≤ Fintype.card G) :
    Module.finrank K (jacMap B (oneArray : G→K) zeroArray).range=5 := by
  obtain ⟨c,b,hc,hb,hbc⟩ := exists_reps (G:=G) hcard
  exact jc_rank_five B htrans c b hc hb hbc

/-- Actual nonlinear reduced source coordinate. -/
def reducedMap (A C D E F : G→K) (ab : G×G) : K :=
  A ab.2*C (ab.2+ab.1)*(D (ab.2+ab.1)*E ab.1+D ab.2*F ab.1)

def invariant (B : Set (G ≃+ G)) (f : G→K) : Prop :=
  ∀ e∈B, ∀ a, f (e a)=f a

theorem invariant_value (B : Set (G ≃+ G))
    (htrans : ∀ a b : G, a≠0 → b≠0 → ∃ e∈B, e a=b)
    (f : G→K) (hf : invariant B f) (a b : G) (h : a=0 ↔ b=0) :
    f a=f b := by
  by_cases ha : a=0
  · rw [ha,h.mp ha]
  · have hb : b≠0 := fun hb => ha (h.mpr hb)
    obtain ⟨e,he,rfl⟩ := htrans a b ha hb
    exact (hf e he a).symm

/-- The actual nonlinear map lies in the same five zero-pattern coordinate
subspace as the full-rank differential. -/
theorem reduced_same_pattern (B : Set (G ≃+ G))
    (htrans : ∀ a b : G, a≠0 → b≠0 → ∃ e∈B, e a=b)
    (A C D E F : G→K)
    (hA : invariant B A) (hC : invariant B C) (hD : invariant B D)
    (hE : invariant B E) (hF : invariant B F)
    (a b a' b' : G) (h1 : a=0 ↔ a'=0) (h2 : b=0 ↔ b'=0) (h3 : b+a=0 ↔ b'+a'=0) :
    reducedMap A C D E F (a,b)=reducedMap A C D E F (a',b') := by
  unfold reducedMap
  dsimp
  rw [invariant_value B htrans A hA b b' h2,
    invariant_value B htrans C hC (b+a) (b'+a') h3,
    invariant_value B htrans D hD (b+a) (b'+a') h3,
    invariant_value B htrans D hD b b' h2,
    invariant_value B htrans E hE a a' h1,
    invariant_value B htrans F hF a a' h1]

end SunletJC

#print axioms SunletJC.oneArray
#print axioms SunletJC.zeroArray
#print axioms SunletJC.nzTag
#print axioms SunletJC.orbit_value
#print axioms SunletJC.d_value
#print axioms SunletJC.same_pattern_row
#print axioms SunletJC.reps
#print axioms SunletJC.pattern_complete
#print axioms SunletJC.rowEval
#print axioms SunletJC.rowEval_injective
#print axioms SunletJC.jcArray
#print axioms SunletJC.jcArray_orbit
#print axioms SunletJC.jcArrayMap
#print axioms SunletJC.jcIntoRange
#print axioms SunletJC.jcIntoRange_injective
#print axioms SunletJC.jc_rank_five
#print axioms SunletJC.exists_reps
#print axioms SunletJC.jc_rank_five_card
#print axioms SunletJC.reducedMap
#print axioms SunletJC.invariant
#print axioms SunletJC.invariant_value
#print axioms SunletJC.reduced_same_pattern
