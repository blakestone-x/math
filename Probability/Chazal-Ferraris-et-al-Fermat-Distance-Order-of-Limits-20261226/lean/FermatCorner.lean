/- Finite deterministic geometric mechanism in the high-power Fermat distance manuscript.
   Actual finite complete walks, squared Euclidean cube coordinates,
   antipodal localization under absence of a threshold path, exact cross
   minimax value, and two-short-links powered infimum estimate. A real
   Euclidean power alpha is encoded by squared-distance exponent alpha/2.
   No probability, tail-volume, Dirichlet law, CV limit or novelty claim. -/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic

open Finset BigOperators
noncomputable section
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace FermatCorner

variable {V : Type*} [DecidableEq V]

inductive Walk : V → V → List (V×V) → Prop
  | nil (x) : Walk x x []
  | step {x y z : V} {es : List (V×V)} : Walk y z es → Walk x z ((x,y)::es)

def AtMost (w : V → V → ℝ) (T : ℝ) (s t : V) : Prop :=
  ∃ es, Walk s t es ∧ ∀ e ∈ es, w e.1 e.2 ≤ T

theorem direct_walk (w : V → V → ℝ) (T : ℝ) {s t : V} (h : w s t ≤ T) : AtMost w T s t :=
  ⟨[(s,t)],Walk.step (Walk.nil t),by intro e he; simpa using (List.mem_singleton.mp he ▸ h)⟩

theorem two_walk (w : V → V → ℝ) (T : ℝ) {s z t : V} (h1 : w s z ≤ T)
    (h2 : w z t ≤ T) : AtMost w T s t := by
  refine ⟨[(s,z),(z,t)],Walk.step (Walk.step (Walk.nil t)), ?_⟩
  intro e he
  simp only [List.mem_cons,List.not_mem_nil,or_false] at he
  rcases he with rfl | rfl <;> assumption

theorem three_walk (w : V → V → ℝ) (T : ℝ) {s x y t : V} (h1 : w s x ≤ T)
    (h2 : w x y ≤ T) (h3 : w y t ≤ T) : AtMost w T s t := by
  refine ⟨[(s,x),(x,y),(y,t)],Walk.step (Walk.step (Walk.step (Walk.nil t))), ?_⟩
  intro e he
  simp only [List.mem_cons,List.not_mem_nil,or_false] at he
  rcases he with rfl | rfl | rfl <;> assumption

theorem crossing_edge {s t : V} {es : List (V×V)} (hw : Walk s t es)
    (c : V → Bool) (hst : c s ≠ c t) : ∃ e ∈ es, c e.1 ≠ c e.2 := by
  induction hw with
  | nil x => exact False.elim (hst rfl)
  | @step x y z es hw ih =>
    by_cases hxy : c x = c y
    · obtain ⟨e,he,hc⟩ := ih (by simpa [hxy] using hst)
      exact ⟨e,List.mem_cons_of_mem _ he,hc⟩
    · exact ⟨(x,y),by simp,hxy⟩

theorem threshold_cross_iff (w : V → V → ℝ) (T : ℝ) (c : V → Bool) {s t : V}
    (hs : c s = false) (ht : c t = true)
    (hshort : ∀ x y, c x=c y → w x y ≤ T)
    (hsymm : ∀ x y, w x y = w y x) :
    AtMost w T s t ↔ ∃ x y, c x=false ∧ c y=true ∧ w x y ≤ T := by
  constructor
  · rintro ⟨es,hp,he⟩
    obtain ⟨⟨x,y⟩,hm,hc⟩ := crossing_edge hp c (by simp [hs,ht])
    by_cases hcx : c x = false
    · have hcy : c y = true := by cases h : c y <;> simp_all
      exact ⟨x,y,hcx,hcy,he (x,y) hm⟩
    · have hcx' : c x = true := by cases h : c x <;> simp_all
      have hcy' : c y = false := by cases h : c y <;> simp_all
      refine ⟨y,x,hcy',hcx',?_⟩
      rw [hsymm]
      exact he (x,y) hm
  · rintro ⟨x,y,hx,hy,hxy⟩
    exact three_walk w T (hshort s x (by rw [hs,hx])) hxy (hshort y t (by rw [hy,ht]))

theorem no_path_long_pair (w : V → V → ℝ) (T : ℝ) {s t : V}
    (h : ¬ AtMost w T s t) : T < w s t :=
  lt_of_not_ge fun hh => h (direct_walk w T hh)

theorem no_path_long_incident (w : V → V → ℝ) (T : ℝ) {s t : V}
    (h : ¬ AtMost w T s t) (z : V) : T < w s z ∨ T < w z t := by
  by_contra hn
  push Not at hn
  exact h (two_walk w T hn.1 hn.2)

structure CubePoint (d : ℕ) where
  coord : Fin d → ℝ
  lower : ∀ i, 0 ≤ coord i
  upper : ∀ i, coord i ≤ 1

variable {d : ℕ}

def sqdist (x y : CubePoint d) : ℝ := ∑ i, (x.coord i-y.coord i)^2

def corner (x : CubePoint d) (i : Fin d) : Bool := decide (1/2 < x.coord i)

def opposite (c : Fin d → Bool) : Fin d → Bool := fun i => !c i

def InBox (δ : ℝ) (c : Fin d → Bool) (x : CubePoint d) : Prop :=
  ∀ i, if c i = true then 1-δ ≤ x.coord i else x.coord i ≤ δ

theorem sqdist_nonneg (x y : CubePoint d) : 0 ≤ sqdist x y := sum_nonneg fun i _ => sq_nonneg _

theorem sqdist_symm (x y : CubePoint d) : sqdist x y = sqdist y x := by
  exact sum_congr rfl fun i _ => by ring

theorem coord_deficit_nonneg (x y : CubePoint d) (i : Fin d) :
    0 ≤ 1-(x.coord i-y.coord i)^2 := by
  have h1 : -1 ≤ x.coord i-y.coord i := by linarith [x.lower i,y.upper i]
  have h2 : x.coord i-y.coord i ≤ 1 := by linarith [x.upper i,y.lower i]
  nlinarith [mul_nonneg (sub_nonneg.mpr h2) (show 0≤1+x.coord i-y.coord i by linarith)]

theorem coord_deficit_lt {δ : ℝ} (x y : CubePoint d)
    (h : (d:ℝ)-δ < sqdist x y) (i : Fin d) :
    1-(x.coord i-y.coord i)^2 < δ := by
  have hh : (∑ j, (1-(x.coord j-y.coord j)^2)) = (d:ℝ)-sqdist x y := by simp [sqdist,sum_sub_distrib]
  have hi := single_le_sum (fun j _ => coord_deficit_nonneg x y j) (mem_univ i)
  rw [hh] at hi
  linarith

theorem long_coordinates {δ : ℝ} (hδ : δ < 1/2) (x y : CubePoint d)
    (h : (d:ℝ)-δ < sqdist x y) (i : Fin d) :
    (x.coord i < δ ∧ 1-δ < y.coord i) ∨
    (y.coord i < δ ∧ 1-δ < x.coord i) := by
  have hd := coord_deficit_lt x y h i
  by_cases hxy : x.coord i ≤ y.coord i
  · left
    have hz : 0 ≤ y.coord i-x.coord i := sub_nonneg.mpr hxy
    have hz' : y.coord i-x.coord i ≤ 1 := by linarith [y.upper i,x.lower i]
    have hn : (y.coord i-x.coord i)^2 ≤ y.coord i-x.coord i := by
      nlinarith [mul_nonneg hz (sub_nonneg.mpr hz')]
    constructor <;> nlinarith [x.lower i,y.upper i]
  · right
    have hz : 0 ≤ x.coord i-y.coord i := sub_nonneg.mpr (le_of_not_ge hxy)
    have hz' : x.coord i-y.coord i ≤ 1 := by linarith [x.upper i,y.lower i]
    have hn : (x.coord i-y.coord i)^2 ≤ x.coord i-y.coord i := by
      nlinarith [mul_nonneg hz (sub_nonneg.mpr hz')]
    constructor <;> nlinarith [y.lower i,x.upper i]

theorem long_corner {δ : ℝ} (hδ : δ < 1/2) (x y : CubePoint d)
    (h : (d:ℝ)-δ < sqdist x y) :
    InBox δ (corner x) x ∧ InBox δ (opposite (corner x)) y ∧ corner y = opposite (corner x) := by
  have hc (i : Fin d) := long_coordinates hδ x y h i
  refine ⟨?_,?_,?_⟩
  · intro i
    rcases hc i with ⟨hx,hy⟩ | ⟨hy,hx⟩
    · have hl : ¬ (1/2 : ℝ) < x.coord i := by linarith
      simp only [corner,hl,decide_false,decide_true]
      simpa using hx.le
    · have hl : (1/2 : ℝ) < x.coord i := by linarith
      simp only [corner,hl,decide_false,decide_true]
      simpa using hx.le
  · intro i
    rcases hc i with ⟨hx,hy⟩ | ⟨hy,hx⟩
    · have hl : ¬ (1/2 : ℝ) < x.coord i := by linarith
      simp only [opposite,corner,hl,decide_false,decide_true]
      simpa using hy.le
    · have hl : (1/2 : ℝ) < x.coord i := by linarith
      simp only [opposite,corner,hl,decide_false,decide_true]
      simpa using hy.le
  · funext i
    rcases hc i with ⟨hx,hy⟩ | ⟨hy,hx⟩
    · have h1 : ¬ (1/2 : ℝ) < x.coord i := by linarith
      have h2 : (1/2 : ℝ) < y.coord i := by linarith
      simp only [opposite,corner,h1,h2,decide_false,decide_true,Bool.not_true,Bool.not_false]
    · have h1 : (1/2 : ℝ) < x.coord i := by linarith
      have h2 : ¬ (1/2 : ℝ) < y.coord i := by linarith
      simp only [opposite,corner,h1,h2,decide_false,decide_true,Bool.not_true,Bool.not_false]

theorem opposite_invol (c : Fin d → Bool) : opposite (opposite c) = c := by
  funext i
  simp [opposite]

theorem box_corner_unique {δ : ℝ} (hδ : δ < 1/2) (c : Fin d → Bool) (x : CubePoint d)
    (h : InBox δ c x) : corner x = c := by
  funext i
  have hi := h i
  cases hc : c i
  · simp [hc] at hi
    have hn : ¬ (1/2 : ℝ) < x.coord i := by linarith
    simp only [corner,hn,decide_false,decide_true]
  · simp [hc] at hi
    have hn : (1/2 : ℝ) < x.coord i := by linarith
    simp only [corner,hn,decide_false,decide_true]

theorem same_box_short {δ : ℝ} (hδ : 0 ≤ δ) (c : Fin d → Bool) (x y : CubePoint d)
    (hx : InBox δ c x) (hy : InBox δ c y) : sqdist x y ≤ (d:ℝ)*δ^2 := by
  calc
    _ ≤ ∑ i : Fin d, δ^2 := by
      apply sum_le_sum
      intro i _
      have hxi := hx i
      have hyi := hy i
      have hh : -δ ≤ x.coord i-y.coord i ∧ x.coord i-y.coord i ≤ δ := by
        cases hc : c i <;> simp [hc] at hxi hyi <;> constructor <;> linarith [x.lower i,x.upper i,y.lower i,y.upper i]
      nlinarith [mul_nonneg (sub_nonneg.mpr hh.2) (show 0 ≤ δ+x.coord i-y.coord i by linarith [hh.1])]
    _ = _ := by simp

theorem finite_sample_corner_forcing {δ : ℝ} (hδ : δ < 1/2)
    (p : V → CubePoint d) {s t : V}
    (h : ¬ AtMost (fun x y => sqdist (p x) (p y)) ((d:ℝ)-δ) s t) :
    InBox δ (corner (p s)) (p s) ∧ InBox δ (opposite (corner (p s))) (p t) ∧
      (∀ z, InBox δ (corner (p s)) (p z) ∨ InBox δ (opposite (corner (p s))) (p z)) := by
  have hst := long_corner hδ (p s) (p t) (no_path_long_pair (fun u v => sqdist (p u) (p v)) _ h)
  refine ⟨hst.1,hst.2.1,?_⟩
  intro z
  rcases no_path_long_incident (fun u v => sqdist (p u) (p v)) _ h z with hsz | hzt
  · exact Or.inr (long_corner hδ (p s) (p z) hsz).2.1
  · have htz : (d:ℝ)-δ < sqdist (p t) (p z) := by rwa [sqdist_symm]
    have hz := (long_corner hδ (p t) (p z) htz).2.1
    rw [hst.2.2,opposite_invol] at hz
    exact Or.inl hz

section FiniteCross
variable [Fintype V]

def crossEdges (c : V → Bool) : Finset (V×V) :=
  univ.filter (fun e => c e.1 = false ∧ c e.2 = true)

theorem crossEdges_nonempty (c : V → Bool) {s t : V}
    (hs : c s=false) (ht : c t=true) : (crossEdges c).Nonempty :=
  ⟨(s,t),by simp [crossEdges,hs,ht]⟩

def crossMinimum (w : V → V → ℝ) (c : V → Bool) (hn : (crossEdges c).Nonempty) : ℝ :=
  (crossEdges c).inf' hn (fun e => w e.1 e.2)

theorem crossMinimum_attain (w : V → V → ℝ) (c : V → Bool) (hn : (crossEdges c).Nonempty) :
    ∃ x y, c x=false ∧ c y=true ∧ w x y = crossMinimum w c hn := by
  obtain ⟨⟨x,y⟩,he,hh⟩ := exists_mem_eq_inf' hn (fun e => w e.1 e.2)
  have he' := (mem_filter.mp he).2
  exact ⟨x,y,he'.1,he'.2,hh.symm⟩

theorem crossMinimum_le (w : V → V → ℝ) (c : V → Bool) (hn : (crossEdges c).Nonempty)
    {x y : V} (hx : c x=false) (hy : c y=true) : crossMinimum w c hn ≤ w x y :=
  inf'_le _ (by simp [crossEdges,hx,hy] : (x,y) ∈ crossEdges c)

theorem exact_cross_bottleneck (w : V → V → ℝ) (c : V → Bool) {s t : V}
    (hs : c s=false) (ht : c t=true) (hsymm : ∀ x y, w x y=w y x)
    (hshort : ∀ x y, c x=c y → w x y ≤ crossMinimum w c (crossEdges_nonempty c hs ht)) :
    AtMost w (crossMinimum w c (crossEdges_nonempty c hs ht)) s t ∧
      (∀ T, AtMost w T s t → crossMinimum w c (crossEdges_nonempty c hs ht) ≤ T) := by
  let hn := crossEdges_nonempty c hs ht
  obtain ⟨x,y,hx,hy,he⟩ := crossMinimum_attain w c hn
  constructor
  · exact three_walk w _ (hshort s x (by rw [hs,hx])) he.le (hshort y t (by rw [hy,ht]))
  · intro T h
    obtain ⟨es,hw,hb⟩ := h
    obtain ⟨⟨u,v⟩,hm,hc⟩ := crossing_edge hw c (by simp [hs,ht])
    by_cases hu : c u=false
    · have hv : c v=true := by cases hh : c v <;> simp_all
      exact le_trans (crossMinimum_le w c hn hu hv) (hb (u,v) hm)
    · have hu' : c u=true := by cases hh : c u <;> simp_all
      have hv' : c v=false := by cases hh : c v <;> simp_all
      exact le_trans (crossMinimum_le w c hn hv' hu') (by simpa [hsymm u v] using hb (u,v) hm)

def cost (w : V → V → ℝ) (p : ℝ) (es : List (V×V)) : ℝ :=
  (es.map (fun e => (w e.1 e.2)^p)).sum

theorem cost_nonneg (w : V → V → ℝ) (p : ℝ) (hw : ∀ x y, 0≤w x y) (es : List (V×V)) :
    0≤cost w p es := by
  induction es with
  | nil => simp [cost]
  | cons e es ih =>
    simp only [cost,List.map_cons,List.sum_cons]
    exact add_nonneg (Real.rpow_nonneg (hw _ _) _) ih

theorem edge_cost_le (w : V → V → ℝ) (p : ℝ) (hw : ∀ x y, 0≤w x y)
    (es : List (V×V)) (e : V×V) (he : e∈es) :
    (w e.1 e.2)^p ≤ cost w p es := by
  induction es with
  | nil => simp at he
  | cons e' es ih =>
    simp only [List.mem_cons] at he
    simp only [cost,List.map_cons,List.sum_cons]
    rcases he with rfl | he
    · exact le_add_of_nonneg_right (cost_nonneg w p hw es)
    · have hi := ih he
      exact le_trans hi (le_add_of_nonneg_left (Real.rpow_nonneg (hw _ _) _))

theorem cross_min_cost_bound (w : V → V → ℝ) (p : ℝ) (hp : 0≤p) (hw : ∀ x y, 0≤w x y)
    (c : V → Bool) {s t : V} (hs : c s=false) (ht : c t=true)
    (hsymm : ∀ x y, w x y=w y x) (S : ℝ)
    (hshort : ∀ x y, c x=c y → w x y ≤ S)
    (hS : 0≤S) :
    (∀ es, Walk s t es → (crossMinimum w c (crossEdges_nonempty c hs ht))^p ≤ cost w p es) ∧
    (∃ es, Walk s t es ∧ cost w p es ≤
      (crossMinimum w c (crossEdges_nonempty c hs ht))^p + 2*S^p) := by
  let hn := crossEdges_nonempty c hs ht
  constructor
  · intro es h
    obtain ⟨⟨x,y⟩,he,hc⟩ := crossing_edge h c (by simp [hs,ht])
    have h0 : 0≤crossMinimum w c hn := by
      obtain ⟨a,b,ha,hb,hh⟩ := crossMinimum_attain w c hn
      rw [← hh]; exact hw _ _
    have hh : crossMinimum w c hn ≤ w x y := by
      by_cases hx : c x=false
      · have hy : c y=true := by cases h : c y <;> simp_all
        exact crossMinimum_le w c hn hx hy
      · have hx' : c x=true := by cases h : c x <;> simp_all
        have hy' : c y=false := by cases h : c y <;> simp_all
        rw [hsymm]
        exact crossMinimum_le w c hn hy' hx'
    exact le_trans (Real.rpow_le_rpow h0 hh hp) (edge_cost_le w p hw es (x,y) he)
  · obtain ⟨x,y,hx,hy,he⟩ := crossMinimum_attain w c hn
    refine ⟨[(s,x),(x,y),(y,t)],Walk.step (Walk.step (Walk.step (Walk.nil t))),?_⟩
    have h1 := Real.rpow_le_rpow (hw s x) (hshort s x (by rw [hs,hx])) hp
    have h3 := Real.rpow_le_rpow (hw y t) (hshort y t (by rw [hy,ht])) hp
    simp [cost,he]
    linarith

end FiniteCross
section CubeConclusion
variable [Fintype V]

theorem opposite_ne (hd : 0<d) (c : Fin d → Bool) : opposite c ≠ c := by
  intro h
  have he := congrFun h ⟨0,hd⟩
  cases hh : c ⟨0,hd⟩ <;> simp [opposite,hh] at he

theorem squared_short_bound {δ : ℝ} (hδ0 : 0≤δ) (hδ : δ<1/2) (hd : 0<d) :
    (d:ℝ)*δ^2 ≤ (d:ℝ)-δ := by
  have hdn : (1:ℝ) ≤ d := by exact_mod_cast hd
  have hh : δ^2≤1/4 := by nlinarith [mul_nonneg (show 0≤1/2-δ by linarith) (show 0≤1/2+δ by linarith)]
  have hm := mul_nonneg (show 0≤(d:ℝ)-1 by linarith) (show 0≤1-δ^2 by linarith)
  nlinarith

theorem rare_cube_exact_bottleneck_and_powered_cost {δ pwr : ℝ}
    (hδ0 : 0≤δ) (hδ : δ<1/2) (hd : 0<d) (hp : 0≤pwr)
    (points : V → CubePoint d) {s t : V}
    (hne : ¬ AtMost (fun x y => sqdist (points x) (points y)) ((d:ℝ)-δ) s t) :
    ∃ B : ℝ, (d:ℝ)-δ < B ∧
      AtMost (fun x y => sqdist (points x) (points y)) B s t ∧
      (∀ T, AtMost (fun x y => sqdist (points x) (points y)) T s t → B≤T) ∧
      (∀ es, Walk s t es → B^pwr ≤ cost (fun x y => sqdist (points x) (points y)) pwr es) ∧
      (∃ es, Walk s t es ∧ cost (fun x y => sqdist (points x) (points y)) pwr es ≤ B^pwr+2*((d:ℝ)*δ^2)^pwr) := by
  let w : V → V → ℝ := fun x y => sqdist (points x) (points y)
  let c : V → Bool := fun x => decide (corner (points x) ≠ corner (points s))
  have hboxes := finite_sample_corner_forcing hδ points hne
  have hs : c s=false := by simp [c]
  have ht : c t=true := by
    have hh := box_corner_unique hδ _ _ hboxes.2.1
    simp [c,hh,opposite_ne hd]
  have hcls (x : V) : (c x=false → InBox δ (corner (points s)) (points x)) ∧
      (c x=true → InBox δ (opposite (corner (points s))) (points x)) := by
    rcases hboxes.2.2 x with hx | hx
    · have hh := box_corner_unique hδ _ _ hx
      simp [c,hh,hx]
    · have hh := box_corner_unique hδ _ _ hx
      simp [c,hh,opposite_ne hd,hx]
  have hshort (x y : V) (hxy : c x=c y) : w x y ≤ (d:ℝ)*δ^2 := by
    cases hx : c x
    · have hy : c y=false := hxy.symm.trans hx
      exact same_box_short hδ0 _ _ _ ((hcls x).1 hx) ((hcls y).1 hy)
    · have hy : c y=true := hxy.symm.trans hx
      exact same_box_short hδ0 _ _ _ ((hcls x).2 hx) ((hcls y).2 hy)
  let hn := crossEdges_nonempty c hs ht
  let B := crossMinimum w c hn
  have hB : (d:ℝ)-δ < B := by
    by_contra hnB
    have hshortT (x y : V) (hxy : c x=c y) : w x y ≤ (d:ℝ)-δ :=
      le_trans (hshort x y hxy) (squared_short_bound hδ0 hδ hd)
    obtain ⟨x,y,hx,hy,he⟩ := crossMinimum_attain w c hn
    exact hne ((threshold_cross_iff w _ c hs ht hshortT (fun u v => sqdist_symm _ _)).2
      ⟨x,y,hx,hy,he ▸ le_of_not_gt hnB⟩)
  have hex := exact_cross_bottleneck w c hs ht (fun u v => sqdist_symm _ _)
    (fun x y hxy => le_trans (hshort x y hxy) (le_trans (squared_short_bound hδ0 hδ hd) hB.le))
  have hcost := cross_min_cost_bound w pwr hp (fun u v => sqdist_nonneg _ _) c hs ht
      (fun u v => sqdist_symm _ _) ((d:ℝ)*δ^2) hshort (mul_nonneg (Nat.cast_nonneg d) (sq_nonneg _))
  exact ⟨B,hB,hex.1,hex.2,hcost.1,hcost.2⟩

end CubeConclusion
section Infimum
variable [Fintype V]

def FermatPower (w : V → V → ℝ) (p : ℝ) (s t : V) : ℝ :=
  sInf {a : ℝ | ∃ es, Walk s t es ∧ a = cost w p es}

def Bottleneck (w : V → V → ℝ) (s t : V) : ℝ := sInf {T : ℝ | AtMost w T s t}

theorem fermat_lower (w : V → V → ℝ) (p : ℝ) {s t : V} (a : ℝ)
    (h : ∀ es, Walk s t es → a ≤ cost w p es) : a ≤ FermatPower w p s t := by
  unfold FermatPower
  apply le_csInf
  · exact ⟨cost w p [(s,t)],[(s,t)],Walk.step (Walk.nil t),rfl⟩
  · rintro _ ⟨es,hw,rfl⟩
    exact h es hw

theorem fermat_upper (w : V → V → ℝ) (p : ℝ) (hw : ∀ x y, 0≤w x y)
    {s t : V} {es : List (V×V)} (h : Walk s t es) : FermatPower w p s t ≤ cost w p es := by
  unfold FermatPower
  apply csInf_le
  · exact ⟨0,by rintro _ ⟨es',hw',rfl⟩; exact cost_nonneg w p hw es'⟩
  · exact ⟨es,h,rfl⟩

theorem bottleneck_exact (w : V → V → ℝ) {s t : V} {b : ℝ} (hb : AtMost w b s t)
    (hmin : ∀ T, AtMost w T s t → b≤T) : Bottleneck w s t=b := by
  unfold Bottleneck
  exact le_antisymm (csInf_le ⟨b,hmin⟩ hb) (le_csInf ⟨b,hb⟩ hmin)

theorem cube_fermat_exact_rare {δ pwr : ℝ} (hδ0 : 0≤δ) (hδ : δ<1/2) (hd : 0<d) (hp : 0≤pwr)
    (points : V → CubePoint d) {s t : V}
    (hne : ¬ AtMost (fun x y => sqdist (points x) (points y)) ((d:ℝ)-δ) s t) :
    let w := fun x y => sqdist (points x) (points y)
    let B := Bottleneck w s t
    (d:ℝ)-δ < B ∧ B^pwr ≤ FermatPower w pwr s t ∧
      FermatPower w pwr s t ≤ B^pwr+2*((d:ℝ)*δ^2)^pwr := by
  obtain ⟨b,hb,hpath,hmin,hl,es,hw,hu⟩ :=
    rare_cube_exact_bottleneck_and_powered_cost hδ0 hδ hd hp points hne
  dsimp
  rw [bottleneck_exact _ hpath hmin]
  exact ⟨hb,fermat_lower _ _ _ hl,le_trans (fermat_upper _ _ (fun x y => sqdist_nonneg _ _) hw) hu⟩

theorem squared_power_is_euclidean (x y : CubePoint d) (α : ℝ) :
    (Real.sqrt (sqdist x y))^α = (sqdist x y)^(α/2) := by
  rw [Real.sqrt_eq_rpow,← Real.rpow_mul (sqdist_nonneg x y)]
  congr 1
  ring

end Infimum
end FermatCorner

#print axioms FermatCorner.direct_walk
#print axioms FermatCorner.two_walk
#print axioms FermatCorner.three_walk
#print axioms FermatCorner.crossing_edge
#print axioms FermatCorner.threshold_cross_iff
#print axioms FermatCorner.no_path_long_pair
#print axioms FermatCorner.no_path_long_incident
#print axioms FermatCorner.sqdist_nonneg
#print axioms FermatCorner.sqdist_symm
#print axioms FermatCorner.coord_deficit_nonneg
#print axioms FermatCorner.coord_deficit_lt
#print axioms FermatCorner.long_coordinates
#print axioms FermatCorner.long_corner
#print axioms FermatCorner.opposite_invol
#print axioms FermatCorner.box_corner_unique
#print axioms FermatCorner.same_box_short
#print axioms FermatCorner.finite_sample_corner_forcing
#print axioms FermatCorner.crossEdges_nonempty
#print axioms FermatCorner.crossMinimum_attain
#print axioms FermatCorner.crossMinimum_le
#print axioms FermatCorner.exact_cross_bottleneck
#print axioms FermatCorner.cost_nonneg
#print axioms FermatCorner.edge_cost_le
#print axioms FermatCorner.cross_min_cost_bound
#print axioms FermatCorner.opposite_ne
#print axioms FermatCorner.squared_short_bound
#print axioms FermatCorner.rare_cube_exact_bottleneck_and_powered_cost
#print axioms FermatCorner.fermat_lower
#print axioms FermatCorner.fermat_upper
#print axioms FermatCorner.bottleneck_exact
#print axioms FermatCorner.cube_fermat_exact_rare
#print axioms FermatCorner.squared_power_is_euclidean
