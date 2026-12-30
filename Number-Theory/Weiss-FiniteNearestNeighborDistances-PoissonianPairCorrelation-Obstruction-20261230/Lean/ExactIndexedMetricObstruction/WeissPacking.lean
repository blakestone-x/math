import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.LeftRight
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

namespace WeissPacking
open Finset
open scoped BigOperators
noncomputable section
variable {X : Type*} [MetricSpace X] {N M : ℕ}

def neighborSet (i : Fin N) : Finset (Fin N) := univ.erase i

theorem neighbor_nonempty (hN : 2≤N) (i : Fin N) : (neighborSet i).Nonempty := by
  rw [←card_pos,neighborSet,card_erase_of_mem (mem_univ i),card_univ,Fintype.card_fin]
  omega

def near (hN : 2≤N) (x : Fin N→X) (i : Fin N) : Fin N :=
  Classical.choose (exists_min_image (neighborSet i) (fun j=>dist (x i) (x j)) (neighbor_nonempty hN i))

theorem near_ne (hN : 2≤N) (x : Fin N→X) (i : Fin N) : near hN x i≠i := by
  have h := (Classical.choose_spec (exists_min_image (neighborSet i) (fun j=>dist (x i) (x j)) (neighbor_nonempty hN i))).1
  change near hN x i∈neighborSet i at h
  simpa [neighborSet] using h

theorem near_le (hN : 2≤N) (x : Fin N→X) (i j : Fin N) (h : j≠i) :
    dist (x i) (x (near hN x i))≤dist (x i) (x j) :=
  (Classical.choose_spec (exists_min_image (neighborSet i) (fun j=>dist (x i) (x j)) (neighbor_nonempty hN i))).2 j
    (by simp [neighborSet,h])

def nearest (hN : 2≤N) (x : Fin N→X) (a : ℝ) (i : Fin N) : ℝ :=
  a*dist (x i) (x (near hN x i))

def values (hN : 2≤N) (x : Fin N→X) (a : ℝ) : Finset ℝ := univ.image (nearest hN x a)
def K (hN : 2≤N) (x : Fin N→X) (a : ℝ) := (values hN x a).card

def far (hN : 2≤N) (x : Fin N→X) (a R : ℝ) : Finset (Fin N) := univ.filter (fun i=>R<nearest hN x a i)
def close (hN : 2≤N) (x : Fin N→X) (a R : ℝ) : Finset (Fin N) := univ.filter (fun i=>nearest hN x a i≤R)

theorem far_card_le (hN : 2≤N) (x : Fin N→X) (a R r : ℝ) (ha : 0≤a)
    (hr : a*(2*r)≤R) (center : Fin M→X)
    (hcover : ∀ i,∃ j,dist (x i) (center j)≤r) :
    (far hN x a R).card≤M := by
  classical
  let f : Fin N→Fin M := fun i=>Classical.choose (hcover i)
  have hf (i : Fin N) : dist (x i) (center (f i))≤r := Classical.choose_spec (hcover i)
  have hinj : Set.InjOn f (far hN x a R) := by
    intro i hi j hj he
    by_contra h
    have hi' : R<nearest hN x a i := by simpa [far] using hi
    have hdist := dist_triangle (x i) (center (f i)) (x j)
    rw [dist_comm (center (f i)) (x j),he] at hdist
    have hle : dist (x i) (x j)≤2*r := by linarith [hf i,hf j,he ▸ hf i]
    have hn := near_le hN x i j (Ne.symm h)
    have hh := mul_le_mul_of_nonneg_left (hn.trans hle) ha
    exact (not_lt_of_ge (hh.trans hr)) hi'
  calc
    _ = ((far hN x a R).image f).card := (card_image_of_injOn hinj).symm
    _ ≤ M := by simpa using card_le_univ ((far hN x a R).image f)

theorem close_card_ge (hN : 2≤N) (x : Fin N→X) (a R r : ℝ) (ha : 0≤a)
    (hr : a*(2*r)≤R) (center : Fin M→X)
    (hcover : ∀ i,∃ j,dist (x i) (center j)≤r) (hM : 2*M≤N) :
    N≤2*(close hN x a R).card := by
  have hfar := far_card_le hN x a R r ha hr center hcover
  have hsum : (close hN x a R).card+(far hN x a R).card=N := by
    unfold close far
    have he : (univ.filter (fun i : Fin N=>R<nearest hN x a i)) =
        univ.filter (fun i=>¬nearest hN x a i≤R) := by ext; simp
    rw [he,card_filter_add_card_filter_not,card_univ,Fintype.card_fin]
  omega

theorem nearest_nonneg (hN : 2≤N) (x : Fin N→X) (a : ℝ) (ha : 0≤a) (i : Fin N) :
    0≤nearest hN x a i := mul_nonneg ha dist_nonneg

theorem K_pos (hN : 2≤N) (x : Fin N→X) (a : ℝ) : 0<K hN x a := by
  unfold K values
  apply card_pos.mpr
  exact ⟨nearest hN x a ⟨0,by omega⟩,mem_image_of_mem _ (mem_univ _)⟩

def pairs (_hN : 2≤N) (x : Fin N→X) (a t : ℝ) : Finset (Fin N×Fin N) :=
  univ.filter (fun ij=>ij.1≠ij.2 ∧ a*dist (x ij.1) (x ij.2)≤t)

def atom (_hN : 2≤N) (x : Fin N→X) (a t : ℝ) : Finset (Fin N×Fin N) :=
  univ.filter (fun ij=>ij.1≠ij.2 ∧ a*dist (x ij.1) (x ij.2)=t)

def F (hN : 2≤N) (x : Fin N→X) (a t : ℝ) : ℝ :=
  ((pairs hN x a t).card:ℝ)/N

theorem atom_from_fiber (hN : 2≤N) (x : Fin N→X) (a t : ℝ) :
    (univ.filter (fun i=>nearest hN x a i=t)).card≤(atom hN x a t).card := by
  classical
  let f : Fin N→Fin N×Fin N := fun i=>(i,near hN x i)
  have hi : Function.Injective f := fun i j h=>congrArg Prod.fst h
  have hm : ∀ i∈univ.filter (fun i=>nearest hN x a i=t),f i∈atom hN x a t := by
    intro i hi'
    simp only [mem_filter,mem_univ,true_and] at hi'
    simp [f,atom,(near_ne hN x i).symm,nearest] at hi' ⊢
    exact hi'
  exact card_le_card_of_injOn f hm hi.injOn

theorem big_atom (hN : 2≤N) (x : Fin N→X) (a R r : ℝ) (ha : 0≤a)
    (hr : a*(2*r)≤R) (center : Fin M→X)
    (hcover : ∀ i,∃ j,dist (x i) (center j)≤r) (hM : 2*M≤N) :
    ∃ t,0≤t ∧ t≤R ∧ N≤2*K hN x a*(atom hN x a t).card := by
  classical
  let s := close hN x a R
  let f := nearest hN x a
  let T := s.image f
  have hs := close_card_ge hN x a R r ha hr center hcover hM
  have hs' : s.Nonempty := by
    apply card_pos.mp
    change N≤2*s.card at hs
    omega
  obtain ⟨t,ht,hmax⟩ := exists_max_image T (fun t=>(s.filter (fun i=>f i=t)).card)
    (hs'.image f)
  obtain ⟨i,hi,he⟩ := mem_image.mp ht
  have ht0 : 0≤t := he ▸ nearest_nonneg hN x a ha i
  have htR : t≤R := he ▸ (show f i≤R from by simpa [s,close,f] using hi)
  have hpart : s.card=∑ t∈T,(s.filter (fun i=>f i=t)).card :=
    card_eq_sum_card_fiberwise (fun i hi=>mem_image_of_mem f hi)
  have hsum : s.card≤T.card*(s.filter (fun i=>f i=t)).card := by
    rw [hpart]
    calc
      _ ≤ ∑ _∈T,(s.filter (fun i=>f i=t)).card := sum_le_sum hmax
      _ = _ := by simp
  have hT : T.card≤K hN x a := by
    exact card_le_card (image_subset_image (subset_univ s))
  have hf : (s.filter (fun i=>f i=t)).card≤(atom hN x a t).card := by
    exact (card_le_card (filter_subset_filter (fun i=>f i=t) (subset_univ s))).trans
      (atom_from_fiber hN x a t)
  have hh : s.card≤K hN x a*(atom hN x a t).card := hsum.trans (Nat.mul_le_mul hT hf)
  refine ⟨t,ht0,htR,?_⟩
  rw [Nat.mul_assoc]
  exact hs.trans (Nat.mul_le_mul_left 2 hh)

theorem pairs_mono (hN : 2≤N) (x : Fin N→X) (a t u : ℝ) (h : t≤u) :
    pairs hN x a t ⊆ pairs hN x a u := by
  intro ij hij
  simp only [pairs,mem_filter,mem_univ,true_and] at hij ⊢
  exact ⟨hij.1,hij.2.trans h⟩

theorem F_mono (hN : 2≤N) (x : Fin N→X) (a : ℝ) : Monotone (F hN x a) := by
  intro t u h
  unfold F
  exact div_le_div_of_nonneg_right (by exact_mod_cast card_le_card (pairs_mono hN x a t u h)) (by positivity)

theorem F_nonneg (hN : 2≤N) (x : Fin N→X) (a t : ℝ) : 0≤F hN x a t := by
  unfold F
  positivity

theorem atom_subset (hN : 2≤N) (x : Fin N→X) (a t : ℝ) :
    atom hN x a t ⊆ pairs hN x a t := by
  intro ij h
  simp only [atom,pairs,mem_filter,mem_univ,true_and] at h ⊢
  exact ⟨h.1,h.2.le⟩

theorem jump_lower (hN : 2≤N) (x : Fin N→X) (a t u : ℝ) (htu : u<t) :
    ((atom hN x a t).card:ℝ)/N≤F hN x a t-F hN x a u := by
  have hd : Disjoint (pairs hN x a u) (atom hN x a t) := by
    rw [disjoint_left]
    intro ij h1 h2
    simp only [pairs,atom,mem_filter,mem_univ,true_and] at h1 h2
    linarith [h1.2,h2.2]
  have hsub : pairs hN x a u ∪ atom hN x a t ⊆ pairs hN x a t :=
    union_subset (pairs_mono hN x a u t htu.le) (atom_subset hN x a t)
  have hc := card_le_card hsub
  rw [card_union_of_disjoint hd] at hc
  have hN' : (0:ℝ)<N := by exact_mod_cast (show 0<N by omega)
  unfold F
  rw [←sub_div]
  apply div_le_div_of_nonneg_right _ hN'.le
  have h : ((pairs hN x a u).card:ℝ)+(atom hN x a t).card≤(pairs hN x a t).card := by exact_mod_cast hc
  linarith

/-- Any upper bound on the uniform discrepancy from a continuous
target satisfying g(0)=0 is at least half of the atom. -/
theorem uniform_error_atom (hN : 2≤N) (x : Fin N→X) (a R t E : ℝ)
    (ht0 : 0≤t) (htR : t≤R) (g : ℝ→ℝ) (hg : ContinuousWithinAt g (Set.Icc 0 (R+1)) t) (hzero : g 0=0)
    (herr : ∀ s,0≤s→s≤R+1→|F hN x a s-g s|≤E) :
    ((atom hN x a t).card:ℝ)/N≤2*E := by
  have hE := herr t ht0 (by linarith)
  have hEn : 0≤E := (abs_nonneg _).trans hE
  by_cases ht : t=0
  · subst t
    rw [hzero,sub_zero,abs_of_nonneg (F_nonneg hN x a 0)] at hE
    have hsub := card_le_card (atom_subset hN x a 0)
    have hbound : ((atom hN x a 0).card:ℝ)/N≤F hN x a 0 := by
      unfold F
      exact div_le_div_of_nonneg_right (by exact_mod_cast hsub) (by positivity)
    linarith
  · by_contra! hbad
    let eps := ((atom hN x a t).card:ℝ)/N-2*E
    have heps : 0<eps := by dsimp [eps]; linarith
    rw [Metric.continuousWithinAt_iff] at hg
    obtain ⟨d,hd,hg⟩ := hg eps heps
    let s := t-min (t/2) (d/2)
    have ht' : 0<t := lt_of_le_of_ne ht0 (Ne.symm ht)
    have hs0 : 0≤s := by dsimp [s]; linarith [min_le_left (t/2) (d/2)]
    have hst : s<t := by dsimp [s]; linarith [lt_min (by linarith : 0<t/2) (by linarith : 0<d/2)]
    have hdist : dist s t<d := by
      rw [Real.dist_eq,abs_of_nonpos (by linarith)]
      dsimp [s]
      linarith [min_le_right (t/2) (d/2)]
    have hgg := hg (show s∈Set.Icc 0 (R+1) from ⟨hs0,by linarith⟩) hdist
    rw [Real.dist_eq] at hgg
    have hEs := herr s hs0 (by linarith)
    have hJ := jump_lower hN x a t s hst
    have h1 := abs_le.mp hE
    have h2 := abs_le.mp hEs
    have h3 := abs_lt.mp hgg
    dsimp [eps] at h3
    linarith

theorem quantitative_cover_obstruction (hN : 2≤N) (x : Fin N→X) (a R r E : ℝ) (ha : 0≤a)
    (hr : a*(2*r)≤R) (center : Fin M→X)
    (hcover : ∀ i,∃ j,dist (x i) (center j)≤r) (hM : 2*M≤N)
    (g : ℝ→ℝ) (hg : ContinuousOn g (Set.Icc 0 (R+1))) (hzero : g 0=0)
    (herr : ∀ s,0≤s→s≤R+1→|F hN x a s-g s|≤E) :
    1/(4*(K hN x a:ℝ))≤E := by
  obtain ⟨t,ht0,htR,hatom⟩ := big_atom hN x a R r ha hr center hcover hM
  have he := uniform_error_atom hN x a R t E ht0 htR g (hg t ⟨ht0,by linarith⟩) hzero herr
  have hK : 0<(K hN x a:ℝ) := by exact_mod_cast K_pos hN x a
  have hN' : 0<(N:ℝ) := by exact_mod_cast (show 0<N by omega)
  have hnat : (N:ℝ)≤2*(K hN x a:ℝ)*(atom hN x a t).card := by exact_mod_cast hatom
  have hmiddle : 1/(2*(K hN x a:ℝ))≤((atom hN x a t).card:ℝ)/N := by
    apply (div_le_div_iff₀ (by positivity : (0:ℝ)<2*(K hN x a:ℝ)) hN').mpr
    linarith
  have h := hmiddle.trans he
  apply (div_le_iff₀ (by positivity : (0:ℝ)<4*(K hN x a:ℝ))).mpr
  have hh := (div_le_iff₀ (by positivity : (0:ℝ)<2*(K hN x a:ℝ))).mp h
  nlinarith

/-- Metric covering bound at every sufficiently small positive radius. -/
def CoverGrowth (X : Type*) [MetricSpace X] (C D : ℝ) :=
  ∀ r : ℝ, 0 < r → r ≤ 1 → ∃ (M : ℕ) (center : Fin M → X),
    (M:ℝ) ≤ C*r^(-D) ∧ ∀ x : X, ∃ j : Fin M, dist x (center j) ≤ r

theorem cover_growth_large (C D : ℝ) (hC : 0<C) (hD : 0<D)
    (hc : CoverGrowth X C D) :
    ∃ R : ℝ, 0<R ∧ ∃ L : ℕ, ∀ N≥L, ∀ x : Fin N→X,
      ∃ (M : ℕ) (r : ℝ) (center : Fin M→X), 0<r ∧ ((N:ℝ)^(1/D))*(2*r)≤R ∧
        (∀ i,∃ j : Fin M,dist (x i) (center j)≤r) ∧ 2*M≤N := by
  let S := (2*C)^(1/D)+1
  have hS : 0<S := by dsimp [S]; positivity
  have hS' : 2*C≤S^D := by
    calc
      2*C = ((2*C)^(1/D))^D := by rw [←Real.rpow_mul (by positivity)]; rw [one_div,inv_mul_cancel₀ hD.ne']; simp
      _ ≤ S^D := Real.rpow_le_rpow (by positivity) (by dsimp [S]; linarith) hD.le
  obtain ⟨L,hL⟩ := exists_nat_gt (S^D)
  refine ⟨3*S,by positivity,L,?_⟩
  intro N hN x
  let a := (N:ℝ)^(1/D)
  have hN' : 0<(N:ℝ) := by
    have h : (L:ℝ)≤N := by exact_mod_cast hN
    have hs : 0<S^D := by positivity
    linarith
  have ha : 0<a := by dsimp [a]; positivity
  have haD : a^D=N := by
    dsimp [a]
    rw [←Real.rpow_mul hN'.le,one_div,inv_mul_cancel₀ hD.ne']
    simp
  have haS : S≤a := by
    by_contra! h
    have hh := Real.rpow_lt_rpow ha.le h hD
    rw [haD] at hh
    have hN'' : (L:ℝ)≤N := by exact_mod_cast hN
    linarith
  let r := S/a
  have hr : 0<r := div_pos hS ha
  have hr1 : r≤1 := (div_le_one ha).mpr haS
  obtain ⟨M,center,hM,hcover⟩ := hc r hr hr1
  have hEq : r^(-D)=N/S^D := by
    dsimp [r]
    rw [Real.rpow_neg (by positivity),Real.div_rpow hS.le ha.le,haD]
    field_simp
  rw [hEq] at hM
  refine ⟨M,r,center,hr,?_,fun i=>hcover (x i),?_⟩
  · change a*(2*(S/a))≤3*S
    rw [show a*(2*(S/a))=2*S by field_simp]
    linarith
  · have hM' := (le_div_iff₀ (by positivity : 0<S^D)).mp (show (M:ℝ)≤C*N/S^D by simpa [mul_div_assoc] using hM)
    have hmul := mul_le_mul_of_nonneg_left hS' (by positivity : (0:ℝ)≤M)
    have h2 : (2*M:ℝ)≤N := by
      apply (le_of_mul_le_mul_left _ hC)
      nlinarith
    exact_mod_cast h2

theorem quantitative_growth_obstruction (C D : ℝ) (hC : 0<C) (hD : 0<D)
    (hc : CoverGrowth X C D) :
    ∃ R : ℝ, 0<R ∧ ∃ L : ℕ, ∀ N≥L,∀ (hN : 2≤N) (x : Fin N→X)
      (g : ℝ→ℝ) (_hg : ContinuousOn g (Set.Icc 0 (R+1))) (_hzero : g 0=0) (E : ℝ),
      (∀ s,0≤s→s≤R+1→|F hN x ((N:ℝ)^(1/D)) s-g s|≤E) →
      1/(4*(K hN x ((N:ℝ)^(1/D)):ℝ))≤E := by
  obtain ⟨R,hR,L,hL⟩ := cover_growth_large C D hC hD hc
  refine ⟨R,hR,L,?_⟩
  intro N hn hN x g hg hzero E he
  obtain ⟨M,r,center,hr,hr',hcover,hM⟩ := hL N hn x
  exact quantitative_cover_obstruction hN x _ R r E (by positivity) hr' center hcover hM g hg hzero he

open Filter Set
open scoped Topology

theorem local_uniform_control (f : ℕ→ℝ→ℝ) (g : ℝ→ℝ)
    (hf : ∀ n, Monotone (f n)) (hnon : ∀ n s,0≤s→0≤f n s)
    (hg : ContinuousOn g (Set.Ici 0)) (hg0 : g 0=0)
    (hlim : ∀ s,0<s→Tendsto (fun n=>f n s) atTop (𝓝 (g s)))
    (t eps : ℝ) (ht : 0≤t) (heps : 0<eps) :
    ∃ d>0, ∀ᶠ n in atTop, ∀ s,0≤s→dist s t<d→|f n s-g s|≤eps := by
  have hcont := hg t ht
  rw [Metric.continuousWithinAt_iff] at hcont
  obtain ⟨δ,hδ,hgδ⟩ := hcont (eps/3) (by linarith)
  by_cases hz : t=0
  · subst t
    let d := δ/2
    have hd : 0<d := by dsimp [d]; positivity
    have hdδ : d<δ := by dsimp [d]; linarith
    have hgu := hgδ (show d∈Set.Ici 0 from hd.le)
      (by simpa [Real.dist_eq,abs_of_nonneg hd.le] using hdδ)
    rw [Real.dist_eq,hg0,sub_zero] at hgu
    have hfu := (Metric.tendsto_nhds.mp (hlim d hd)) (eps/3) (by linarith)
    refine ⟨d,hd,?_⟩
    filter_upwards [hfu] with n hn s hs hsd
    rw [Real.dist_eq,sub_zero,abs_of_nonneg hs] at hsd
    have hgs := hgδ (show s∈Set.Ici 0 from hs)
      (by rw [Real.dist_eq,sub_zero,abs_of_nonneg hs]; exact hsd.trans hdδ)
    rw [Real.dist_eq,hg0,sub_zero] at hgs
    rw [Real.dist_eq] at hn
    have h1 := (hf n) hsd.le
    have h2 := hnon n s hs
    have h3 := abs_lt.mp hgu
    have h4 := abs_lt.mp hgs
    have h5 := abs_lt.mp hn
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  · have ht' : 0<t := lt_of_le_of_ne ht (Ne.symm hz)
    let d := min (δ/2) (t/2)
    have hd : 0<d := lt_min (by linarith) (by linarith)
    have hdδ : d<δ := by dsimp [d]; linarith [min_le_left (δ/2) (t/2)]
    have hdt : d<t := by dsimp [d]; linarith [min_le_right (δ/2) (t/2)]
    let l := t-d
    let u := t+d
    have hl : 0<l := by dsimp [l]; linarith
    have hu : 0<u := by dsimp [u]; linarith
    have hgl := hgδ (show l∈Set.Ici 0 from hl.le)
      (by rw [Real.dist_eq,abs_of_nonpos (by dsimp [l]; linarith)]; dsimp [l]; linarith)
    have hgu := hgδ (show u∈Set.Ici 0 from hu.le)
      (by rw [Real.dist_eq,abs_of_nonneg (by dsimp [u]; linarith)]; dsimp [u]; linarith)
    have hfl := (Metric.tendsto_nhds.mp (hlim l hl)) (eps/3) (by linarith)
    have hfu := (Metric.tendsto_nhds.mp (hlim u hu)) (eps/3) (by linarith)
    refine ⟨d,hd,?_⟩
    filter_upwards [hfl,hfu] with n hnl hnu s hs hsd
    have hgs := hgδ (show s∈Set.Ici 0 from hs) (hsd.trans hdδ)
    rw [Real.dist_eq] at hsd hgl hgu hgs hnl hnu
    have hsd' := abs_lt.mp hsd
    have h1 := (hf n) (show l≤s by dsimp [l]; linarith)
    have h2 := (hf n) (show s≤u by dsimp [u]; linarith)
    have h3 := abs_lt.mp hgl
    have h4 := abs_lt.mp hgu
    have h5 := abs_lt.mp hgs
    have h6 := abs_lt.mp hnl
    have h7 := abs_lt.mp hnu
    exact abs_le.mpr ⟨by linarith,by linarith⟩

theorem uniform_from_pointwise (f : ℕ→ℝ→ℝ) (g : ℝ→ℝ)
    (hf : ∀ n, Monotone (f n)) (hnon : ∀ n s,0≤s→0≤f n s)
    (hg : ContinuousOn g (Set.Ici 0)) (hg0 : g 0=0)
    (hlim : ∀ s,0<s→Tendsto (fun n=>f n s) atTop (𝓝 (g s)))
    (T eps : ℝ) (heps : 0<eps) :
    ∀ᶠ n in atTop,∀ s,0≤s→s≤T→|f n s-g s|≤eps := by
  let Q := Set.Icc (0:ℝ) T
  have hl (t : Q) := local_uniform_control f g hf hnon hg hg0 hlim t.val eps t.property.1 heps
  choose d hd hloc using hl
  let U : Q→Set ℝ := fun t=>Metric.ball t.val (d t)
  have hcover : Q⊆⋃ t : Q,U t := by
    intro s hs
    exact mem_iUnion.mpr ⟨⟨s,hs⟩,Metric.mem_ball_self (hd ⟨s,hs⟩)⟩
  obtain ⟨S,hS⟩ := (isCompact_Icc : IsCompact Q).elim_finite_subcover U (fun _=>Metric.isOpen_ball) hcover
  have hfinite := (Filter.eventually_all_finset S).2 (fun t _=>hloc t)
  filter_upwards [hfinite] with n hn s hs0 hsT
  obtain ⟨t,ht⟩ := mem_iUnion.mp (hS (show s∈Q from ⟨hs0,hsT⟩))
  obtain ⟨htS,htd⟩ := mem_iUnion.mp ht
  exact hn t htS s hs0 htd

def scaledF (x : (n : ℕ)→Fin (n+2)→X) (D : ℝ) (n : ℕ) : ℝ→ℝ :=
  F (show 2≤n+2 by omega) (x n) (((n+2:ℕ):ℝ)^(1/D))

def scaledK (x : (n : ℕ)→Fin (n+2)→X) (D : ℝ) (n : ℕ) : ℕ :=
  K (show 2≤n+2 by omega) (x n) (((n+2:ℕ):ℝ)^(1/D))

/-- Full nearest-neighbor obstruction: pointwise convergence at every
positive radius to a continuous target with zero at the origin forces
the actual number of distinct scaled nearest-neighbor distances to
diverge. Repetitions in the indexed array are allowed. -/
theorem nearest_types_tendsto (C D : ℝ) (hC : 0<C) (hD : 0<D)
    (hc : CoverGrowth X C D) (x : (n : ℕ)→Fin (n+2)→X) (g : ℝ→ℝ)
    (hg : ContinuousOn g (Set.Ici 0)) (hg0 : g 0=0)
    (hlim : ∀ s,0<s→Tendsto (fun n=>scaledF x D n s) atTop (𝓝 (g s))) :
    Tendsto (scaledK x D) atTop atTop := by
  obtain ⟨R,hR,L,hL⟩ := quantitative_growth_obstruction C D hC hD hc
  have hmono (n : ℕ) : Monotone (scaledF x D n) := F_mono _ _ _
  have hnon (n : ℕ) (s : ℝ) (_ : 0≤s) : 0≤scaledF x D n s := F_nonneg _ _ _ _
  apply tendsto_atTop.mpr
  intro k
  let eps : ℝ := 1/(8*((k:ℝ)+1))
  have hep : 0<eps := by dsimp [eps]; positivity
  have hu := uniform_from_pointwise (scaledF x D) g hmono hnon hg hg0 hlim (R+1) eps hep
  have hn : ∀ᶠ n : ℕ in atTop,L≤n := eventually_ge_atTop L
  filter_upwards [hn,hu] with n hn hu
  have hN : 2≤n+2 := by omega
  have hLg : L≤n+2 := by omega
  have hbound := hL (n+2) hLg hN (x n) g (hg.mono (fun _ h=>h.1)) hg0 eps hu
  change 1/(4*(scaledK x D n:ℝ))≤eps at hbound
  have hKpos : 0<(scaledK x D n:ℝ) := by
    exact_mod_cast K_pos hN (x n) (((n+2:ℕ):ℝ)^(1/D))
  by_contra! hh
  have hkr : (scaledK x D n:ℝ)<k := by exact_mod_cast hh
  dsimp [eps] at hbound
  have hcross := (div_le_div_iff₀ (by positivity : 0<4*(scaledK x D n:ℝ)) (by positivity : (0:ℝ)<8*((k:ℝ)+1))).mp hbound
  linarith

/-- Exact source endpoint hypotheses: the target need not have been
defined continuously at zero; its positive-radius right limit is zero. -/
theorem nearest_types_right_limit (C D : ℝ) (hC : 0<C) (hD : 0<D)
    (hc : CoverGrowth X C D) (x : (n : ℕ)→Fin (n+2)→X) (g : ℝ→ℝ)
    (hg : ContinuousOn g (Set.Ioi 0))
    (hg0 : Tendsto g (𝓝[Set.Ioi 0] (0:ℝ)) (𝓝 0))
    (hlim : ∀ s,0<s→Tendsto (fun n=>scaledF x D n s) atTop (𝓝 (g s))) :
    Tendsto (scaledK x D) atTop atTop := by
  let g' : ℝ→ℝ := fun t=>if t=0 then 0 else g t
  have heq : Set.EqOn g' g (Set.Ioi 0) := by
    intro t ht
    simp [g',ne_of_gt (show (0:ℝ)<t from ht)]
  have h0 : g' 0=0 := by simp [g']
  have hcont : ContinuousOn g' (Set.Ici 0) := by
    intro t ht
    by_cases hz : t=0
    · subst t
      rw [←continuousWithinAt_Ioi_iff_Ici]
      change Tendsto g' (𝓝[Set.Ioi 0] (0:ℝ)) (𝓝 (g' 0))
      rw [h0]
      apply hg0.congr'
      filter_upwards [self_mem_nhdsWithin] with t ht
      exact (heq ht).symm
    · have ht' : 0<t := lt_of_le_of_ne ht (Ne.symm hz)
      have h' : ContinuousOn g' (Set.Ioi 0) := hg.congr heq
      exact ((h' t ht').continuousAt (Ioi_mem_nhds ht')).continuousWithinAt
  apply nearest_types_tendsto C D hC hD hc x g' hcont h0
  intro s hs
  rw [heq hs]
  exact hlim s hs

end
end WeissPacking
#print axioms WeissPacking.neighbor_nonempty
#print axioms WeissPacking.near_ne
#print axioms WeissPacking.near_le
#print axioms WeissPacking.far_card_le
#print axioms WeissPacking.close_card_ge
#print axioms WeissPacking.nearest_nonneg
#print axioms WeissPacking.K_pos
#print axioms WeissPacking.atom_from_fiber
#print axioms WeissPacking.big_atom
#print axioms WeissPacking.pairs_mono
#print axioms WeissPacking.F_mono
#print axioms WeissPacking.F_nonneg
#print axioms WeissPacking.atom_subset
#print axioms WeissPacking.jump_lower
#print axioms WeissPacking.uniform_error_atom
#print axioms WeissPacking.quantitative_cover_obstruction
#print axioms WeissPacking.cover_growth_large
#print axioms WeissPacking.quantitative_growth_obstruction
#print axioms WeissPacking.local_uniform_control
#print axioms WeissPacking.uniform_from_pointwise
#print axioms WeissPacking.nearest_types_tendsto
#print axioms WeissPacking.nearest_types_right_limit
