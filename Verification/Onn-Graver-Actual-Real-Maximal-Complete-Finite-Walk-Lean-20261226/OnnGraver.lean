import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Int.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
open scoped BigOperators
namespace OnnGraver
noncomputable section
set_option maxHeartbeats 2000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

abbrev Vec (n : ℕ) := Fin n→ℤ
abbrev Mat (m n : ℕ) := Fin m→Fin n→ℤ

def dot {n : ℕ} (w x : Vec n) : ℤ := ∑ i,w i*x i

def mulVec {m n : ℕ} (A : Mat m n) (x : Vec n) : Vec m := fun j => dot (A j) x
def Kernel {m n : ℕ} (A : Mat m n) (x : Vec n) : Prop := mulVec A x=0

def feasible {m n : ℕ} (A : Mat m n) (b : Vec m) (l u x : Vec n) : Prop :=
  mulVec A x=b ∧ ∀ i,l i≤x i ∧ x i≤u i

def Optimal {m n : ℕ} (A : Mat m n) (b : Vec m) (l u w x : Vec n) : Prop :=
  feasible A b l u x ∧ ∀ y,feasible A b l u y → dot w y≤dot w x

def conformal {n : ℕ} (h y : Vec n) : Prop :=
  ∀ i,(0≤y i ∧ y i≤h i) ∨ (h i≤y i ∧ y i≤0)

def Graver {m n : ℕ} (A : Mat m n) (g : Vec n) : Prop :=
  Kernel A g ∧ g≠0 ∧ ∀ f, Kernel A f → conformal g f → f≠0 → f=g

def norm1 {n : ℕ} (x : Vec n) : ℕ := ∑ i,(x i).natAbs

def support {n : ℕ} (h : Vec n) : Finset (Fin n) := Finset.univ.filter (fun i => h i≠0)
def sigma {n : ℕ} (h : Vec n) (i : Fin n) : ℤ := if h i<0 then -1 else 1

def signed {n : ℕ} (h y : Vec n) (i : Fin n) : ℤ := sigma h i*y i

theorem dot_add {n : ℕ} (w x y : Vec n) : dot w (x+y)=dot w x+dot w y := by
  unfold dot
  simp [mul_add,Finset.sum_add_distrib]

theorem dot_sub {n : ℕ} (w x y : Vec n) : dot w (x-y)=dot w x-dot w y := by
  unfold dot
  simp [mul_sub,Finset.sum_sub_distrib]

theorem dot_smul {n : ℕ} (w x : Vec n) (k : ℤ) : dot w (k • x)=k*dot w x := by
  unfold dot
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  simp [zsmul_eq_mul]
  ring

theorem mulVec_add {m n : ℕ} (A : Mat m n) (x y : Vec n) : mulVec A (x+y)=mulVec A x+mulVec A y := by
  funext j
  exact dot_add _ _ _

theorem mulVec_sub {m n : ℕ} (A : Mat m n) (x y : Vec n) : mulVec A (x-y)=mulVec A x-mulVec A y := by
  funext j
  exact dot_sub _ _ _

theorem mulVec_smul {m n : ℕ} (A : Mat m n) (x : Vec n) (k : ℤ) :
    mulVec A (k • x)=k • mulVec A x := by
  funext j
  change dot (A j) (k • x)=k*dot (A j) x
  exact dot_smul _ _ _

theorem kernel_sub {m n : ℕ} (A : Mat m n) {x y : Vec n} (hx : Kernel A x) (hy : Kernel A y) :
    Kernel A (x-y) := by unfold Kernel at *; rw [mulVec_sub,hx,hy,sub_zero]

theorem conformal_refl {n : ℕ} (h : Vec n) : conformal h h := by
  intro i; omega

theorem conformal_split {n : ℕ} {h g f : Vec n} (hg : conformal h g) (hf : conformal g f) :
    conformal h f ∧ conformal h (g-f) := by
  constructor
  · intro i
    have h1 := hg i
    have h2 := hf i
    omega
  · intro i
    have h1 := hg i
    have h2 := hf i
    change (0≤g i-f i ∧ g i-f i≤h i) ∨ (h i≤g i-f i ∧ g i-f i≤0)
    omega

theorem conformal_signed {n : ℕ} {h y : Vec n} (hy : conformal h y) (i : Fin n) :
    signed h y i=(y i).natAbs ∧ 0≤signed h y i ∧ signed h y i≤(h i).natAbs := by
  have hh := hy i
  unfold signed sigma
  split <;> omega

theorem signed_conformal {n : ℕ} {h y : Vec n}
    (hy : ∀ i,0≤signed h y i ∧ signed h y i≤(h i).natAbs) : conformal h y := by
  intro i
  have hh := hy i
  unfold signed sigma at hh
  split at hh <;> omega

theorem norm1_split {n : ℕ} {g f : Vec n} (hf : conformal g f) :
    norm1 f+norm1 (g-f)=norm1 g := by
  unfold norm1
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have hh := hf i
  simp only [Pi.sub_apply]
  omega

theorem norm1_pos {n : ℕ} {g : Vec n} (hg : g≠0) : 0<norm1 g := by
  by_contra! h
  apply hg
  funext i
  have hi : (g i).natAbs≤norm1 g := Finset.single_le_sum (f:=fun j => (g j).natAbs) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
  have : (g i).natAbs=0 := by omega
  exact Int.natAbs_eq_zero.mp this

theorem conformal_zero {n : ℕ} {h y : Vec n} (hy : conformal h y) {i : Fin n} (hi : h i=0) :
    y i=0 := by have hh := hy i; omega

def R {n : ℕ} (h y : Vec n) : ℚ := ∑ i∈support h,(signed h y i:ℚ)/(h i).natAbs

theorem R_add {n : ℕ} (h x y : Vec n) : R h (x+y)=R h x+R h y := by
  simp [R,signed,mul_add,Int.cast_add,add_div,Finset.sum_add_distrib]

theorem R_sub {n : ℕ} (h x y : Vec n) : R h (x-y)=R h x-R h y := by
  simp [R,signed,mul_sub,Int.cast_sub,sub_div,Finset.sum_sub_distrib]

theorem R_self {n : ℕ} (h : Vec n) : R h h=(support h).card := by
  unfold R
  have he : ∀ i∈support h,(signed h h i:ℚ)/(h i).natAbs=1 := by
    intro i hi
    have hn : h i≠0 := (Finset.mem_filter.mp hi).2
    have hn' : (h i).natAbs≠0 := by simpa using hn
    have hh : (signed h h i:ℚ)=((h i).natAbs:ℚ) := by
      rw [(conformal_signed (conformal_refl h) i).1]
      exact Int.cast_natCast _
    rw [hh]
    exact div_self (by exact_mod_cast hn')
  rw [Finset.sum_congr rfl he,Finset.sum_const,nsmul_eq_mul,mul_one]

theorem R_nonneg {n : ℕ} {h g : Vec n} (hg : conformal h g) : 0≤R h g := by
  apply Finset.sum_nonneg
  intro i hi
  exact div_nonneg (by exact_mod_cast (conformal_signed hg i).2.1) (by positivity)

theorem R_pos {n : ℕ} {h g : Vec n} (hg : conformal h g) (hne : g≠0) : 0<R h g := by
  have he : ∃ i,g i≠0 := by by_contra! h; exact hne (funext h)
  obtain ⟨i,hi⟩ := he
  have hh : h i≠0 := fun hz => hi (conformal_zero hg hz)
  have hmem : i∈support h := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hh⟩
  have hpos : 0<(signed h g i:ℚ)/(h i).natAbs := by
    have hs : 0<signed h g i := by rw [(conformal_signed hg i).1]; exact_mod_cast Int.natAbs_pos.mpr hi
    exact div_pos (by exact_mod_cast hs) (by exact_mod_cast Int.natAbs_pos.mpr hh)
  exact lt_of_lt_of_le hpos (Finset.single_le_sum (f:=fun j => (signed h g j:ℚ)/(h j).natAbs)
    (fun j _ => div_nonneg (by exact_mod_cast (conformal_signed hg j).2.1) (by positivity)) hmem)

def Desirable {m n : ℕ} (A : Mat m n) (w h : Vec n) (y : Vec n) : Prop :=
  Kernel A y ∧ conformal h y ∧ y≠0 ∧
    ((support h).card:ℚ)*(dot w y:ℚ)≥(dot w h:ℚ)*R h y

theorem desirable_h {m n : ℕ} (A : Mat m n) (w h : Vec n) (hk : Kernel A h) (hne : h≠0) :
    Desirable A w h h := by
  refine ⟨hk,conformal_refl h,hne,?_⟩
  rw [R_self]
  apply le_of_eq
  ring

theorem desirable_split {m n : ℕ} (A : Mat m n) (w h g f : Vec n)
    (hg : Desirable A w h g) (hf : Kernel A f) (hconf : conformal g f)
    (hf0 : f≠0) (hfg : f≠g) : Desirable A w h f ∨ Desirable A w h (g-f) := by
  have hsplit := conformal_split hg.2.1 hconf
  have hk := kernel_sub A hg.1 hf
  have hn : g-f≠0 := by
    intro he
    apply hfg
    funext i
    have hh := congrFun he i
    change g i-f i=0 at hh
    omega
  by_cases h : ((support h).card:ℚ)*(dot w f:ℚ)≥(dot w h:ℚ)*R h f
  · exact Or.inl ⟨hf,hsplit.1,hf0,h⟩
  · refine Or.inr ⟨hk,hsplit.2,hn,?_⟩
    have hh := hg.2.2.2
    rw [dot_sub,Int.cast_sub,R_sub]
    nlinarith

theorem min_desirable_graver {m n : ℕ} (A : Mat m n) (w h g : Vec n)
    (hg : Desirable A w h g) (hmin : ∀ y,Desirable A w h y→norm1 g≤norm1 y) :
    Graver A g := by
  refine ⟨hg.1,hg.2.2.1,?_⟩
  intro f hf hconf hne
  by_contra hfg
  have hs := norm1_split hconf
  have hpos := norm1_pos hne
  have hn : g-f≠0 := by
    intro he
    apply hfg
    funext i
    have hh := congrFun he i
    change g i-f i=0 at hh
    omega
  have hpos' := norm1_pos hn
  rcases desirable_split A w h g f hg hf hconf hne hfg with he|he
  · have hh := hmin f he
    omega
  · have hh := hmin (g-f) he
    omega

theorem exists_min_desirable {m n : ℕ} (A : Mat m n) (w h : Vec n) (hk : Kernel A h) (hne : h≠0) :
    ∃ g,Desirable A w h g ∧ ∀ y,Desirable A w h y→norm1 g≤norm1 y := by
  classical
  let P : ℕ→Prop := fun k => ∃ y,Desirable A w h y ∧ norm1 y=k
  have hp : ∃ k,P k := ⟨norm1 h,h,desirable_h A w h hk hne,rfl⟩
  obtain ⟨g,hg,he⟩ := Nat.find_spec hp
  refine ⟨g,hg,?_⟩
  intro y hy
  rw [he]
  exact Nat.find_min' hp ⟨y,hy,rfl⟩

def D {n : ℕ} (h : Vec n) : ℕ := ∏ i∈support h,(h i).natAbs

theorem D_pos {n : ℕ} (h : Vec n) : 0<D h := by
  unfold D
  apply Finset.prod_pos
  intro i hi
  exact Int.natAbs_pos.mpr ((Finset.mem_filter.mp hi).2)

def d {n : ℕ} (h : Vec n) (i : Fin n) : ℕ :=
  if i∈support h then D h/(h i).natAbs else 0

theorem d_mul {n : ℕ} (h : Vec n) (i : Fin n) (hi : i∈support h) :
    d h i*(h i).natAbs=D h := by
  rw [d,if_pos hi,Nat.div_mul_cancel]
  unfold D
  exact Finset.dvd_prod_of_mem _ hi

def rowDensity {n : ℕ} (w h : Vec n) : Vec n :=
  fun i => ((support h).card:ℤ)*(D h:ℤ)*w i-dot w h*(d h i:ℤ)*sigma h i

theorem scaled_R {n : ℕ} (h y : Vec n) :
    (D h:ℚ)*R h y=∑ i,(d h i:ℚ)*(signed h y i:ℚ) := by
  unfold R
  rw [Finset.mul_sum]
  rw [← Finset.sum_subset (Finset.subset_univ (support h))]
  · apply Finset.sum_congr rfl
    intro i hi
    have he : (d h i:ℚ)*((h i).natAbs:ℚ)=(D h:ℚ) := by exact_mod_cast d_mul h i hi
    have hn : ((h i).natAbs:ℚ)≠0 := by exact_mod_cast (Int.natAbs_pos.mpr ((Finset.mem_filter.mp hi).2)).ne'
    rw [← he]
    field_simp
  · intro i _ hi
    simp [d,hi]

theorem density_row_equiv {n : ℕ} (w h y : Vec n) :
    0≤dot (rowDensity w h) y ↔
      ((support h).card:ℚ)*(dot w y:ℚ)≥(dot w h:ℚ)*R h y := by
  have he : (dot (rowDensity w h) y:ℚ)=
      (D h:ℚ)*(((support h).card:ℚ)*(dot w y:ℚ)-(dot w h:ℚ)*R h y) := by
    rw [mul_sub,show (D h:ℚ)*((dot w h:ℚ)*R h y)=(dot w h:ℚ)*((D h:ℚ)*R h y) by ring,scaled_R]
    unfold dot rowDensity
    push_cast
    simp_rw [sub_mul,Finset.sum_sub_distrib,Finset.mul_sum]
    congr 1
    · apply Finset.sum_congr rfl
      intro i hi
      ring
    · have he : (∑ x : Fin n,(w x:ℚ)*(h x:ℚ))=(dot w h:ℚ) := by unfold dot; push_cast; rfl
      rw [he]
      apply Finset.sum_congr rfl
      intro i hi
      unfold signed
      push_cast
      ring
  have hD : (0:ℚ)<D h := by exact_mod_cast D_pos h
  constructor
  · intro hh
    have hc : (0:ℚ)≤dot (rowDensity w h) y := by exact_mod_cast hh
    rw [he] at hc
    exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_left hD).mp hc)
  · intro hh
    have hc : (0:ℚ)≤dot (rowDensity w h) y := by rw [he]; exact mul_nonneg hD.le (sub_nonneg.mpr hh)
    exact_mod_cast hc

def DesirableIP {m n : ℕ} (A : Mat m n) (w h y : Vec n) : Prop :=
  Kernel A y ∧ (∀ i,0≤signed h y i ∧ signed h y i≤(h i).natAbs) ∧
    1≤∑ i,signed h y i ∧ 0≤dot (rowDensity w h) y

theorem norm1_signed {n : ℕ} {h y : Vec n} (hy : conformal h y) :
    (norm1 y:ℤ)=∑ i,signed h y i := by
  unfold norm1
  push_cast
  exact Finset.sum_congr rfl (fun i _ => by simpa only [Int.natCast_natAbs] using (conformal_signed hy i).1.symm)

theorem desirableIP_equiv {m n : ℕ} (A : Mat m n) (w h y : Vec n) :
    DesirableIP A w h y ↔ Desirable A w h y := by
  constructor
  · rintro ⟨hk,hb,h1,hd⟩
    have hc := signed_conformal hb
    have hn : y≠0 := by
      intro he
      subst y
      simp [signed] at h1
    exact ⟨hk,hc,hn,(density_row_equiv w h y).mp hd⟩
  · rintro ⟨hk,hc,hn,hd⟩
    refine ⟨hk,fun i => (conformal_signed hc i).2,?_,(density_row_equiv w h y).mpr hd⟩
    rw [← norm1_signed hc]
    exact_mod_cast norm1_pos hn

/-- The actual integer-linear auxiliary oracle objective identifies a Graver
vector. All rows are integer and the only non-box constraints are original
kernel equality, one nonzero row and one density row. -/
theorem IP_argmin_is_Graver {m n : ℕ} (A : Mat m n) (w h g : Vec n)
    (hg : DesirableIP A w h g)
    (hmin : ∀ y,DesirableIP A w h y→(∑ i,signed h g i)≤∑ i,signed h y i) :
    Graver A g := by
  have hg' := (desirableIP_equiv A w h g).mp hg
  apply min_desirable_graver A w h g hg'
  intro y hy
  have hh := hmin y ((desirableIP_equiv A w h y).mpr hy)
  rw [← norm1_signed hg'.2.1,← norm1_signed hy.2.1] at hh
  exact_mod_cast hh

theorem support_nonempty {n : ℕ} {g : Vec n} (hg : g≠0) : (support g).Nonempty := by
  by_contra! h
  apply hg
  funext i
  by_contra he
  have hm : i∈support g := Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩
  rw [h] at hm
  simp at hm

def minRatio {n : ℕ} (h g : Vec n) (hg : g≠0) : ℕ :=
  (Finset.image (fun i => (h i).natAbs/(g i).natAbs) (support g)).min'
    ((support_nonempty hg).image _)

theorem minRatio_le {n : ℕ} (h g : Vec n) (hg : g≠0) {i : Fin n} (hi : i∈support g) :
    minRatio h g hg≤(h i).natAbs/(g i).natAbs := by
  unfold minRatio
  exact Finset.min'_le _ _ (Finset.mem_image.mpr ⟨i,hi,rfl⟩)

theorem minRatio_attain {n : ℕ} (h g : Vec n) (hg : g≠0) :
    ∃ i∈support g,minRatio h g hg=(h i).natAbs/(g i).natAbs := by
  unfold minRatio
  have hmem := Finset.min'_mem (Finset.image (fun i : Fin n => (h i).natAbs/(g i).natAbs) (support g)) ((support_nonempty hg).image _)
  obtain ⟨i,hi,he⟩ := Finset.mem_image.mp hmem
  exact ⟨i,hi,he.symm⟩

theorem minRatio_pos {n : ℕ} {h g : Vec n} (hc : conformal h g) (hg : g≠0) :
    0<minRatio h g hg := by
  obtain ⟨i,hi,he⟩ := minRatio_attain h g hg
  rw [he]
  have habs : (g i).natAbs≤(h i).natAbs := by
    have hp := hc i
    omega
  exact Nat.div_pos habs (Int.natAbs_pos.mpr ((Finset.mem_filter.mp hi).2))

theorem minRatio_scale_conformal {n : ℕ} {h g : Vec n} (hc : conformal h g) (hg : g≠0) :
    conformal h ((minRatio h g hg:ℤ) • g) := by
  intro i
  let k := minRatio h g hg
  by_cases hi : g i=0
  · change (0≤(k:ℤ)*g i ∧ (k:ℤ)*g i≤h i) ∨ (h i≤(k:ℤ)*g i ∧ (k:ℤ)*g i≤0)
    rw [hi,mul_zero]
    omega
  · have hm : i∈support g := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hi⟩
    have hk := minRatio_le h g hg hm
    have hmul := (Nat.le_div_iff_mul_le (Int.natAbs_pos.mpr hi)).mp hk
    have hmul' : (k:ℤ)*(g i).natAbs≤(h i).natAbs := by exact_mod_cast hmul
    have hp := hc i
    change (0≤(k:ℤ)*g i ∧ (k:ℤ)*g i≤h i) ∨ (h i≤(k:ℤ)*g i ∧ (k:ℤ)*g i≤0)
    rcases hp with ⟨h0,h1⟩|⟨h1,h0⟩
    · left
      refine ⟨mul_nonneg (by positivity) h0,?_⟩
      rw [Int.natAbs_of_nonneg h0,Int.natAbs_of_nonneg (le_trans h0 h1)] at hmul'
      exact hmul'
    · right
      refine ⟨?_,mul_nonpos_of_nonneg_of_nonpos (by positivity) h0⟩
      have he1 : ((g i).natAbs:ℤ)= -g i := by rw [Int.natCast_natAbs,abs_of_nonpos h0]
      have he2 : ((h i).natAbs:ℤ)= -h i := by rw [Int.natCast_natAbs,abs_of_nonpos (le_trans h1 h0)]
      rw [he1,he2] at hmul'
      linarith

theorem minRatio_half {n : ℕ} {h g : Vec n} (hc : conformal h g) (hg : g≠0) :
    (1/2:ℚ)≤(minRatio h g hg:ℚ)*R h g := by
  obtain ⟨i,hi,he⟩ := minRatio_attain h g hg
  have hgi : g i≠0 := (Finset.mem_filter.mp hi).2
  have hhi : h i≠0 := fun hz => hgi (conformal_zero hc hz)
  have hmem : i∈support h := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hhi⟩
  let k := minRatio h g hg
  have hk : 0<k := minRatio_pos hc hg
  have hlt : (h i).natAbs<(g i).natAbs*(k+1) := by
    change (h i).natAbs<(g i).natAbs*(minRatio h g hg+1)
    rw [he]
    exact Nat.lt_mul_div_succ _ (Int.natAbs_pos.mpr hgi)
  have hle : (h i).natAbs≤2*(k*(g i).natAbs) := by
    have hh : k+1≤2*k := by omega
    have hm := Nat.mul_le_mul_left (g i).natAbs hh
    nlinarith
  have hterm : (1/2:ℚ)≤(k:ℚ)*((signed h g i:ℚ)/(h i).natAbs) := by
    have hpos : (0:ℚ)<(h i).natAbs := by exact_mod_cast Int.natAbs_pos.mpr hhi
    have hs : (signed h g i:ℚ)=((g i).natAbs:ℚ) := by rw [(conformal_signed hc i).1]; exact Int.cast_natCast _
    rw [hs,← mul_div_assoc]
    apply (le_div_iff₀ hpos).mpr
    have hh : ((h i).natAbs:ℚ)≤2*((k:ℚ)*((g i).natAbs:ℚ)) := by exact_mod_cast hle
    linarith
  have hR : (signed h g i:ℚ)/(h i).natAbs≤R h g :=
    Finset.single_le_sum (f:=fun j => (signed h g j:ℚ)/(h j).natAbs)
      (fun j _ => div_nonneg (by exact_mod_cast (conformal_signed hc j).2.1) (by positivity)) hmem
  exact hterm.trans (mul_le_mul_of_nonneg_left hR (by positivity))

theorem feasible_conformal_step {m n : ℕ} {A : Mat m n} {b : Vec m} {l u x xstar y : Vec n}
    (hx : feasible A b l u x) (hxstar : feasible A b l u xstar) (hy : Kernel A y)
    (hc : conformal (xstar-x) y) : feasible A b l u (x+y) := by
  refine ⟨?_,?_⟩
  · rw [mulVec_add,hx.1,hy,add_zero]
  · intro i
    have h1 := hx.2 i
    have h2 := hxstar.2 i
    have h3 := hc i
    change (0≤y i ∧ y i≤xstar i-x i) ∨ (xstar i-x i≤y i ∧ y i≤0) at h3
    change l i≤x i+y i ∧ x i+y i≤u i
    omega

def budget {n : ℕ} (l u x g : Vec n) : Vec n :=
  fun i => if 0<g i then u i-x i else if g i<0 then x i-l i else 0

theorem budget_nonneg {m n : ℕ} {A : Mat m n} {b : Vec m} {l u x : Vec n}
    (hx : feasible A b l u x) (g : Vec n) :
    ∀ i,0≤budget l u x g i := by
  intro i
  have hh := hx.2 i
  unfold budget
  split <;> omega

theorem step_feasible_iff {m n : ℕ} {A : Mat m n} {b : Vec m} {l u x g : Vec n}
    (hx : feasible A b l u x) (hg : Kernel A g) (k : ℕ) :
    feasible A b l u (x+(k:ℤ) • g) ↔
      conformal (budget l u x g) (fun i => (k:ℤ)*(g i).natAbs) := by
  constructor
  · intro hy i
    have hbound := hy.2 i
    have hxx := hx.2 i
    change l i≤x i+(k:ℤ)*g i ∧ x i+(k:ℤ)*g i≤u i at hbound
    dsimp only
    unfold budget
    by_cases hpos : 0<g i
    · rw [if_pos hpos,Int.natAbs_of_nonneg hpos.le]
      exact Or.inl ⟨mul_nonneg (by positivity) hpos.le,by linarith⟩
    · rw [if_neg hpos]
      by_cases hneg : g i<0
      · rw [if_pos hneg,Int.natCast_natAbs,abs_of_neg hneg]
        exact Or.inl ⟨mul_nonneg (by positivity) (by linarith),by linarith⟩
      · have he : g i=0 := by omega
        simp [hneg,he]
  · intro hc
    refine ⟨?_,?_⟩
    · rw [mulVec_add,mulVec_smul,hx.1,hg,smul_zero,add_zero]
    · intro i
      have hxx := hx.2 i
      have hh := hc i
      change l i≤x i+(k:ℤ)*g i ∧ x i+(k:ℤ)*g i≤u i
      dsimp only at hh
      unfold budget at hh
      by_cases hpos : 0<g i
      · rw [if_pos hpos,Int.natAbs_of_nonneg hpos.le] at hh
        have he := mul_nonneg (show (0:ℤ)≤k by positivity) hpos.le
        rcases hh with hh|hh <;> constructor <;> linarith
      · rw [if_neg hpos] at hh
        by_cases hneg : g i<0
        · rw [if_pos hneg,Int.natCast_natAbs,abs_of_neg hneg] at hh
          have he := mul_nonpos_of_nonneg_of_nonpos (show (0:ℤ)≤k by positivity) hneg.le
          rcases hh with hh|hh <;> constructor <;> linarith
        · have he : g i=0 := by omega
          simpa [he] using hxx

def maxStep {n : ℕ} (l u x g : Vec n) (hg : g≠0) : ℕ := minRatio (budget l u x g) g hg

theorem maxStep_spec {m n : ℕ} {A : Mat m n} {b : Vec m} {l u x g : Vec n}
    (hx : feasible A b l u x) (hg : Kernel A g) (hne : g≠0) :
    ∀ k : ℕ,feasible A b l u (x+(k:ℤ) • g) ↔ k≤maxStep l u x g hne := by
  intro k
  rw [step_feasible_iff hx hg]
  constructor
  · intro hc
    obtain ⟨i,hi,he⟩ := minRatio_attain (budget l u x g) g hne
    unfold maxStep
    rw [he]
    have hnon := budget_nonneg hx g i
    have hh := hc i
    dsimp only at hh
    have hp : 0<(g i).natAbs := Int.natAbs_pos.mpr ((Finset.mem_filter.mp hi).2)
    have hle : (k:ℤ)*(g i).natAbs≤(budget l u x g i).natAbs := by
      rw [Int.natAbs_of_nonneg hnon]
      rcases hh with hh|hh <;> omega
    exact (Nat.le_div_iff_mul_le hp).mpr (by exact_mod_cast hle)
  · intro hk i
    have hnon := budget_nonneg hx g i
    by_cases he : g i=0
    · simp [he,hnon]
    · have hi : i∈support g := Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩
      have hm := minRatio_le (budget l u x g) g hne hi
      have hk' := hk.trans hm
      have hmul := (Nat.le_div_iff_mul_le (Int.natAbs_pos.mpr he)).mp hk'
      have hmul' : (k:ℤ)*(g i).natAbs≤(budget l u x g i).natAbs := by exact_mod_cast hmul
      rw [Int.natAbs_of_nonneg hnon] at hmul'
      exact Or.inl ⟨mul_nonneg (by positivity) (by positivity),hmul'⟩

def gap {n : ℕ} (w xstar x : Vec n) : ℤ := dot w xstar-dot w x

def MaximalGraverStep {m n : ℕ} (A : Mat m n) (b : Vec m) (l u w x y : Vec n) : Prop :=
  ∃ g : Vec n,∃ k : ℕ,Graver A g ∧ 0<k ∧ y=x+(k:ℤ) • g ∧
    feasible A b l u y ∧ (∀ k' : ℕ,feasible A b l u (x+(k':ℤ) • g)→k'≤k) ∧ dot w x<dot w y

theorem gap_nonnegative {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar x : Vec n}
    (hstar : Optimal A b l u w xstar) (hx : feasible A b l u x) : 0≤gap w xstar x :=
  sub_nonneg.mpr (hstar.2 x hx)

theorem gap_pos_diff {n : ℕ} {w xstar x : Vec n} (hg : 0<gap w xstar x) :
    xstar-x≠0 := by
  intro he
  have hh : dot w (xstar-x)=0 := by rw [he]; simp [dot]
  rw [dot_sub] at hh
  exact hg.ne' hh

theorem dot_positive_desirable {m n : ℕ} {A : Mat m n} {w h g : Vec n}
    (hg : Desirable A w h g) (hG : 0<dot w h) : 0<dot w g := by
  have hR := R_pos hg.2.1 hg.2.2.1
  have hG' : (0:ℚ)<dot w h := by exact_mod_cast hG
  have hpos : (0:ℚ)<(dot w h:ℚ)*R h g := mul_pos hG' hR
  have hle := hg.2.2.2
  have hq : (0:ℚ)≤(support h).card := by positivity
  have hh : (0:ℚ)<dot w g := by
    by_contra! hh
    have hn := mul_nonpos_of_nonneg_of_nonpos hq hh
    linarith
  exact_mod_cast hh

theorem augmentation_from_oracle {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar x g : Vec n}
    (hstar : Optimal A b l u w xstar) (hx : feasible A b l u x) (hG : 0<gap w xstar x)
    (hg : DesirableIP A w (xstar-x) g)
    (hmin : ∀ y,DesirableIP A w (xstar-x) y→(∑ i,signed (xstar-x) g i)≤∑ i,signed (xstar-x) y i) :
    ∃ y,MaximalGraverStep A b l u w x y ∧ 0≤gap w xstar y ∧
      (2*(n:ℤ))*gap w xstar y≤(2*(n:ℤ)-1)*gap w xstar x := by
  let h := xstar-x
  have hg' := (desirableIP_equiv A w h g).mp hg
  have hGraver := IP_argmin_is_Graver A w h g hg hmin
  have hne := hg'.2.2.1
  let k0 := minRatio h g hne
  let k := maxStep l u x g hne
  let y := x+(k:ℤ) • g
  have hk0 : 0<k0 := minRatio_pos hg'.2.1 hne
  have hker : Kernel A ((k0:ℤ) • g) := by unfold Kernel; rw [mulVec_smul,hg'.1,smul_zero]
  have hfeas0 := feasible_conformal_step hx hstar.1 hker (minRatio_scale_conformal hg'.2.1 hne)
  have hkk : k0≤k := (maxStep_spec hx hg'.1 hne k0).mp hfeas0
  have hk : 0<k := lt_of_lt_of_le hk0 hkk
  have hy : feasible A b l u y := (maxStep_spec hx hg'.1 hne k).mpr le_rfl
  have hG' : 0<dot w h := by unfold h gap at *; rw [dot_sub]; exact hG
  have hpos := dot_positive_desirable hg' hG'
  have hgain : dot w y-dot w x=(k:ℤ)*dot w g := by unfold y; rw [dot_add,dot_smul]; ring
  have hgainpos : 0<dot w y-dot w x := by rw [hgain]; exact mul_pos (by exact_mod_cast hk) hpos
  have hgap : gap w xstar y=gap w xstar x-(k:ℤ)*dot w g := by unfold gap at *; linarith
  have hR := minRatio_half hg'.2.1 hne
  have hRn := R_nonneg hg'.2.1
  have hkk' : (k0:ℚ)≤k := by exact_mod_cast hkk
  have hR' : (1/2:ℚ)≤(k:ℚ)*R h g := hR.trans (mul_le_mul_of_nonneg_right hkk' hRn)
  have hGq : (0:ℚ)<dot w h := by exact_mod_cast hG'
  have hden := hg'.2.2.2
  have hq : (support h).card≤n := by simpa using Finset.card_le_univ (support h)
  have hq' : ((support h).card:ℚ)≤n := by exact_mod_cast hq
  have hgainq : (0:ℚ)<(k:ℚ)*(dot w g:ℚ) := mul_pos (by exact_mod_cast hk) (by exact_mod_cast hpos)
  have hmult := mul_le_mul_of_nonneg_left hden (by positivity : (0:ℚ)≤k)
  have hmult2 := mul_le_mul_of_nonneg_left hR' hGq.le
  have hmult3 := mul_le_mul_of_nonneg_right hq' hgainq.le
  have hprogress : (dot w h:ℚ)≤2*(n:ℚ)*((k:ℚ)*(dot w g:ℚ)) := by nlinarith
  have hprogress' : dot w h≤2*(n:ℤ)*((k:ℤ)*dot w g) := by exact_mod_cast hprogress
  have hGgap : dot w h=gap w xstar x := by unfold h gap; rw [dot_sub]
  rw [hGgap] at hprogress'
  refine ⟨y,⟨g,k,hGraver,hk,rfl,hy,fun k' h => (maxStep_spec hx hg'.1 hne k').mp h,by omega⟩,
    gap_nonnegative hstar hy,?_⟩
  rw [hgap]
  nlinarith

theorem augmentation_exists {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar x : Vec n}
    (hstar : Optimal A b l u w xstar) (hx : feasible A b l u x) (hG : 0<gap w xstar x) :
    ∃ y,MaximalGraverStep A b l u w x y ∧ 0≤gap w xstar y ∧
      (2*(n:ℤ))*gap w xstar y≤(2*(n:ℤ)-1)*gap w xstar x := by
  have hker : Kernel A (xstar-x) := by unfold Kernel; rw [mulVec_sub,hstar.1.1,hx.1,sub_self]
  obtain ⟨g,hg,hmin⟩ := exists_min_desirable A w (xstar-x) hker (gap_pos_diff hG)
  apply augmentation_from_oracle hstar hx hG ((desirableIP_equiv A w _ g).mpr hg)
  intro y hy
  have hh := (desirableIP_equiv A w _ y).mp hy
  rw [← norm1_signed hg.2.1,← norm1_signed hh.2.1]
  exact_mod_cast hmin y hh

def next {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar : Vec n}
    (hs : Optimal A b l u w xstar) (x : {x : Vec n // feasible A b l u x}) :
    {x : Vec n // feasible A b l u x} := if hg : 0 < gap w xstar x.val then
    ⟨Classical.choose (augmentation_exists hs x.property hg),
      (Classical.choose_spec (augmentation_exists hs x.property hg)).1.elim
        (fun _ hg' => hg'.elim (fun _ hk => hk.2.2.2.1))⟩ else x

theorem next_laws {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar : Vec n}
    (hs : Optimal A b l u w xstar) (x : {x : Vec n // feasible A b l u x}) :
    (0 < gap w xstar x.val → MaximalGraverStep A b l u w x.val (next hs x).val) ∧
    (2*(n:ℤ))*gap w xstar (next hs x).val + gap w xstar x.val ≤
    (2*(n:ℤ))*gap w xstar x.val := by
  unfold next
  split
  · rename_i hg
    have hh := Classical.choose_spec (augmentation_exists hs x.property hg)
    exact ⟨fun _ => hh.1,by dsimp; nlinarith [hh.2.2]⟩
  · rename_i hg
    have he : gap w xstar x.val=0 := le_antisymm (le_of_not_gt hg) (gap_nonnegative hs x.property)
    simp [he]

def walk {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar : Vec n}
    (hs : Optimal A b l u w xstar) (x : {x : Vec n // feasible A b l u x}) :
    ℕ → {x : Vec n // feasible A b l u x}
  | 0 => x
  | t+1 => next hs (walk hs x t)

theorem walk_step {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar : Vec n}
    (hs : Optimal A b l u w xstar) (x : {x : Vec n // feasible A b l u x}) (t : ℕ)
    (h : 0 < gap w xstar (walk hs x t).val) :
    MaximalGraverStep A b l u w (walk hs x t).val (walk hs x (t+1)).val :=
  (next_laws hs (walk hs x t)).1 h

theorem finite_halving (a : ℕ) (ha : 0<a) (G : ℕ→ℕ)
    (hG : ∀ t, a*G (t+1)+G t≤a*G t) :
    ∀ r, 2^r * G (a*r) ≤ G 0 := by
  have hm : ∀ t, G (t+1)≤ G t := by
    intro t
    exact Nat.le_of_mul_le_mul_left (by have := hG t; omega) ha
  have hblock : ∀ s q, a*G (s+q)+q*G (s+q)≤a*G s := by
    intro s q
    induction q with
    | zero => simp
    | succ q ih =>
      have hh := hG (s+q)
      have hq := Nat.mul_le_mul_left q (hm (s+q))
      have hg := hm (s+q)
      rw [Nat.succ_mul, ← Nat.add_assoc]
      simp only [Nat.add_assoc] at hh hq hg ⊢
      omega
  have hhalf : ∀ s, 2*G (s+a)≤G s := by
    intro s
    have hh := hblock s a
    apply Nat.le_of_mul_le_mul_left _ ha
    rw [Nat.mul_left_comm, two_mul]
    omega
  intro r
  induction r with
  | zero => simp
  | succ r ih =>
    have hh := Nat.mul_le_mul_left (2^r) (hhalf (a*r))
    rw [pow_succ, Nat.mul_succ a, Nat.mul_assoc]
    exact hh.trans ih

theorem finite_walk_to_optimum {m n : ℕ} {A : Mat m n} {b : Vec m} {l u w xstar : Vec n}
    (hs : Optimal A b l u w xstar) (x : {x : Vec n // feasible A b l u x})
    (hn : 0<n) (k : ℕ) (hk : (gap w xstar x.val).toNat < 2^k) :
    Optimal A b l u w (walk hs x (2*n*k)).val := by
  let G := fun t => (gap w xstar (walk hs x t).val).toNat
  have hnon : ∀ t, 0 ≤ gap w xstar (walk hs x t).val :=
    fun t => gap_nonnegative hs (walk hs x t).property
  have hG : ∀ t, (2*n)*G (t+1)+G t≤(2*n)*G t := by
    intro t
    have hh := (next_laws hs (walk hs x t)).2
    change 2*(n:ℤ)*gap w xstar (walk hs x (t+1)).val + gap w xstar (walk hs x t).val ≤
      2*(n:ℤ)*gap w xstar (walk hs x t).val at hh
    have he : ∀ t, (G t:ℤ) = gap w xstar (walk hs x t).val :=
      fun t => Int.toNat_of_nonneg (hnon t)
    exact_mod_cast (show (2*(n:ℤ))*(G (t+1):ℤ)+(G t:ℤ)≤(2*(n:ℤ))*(G t:ℤ) by simpa only [he] using hh)
  have hh := finite_halving (2*n) (by omega) G hG k
  have hg0 : G 0 = (gap w xstar x.val).toNat := rfl
  have hz : G (2*n*k)=0 := by
    by_contra! hz
    have hh' := Nat.mul_le_mul_left (2^k) (show 1≤G (2*n*k) by omega)
    rw [mul_one] at hh'
    omega
  have he : gap w xstar (walk hs x (2*n*k)).val = 0 := by
    have he' := Int.toNat_of_nonneg (hnon (2*n*k))
    change (G (2*n*k):ℤ) = _ at he'
    rw [hz] at he'
    omega
  refine ⟨(walk hs x (2*n*k)).property,fun y hy => ?_⟩
  have hh := hs.2 y hy
  unfold gap at he
  omega

/-- Same-matrix bounded oracle: coordinate branching implements nonzero,
and an ordinary objective over A's original kernel tests the density row.
Arbitrary additional coordinate box limits can encode a lexicographic search. -/
theorem same_matrix_branch {m n : ℕ} (A : Mat m n) (w h l u : Vec n) :
    (∃ y,DesirableIP A w h y ∧ ∀ i, l i ≤ y i ∧ y i ≤ u i) ↔
    ∃ j : Fin n,∃ y, Kernel A y ∧ (∀ i,0≤signed h y i ∧ signed h y i≤(h i).natAbs) ∧
      (∀ i,l i≤y i ∧ y i≤u i) ∧ 1≤signed h y j ∧ 0≤dot (rowDensity w h) y := by
  constructor
  · rintro ⟨y,⟨hk,hb,hn,hd⟩,hbox⟩
    have hpos : ∃ j, 1≤signed h y j := by
      by_contra! hh
      have hzero : ∀ i,signed h y i=0 := fun i => by have := (hb i).1; have := hh i; omega
      simp [hzero] at hn
    obtain ⟨j,hj⟩ := hpos
    exact ⟨j,y,hk,hb,hbox,hj,hd⟩
  · rintro ⟨j,y,hk,hb,hbox,hj,hd⟩
    have hh : signed h y j≤∑ i,signed h y i :=
      Finset.single_le_sum (f:=signed h y) (fun i _ => (hb i).1) (Finset.mem_univ j)
    exact ⟨y,⟨hk,hb,hj.trans hh,hd⟩,hbox⟩

theorem coordinate_minimal_desirable_graver {m n : ℕ} (A : Mat m n) (w h g : Vec n)
    (hg : DesirableIP A w h g)
    (hmin : ∀ y,DesirableIP A w h y → (∀ i,signed h y i≤signed h g i) → y=g) :
    Graver A g := by
  have hg' := (desirableIP_equiv A w h g).mp hg
  refine ⟨hg'.1,hg'.2.2.1,fun f hf hfg hfn => ?_⟩
  by_contra! hne
  have hsplit := desirable_split A w h g f hg' hf hfg hfn hne
  rcases hsplit with hfd|hgd
  · have hle : ∀ i,signed h f i≤signed h g i := by
      intro i
      have hh := hfg i
      have hhh := hg'.2.1 i
      unfold signed sigma
      split <;> omega
    exact hne (hmin f ((desirableIP_equiv A w h f).mpr hfd) hle)
  · have hle : ∀ i,signed h (g-f) i≤signed h g i := by
      intro i
      have hh := hfg i
      have hhh := hg'.2.1 i
      unfold signed sigma
      change (if h i<0 then -1 else 1)*(g i-f i)≤_
      split <;> omega
    have he := hmin (g-f) ((desirableIP_equiv A w h (g-f)).mpr hgd) hle
    apply hfn
    funext i
    have hh := congrFun he i
    change g i-f i=g i at hh
    change f i=0
    omega

end
end OnnGraver



#print axioms OnnGraver.dot_add
#print axioms OnnGraver.dot_sub
#print axioms OnnGraver.dot_smul
#print axioms OnnGraver.mulVec_add
#print axioms OnnGraver.mulVec_sub
#print axioms OnnGraver.mulVec_smul
#print axioms OnnGraver.kernel_sub
#print axioms OnnGraver.conformal_refl
#print axioms OnnGraver.conformal_split
#print axioms OnnGraver.conformal_signed
#print axioms OnnGraver.signed_conformal
#print axioms OnnGraver.norm1_split
#print axioms OnnGraver.norm1_pos
#print axioms OnnGraver.conformal_zero
#print axioms OnnGraver.R_add
#print axioms OnnGraver.R_sub
#print axioms OnnGraver.R_self
#print axioms OnnGraver.R_nonneg
#print axioms OnnGraver.R_pos
#print axioms OnnGraver.desirable_h
#print axioms OnnGraver.desirable_split
#print axioms OnnGraver.min_desirable_graver
#print axioms OnnGraver.exists_min_desirable
#print axioms OnnGraver.D_pos
#print axioms OnnGraver.d_mul
#print axioms OnnGraver.scaled_R
#print axioms OnnGraver.density_row_equiv
#print axioms OnnGraver.norm1_signed
#print axioms OnnGraver.desirableIP_equiv
#print axioms OnnGraver.IP_argmin_is_Graver
#print axioms OnnGraver.support_nonempty
#print axioms OnnGraver.minRatio_le
#print axioms OnnGraver.minRatio_attain
#print axioms OnnGraver.minRatio_pos
#print axioms OnnGraver.minRatio_scale_conformal
#print axioms OnnGraver.minRatio_half
#print axioms OnnGraver.feasible_conformal_step
#print axioms OnnGraver.budget_nonneg
#print axioms OnnGraver.step_feasible_iff
#print axioms OnnGraver.maxStep_spec
#print axioms OnnGraver.gap_nonnegative
#print axioms OnnGraver.gap_pos_diff
#print axioms OnnGraver.dot_positive_desirable
#print axioms OnnGraver.augmentation_from_oracle
#print axioms OnnGraver.augmentation_exists
#print axioms OnnGraver.next_laws
#print axioms OnnGraver.walk_step
#print axioms OnnGraver.finite_halving
#print axioms OnnGraver.finite_walk_to_optimum
#print axioms OnnGraver.same_matrix_branch
#print axioms OnnGraver.coordinate_minimal_desirable_graver
