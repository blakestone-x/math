import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic

open scoped BigOperators
namespace Weber

abbrev Vec (n : ℕ) := Fin n → ℝ
abbrev Mat (n : ℕ) := Fin n → Fin n → ℝ

def wedge {n : ℕ} (p g : Vec n) : Mat n :=
  fun i j => p i * g j - g i * p j

def skew {n : ℕ} (K : Mat n) : Prop :=
  ∀ i j, K i j = -K j i

def plucker {n : ℕ} (K : Mat n) : Prop :=
  ∀ i j k l, K i j * K k l - K i k * K j l + K i l * K j k = 0

theorem wedge_skew {n : ℕ} (p g : Vec n) : skew (wedge p g) := by
  intro i j
  unfold wedge
  ring

theorem wedge_plucker {n : ℕ} (p g : Vec n) : plucker (wedge p g) := by
  intro i j k l
  unfold wedge
  ring

theorem skew_diag {n : ℕ} (K : Mat n) (h : skew K) (i : Fin n) : K i i = 0 := by
  have := h i i
  linarith

def pivotP {n : ℕ} (K : Mat n) (a : Fin n) : Vec n := fun i => K i a
noncomputable def pivotG {n : ℕ} (K : Mat n) (a b : Fin n) : Vec n := fun i => K i b / K a b

theorem pivot_wedge {n : ℕ} (K : Mat n) (a b : Fin n) (hab : K a b ≠ 0)
    (hp : plucker K) :
    wedge (pivotP K a) (pivotG K a b) = K := by
  funext i j
  unfold wedge pivotP pivotG
  field_simp
  have h := hp i j a b
  linear_combination -h

def plane {n : ℕ} (P G x : Vec n) : Prop :=
  ∃ r s : ℝ, ∀ i, x i = r * P i + s * G i

theorem pivot_plane_of_wedge {n : ℕ} (p g : Vec n) (K : Mat n)
    (hK : wedge p g = K) (a b : Fin n) (hab : K a b ≠ 0) :
    plane (pivotP K a) (pivotG K a b) p ∧
    plane (pivotP K a) (pivotG K a b) g := by
  have h i j : K i j = p i * g j - g i * p j := by
    rw [← hK]
    rfl
  constructor
  · refine ⟨-(p b / K a b), p a, ?_⟩
    intro i
    unfold pivotP pivotG
    field_simp
    rw [h i a, h i b, h a b]
    ring
  · refine ⟨-(g b / K a b), g a, ?_⟩
    intro i
    unfold pivotP pivotG
    field_simp
    rw [h i a, h i b, h a b]
    ring

theorem plane_wedge {n : ℕ} (P G p g : Vec n)
    (hp : plane P G p) (hg : plane P G g) :
    ∃ t : ℝ, ∀ i j, wedge p g i j = t * wedge P G i j := by
  obtain ⟨r,s,hr⟩ := hp
  obtain ⟨c,d,hc⟩ := hg
  refine ⟨r*d-s*c, ?_⟩
  intro i j
  unfold wedge
  rw [hr i, hr j, hc i, hc j]
  ring

def integrable {n : ℕ} (p g : Vec n) : Prop :=
  ∀ i j : Fin n, j.val = i.val + 1 →
    ((n : ℝ) - 1 - i.val) * p i = (j.val : ℝ) * g j

def gradient {n : ℕ} (f : ℕ → ℝ) (p g : Vec n) : Prop :=
  (∀ i : Fin n, p i = ((i.val : ℝ)+1) * f (i.val+1)) ∧
  (∀ i : Fin n, g i = ((n : ℝ)-i.val) * f i.val)

theorem gradient_integrable {n : ℕ} (f : ℕ → ℝ) (p g : Vec n)
    (h : gradient f p g) : integrable p g := by
  intro i j hij
  rw [h.1 i, h.2 j, hij, Nat.cast_add, Nat.cast_one]
  ring

noncomputable def reconstruct {n : ℕ} (p g : Vec n) (i : ℕ) : ℝ :=
  if _h0 : i = 0 then
    if hn : 0 < n then g ⟨0, hn⟩ / n else 0
  else if hi : i - 1 < n then p ⟨i-1,hi⟩ / i else 0

theorem reconstructed_gradient {n : ℕ} (p g : Vec n) (hn : 0 < n)
    (h : integrable p g) : gradient (reconstruct p g) p g := by
  constructor
  · intro i
    unfold reconstruct
    simp only [Nat.add_one_ne_zero, dite_false, Nat.add_sub_cancel, i.isLt, dite_true, Fin.eta, Nat.cast_add, Nat.cast_one]
    have hpos : 0 < (i.val : ℝ)+1 := by positivity
    field_simp
  · intro i
    by_cases hz : i.val = 0
    · unfold reconstruct
      simp only [hz, dite_true, hn, Nat.cast_zero, sub_zero]
      have hi : (⟨0,hn⟩ : Fin n) = i := Fin.ext hz.symm
      rw [hi]
      have hnr : (n : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt hn)
      field_simp
    · have hi : i.val - 1 < n := by omega
      let j : Fin n := ⟨i.val-1,hi⟩
      have he : i.val = j.val + 1 := by dsimp [j]; omega
      have hh := h j i he
      unfold reconstruct
      simp only [hz, dite_false, hi, dite_true]
      have hir : (i.val : ℝ) ≠ 0 := by exact_mod_cast hz
      have hc : (i.val : ℝ) = (j.val : ℝ)+1 := by exact_mod_cast he
      change g i = ((n : ℝ) - i.val) * (p j / i.val)
      field_simp
      rw [hc] at hh ⊢
      linear_combination -hh

noncomputable def oriented {n : ℕ} (K : Mat n) (p g : Vec n) (a b : Fin n) : ℝ :=
  wedge p g a b / K a b

theorem integrable_add_scale {n : ℕ} (p g u v : Vec n) (t : ℝ)
    (h : integrable p g) (h' : integrable u v) :
    integrable (fun i => p i + t*u i) (fun i => g i+t*v i) := by
  intro i j hij
  have h1 := h i j hij
  have h2 := h' i j hij
  linear_combination h1 + t*h2

theorem plane_add_scale {n : ℕ} (P G p u : Vec n) (t : ℝ)
    (h : plane P G p) (h' : plane P G u) :
    plane P G (fun i => p i+t*u i) := by
  obtain ⟨a,b,ha⟩ := h
  obtain ⟨c,d,hc⟩ := h'
  refine ⟨a+t*c,b+t*d,fun i => ?_⟩
  change p i+t*u i = _
  rw [ha i,hc i]
  ring

theorem integrable_scale {n : ℕ} (p g : Vec n) (t : ℝ) (h : integrable p g) :
    integrable (fun i => t*p i) (fun i => t*g i) := by
  intro i j hij
  linear_combination t * h i j hij

theorem oriented_wedge {n : ℕ} (K : Mat n) (a b : Fin n)
    (hab : K a b ≠ 0) (hp : plucker K) (p g : Vec n)
    (h1 : plane (pivotP K a) (pivotG K a b) p)
    (h2 : plane (pivotP K a) (pivotG K a b) g) :
    ∀ i j, wedge p g i j = oriented K p g a b * K i j := by
  obtain ⟨t,ht⟩ := plane_wedge _ _ _ _ h1 h2
  have hw := pivot_wedge K a b hab hp
  rw [hw] at ht
  have ho : oriented K p g a b = t := by
    unfold oriented
    rw [ht a b]
    field_simp
  rw [ho]
  exact ht

theorem oriented_perturb {n : ℕ} (K : Mat n) (p g u v : Vec n)
    (a b l : Fin n) (ho : 0 < oriented K p g a b) (hl : u l ≠ 0) :
    ∃ t : ℝ, 0 < oriented K (fun i => p i+t*u i) (fun i => g i+t*v i) a b ∧
      p l+t*u l ≠ 0 := by
  by_cases hz : p l = 0
  · let f : ℝ → ℝ := fun t => oriented K (fun i => p i+t*u i) (fun i => g i+t*v i) a b
    have hc : Continuous f := by
      unfold f oriented wedge
      fun_prop
    have h0 : f 0 = oriented K p g a b := by simp [f,oriented,wedge]
    have he : ∀ᶠ t in nhds (0 : ℝ), 0 < f t := (isOpen_Ioi.preimage hc).mem_nhds (show f 0 ∈ Set.Ioi 0 from by rw [Set.mem_Ioi,h0]; exact ho)
    obtain ⟨δ,hδ,h⟩ := Metric.eventually_nhds_iff.mp he
    refine ⟨δ/2, ?_, ?_⟩
    · apply h
      rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
      linarith
    · rw [hz, zero_add]
      exact mul_ne_zero (by positivity) hl
  · exact ⟨0, by simpa [oriented,wedge] using ho, by simpa using hz⟩

-- Exact degree-n coefficient chart; leading coefficient equals p_{n-1}/n.
theorem gradient_leading {n : ℕ} (f : ℕ → ℝ) (p g : Vec n)
    (hn : 0<n) (h : gradient f p g) :
    p ⟨n-1,by omega⟩ ≠ 0 ↔ f n ≠ 0 := by
  rw [h.1]
  simp only
  have hh : n-1+1=n := by omega
  rw [hh]
  have hc : (↑(n-1) : ℝ)+1 ≠ 0 := by positivity
  exact mul_ne_zero_iff_left hc

-- Actual reconstruction criterion with explicit pivot plane and two separate witnesses.
theorem reconstruction_iff {n : ℕ} (K : Mat n) (a b : Fin n)
    (hn : 0<n) (hab : K a b ≠ 0) :
    (∃ f : ℕ → ℝ, f n ≠ 0 ∧ ∃ p g : Vec n, gradient f p g ∧ wedge p g = K) ↔
    (skew K ∧ plucker K ∧
    (∃ p g : Vec n, plane (pivotP K a) (pivotG K a b) p ∧
      plane (pivotP K a) (pivotG K a b) g ∧ integrable p g ∧
      p ⟨n-1,by omega⟩ ≠ 0) ∧
    (∃ p g : Vec n, plane (pivotP K a) (pivotG K a b) p ∧
      plane (pivotP K a) (pivotG K a b) g ∧ integrable p g ∧
      0 < oriented K p g a b)) := by
  constructor
  · rintro ⟨f,hf,p,g,hgrad,hK⟩
    have hp := pivot_plane_of_wedge p g K hK a b hab
    have hi := gradient_integrable f p g hgrad
    refine ⟨hK ▸ wedge_skew p g,hK ▸ wedge_plucker p g,
      ⟨p,g,hp.1,hp.2,hi,(gradient_leading f p g hn hgrad).2 hf⟩,
      ⟨p,g,hp.1,hp.2,hi,?_⟩⟩
    unfold oriented
    rw [show wedge p g a b = K a b by rw [hK], div_self hab]
    norm_num
  · rintro ⟨_,hp,⟨u,v,hu,hv,hi',hl⟩,⟨p,g,h1,h2,hi,ho⟩⟩
    obtain ⟨t,ht,ht'⟩ := oriented_perturb K p g u v a b ⟨n-1,by omega⟩ ho hl
    let P : Vec n := fun i => p i+t*u i
    let G : Vec n := fun i => g i+t*v i
    have hP : plane (pivotP K a) (pivotG K a b) P := plane_add_scale _ _ _ _ _ h1 hu
    have hG : plane (pivotP K a) (pivotG K a b) G := plane_add_scale _ _ _ _ _ h2 hv
    have hI : integrable P G := integrable_add_scale _ _ _ _ _ hi hi'
    have hw := oriented_wedge K a b hab hp P G hP hG
    let r := Real.sqrt (1 / oriented K P G a b)
    have hr : 0 < r := Real.sqrt_pos.2 (by positivity)
    have hr2 : r^2 = 1 / oriented K P G a b := Real.sq_sqrt (by positivity)
    let P' : Vec n := fun i => r*P i
    let G' : Vec n := fun i => r*G i
    let f := reconstruct P' G'
    have hg : gradient f P' G' := reconstructed_gradient P' G' hn (integrable_scale _ _ _ hI)
    refine ⟨f,(gradient_leading f P' G' hn hg).1 (mul_ne_zero (ne_of_gt hr) ht'),P',G',hg,?_⟩
    funext i j
    change r*P i*(r*G j)-r*G i*(r*P j)=K i j
    calc
      _ = r^2*wedge P G i j := by unfold wedge; ring
      _ = K i j := by rw [hr2,hw]; field_simp [ne_of_gt (show 0 < oriented K P G a b from ht)]

noncomputable def dot {n : ℕ} (p g : Vec n) : ℝ := ∑ i, p i * g i

theorem dot_symm {n : ℕ} (p g : Vec n) : dot p g = dot g p := by
  unfold dot
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem dot_add_scale {n : ℕ} (x p g : Vec n) (a b : ℝ) :
    dot x (fun i => a*p i+b*g i) = a*dot x p+b*dot x g := by
  unfold dot
  rw [Finset.mul_sum, Finset.mul_sum, ←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

noncomputable def gramScale {n : ℕ} (K : Mat n) : ℝ := (∑ i, ∑ j, K i j ^ 2) / 2

noncomputable def gramAct {n : ℕ} (K : Mat n) (x : Vec n) (i : Fin n) : ℝ :=
  ∑ j, ∑ k, K i k * K j k * x j

theorem gramScale_wedge {n : ℕ} (p g : Vec n) :
    gramScale (wedge p g) = dot p p * dot g g - (dot p g)^2 := by
  unfold gramScale wedge dot
  have h (i : Fin n) :
      (∑ j, (p i*g j-g i*p j)^2) =
        p i^2*(∑ j, g j*g j) - 2*(p i*g i)*(∑ j,p j*g j) +
        g i^2*(∑ j,p j*p j) := by
    rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum,
      ←Finset.sum_sub_distrib, ←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  simp_rw [h]
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib]
  simp_rw [mul_assoc (2:ℝ), ←Finset.mul_sum]
  rw [←Finset.sum_mul, ←Finset.sum_mul]
  have hp : (∑ i,p i^2) = ∑ i,p i*p i := Finset.sum_congr rfl (fun i _ => sq (p i))
  have hg : (∑ i,g i^2) = ∑ i,g i*g i := Finset.sum_congr rfl (fun i _ => sq (g i))
  rw [hp, ←Finset.sum_mul, hg]
  ring

theorem gramAct_wedge {n : ℕ} (p g x : Vec n) (i : Fin n) :
    gramAct (wedge p g) x i =
    (dot g g * dot p x - dot p g * dot g x) * p i +
    (dot p p * dot g x - dot p g * dot p x) * g i := by
  unfold gramAct wedge dot
  have h (j : Fin n) : (∑ k, (p i*g k-g i*p k)*(p j*g k-g j*p k)*x j) =
    (p i*p j*x j)*(∑ k,g k*g k) - (p i*g j*x j)*(∑ k,p k*g k) -
    (g i*p j*x j)*(∑ k,p k*g k) + (g i*g j*x j)*(∑ k,p k*p k) := by
    rw [Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,
      ←Finset.sum_sub_distrib,←Finset.sum_sub_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro k _
    ring
  simp_rw [h]
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_sub_distrib]
  simp_rw [←Finset.sum_mul]
  have hp : (∑ j,p i*p j*x j) = p i*(∑ j,p j*x j) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; ring
  have hg : (∑ j,p i*g j*x j) = p i*(∑ j,g j*x j) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; ring
  have hu : (∑ j,g i*p j*x j) = g i*(∑ j,p j*x j) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; ring
  have hv : (∑ j,g i*g j*x j) = g i*(∑ j,g j*x j) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; ring
  rw [hp,hg,hu,hv]
  ring

theorem gramScale_pos {n : ℕ} (K : Mat n) (a b : Fin n) (hab : K a b ≠ 0) :
    0 < gramScale K := by
  unfold gramScale
  have h1 : 0 < ∑ j, K a j ^ 2 := by
    apply Finset.sum_pos' (fun j _ => sq_nonneg _)
    exact ⟨b,Finset.mem_univ _,sq_pos_of_ne_zero hab⟩
  have h2 : 0 < ∑ i, ∑ j, K i j ^ 2 := by
    apply Finset.sum_pos' (fun i _ => Finset.sum_nonneg fun j _ => sq_nonneg _)
    exact ⟨a,Finset.mem_univ _,h1⟩
  positivity

theorem gram_plane_iff {n : ℕ} (K : Mat n) (a b : Fin n) (hab : K a b ≠ 0)
    (hp : plucker K) (x : Vec n) :
    (∀ i, gramAct K x i = gramScale K * x i) ↔
    plane (pivotP K a) (pivotG K a b) x := by
  let p := pivotP K a
  let g := pivotG K a b
  have hK : wedge p g = K := pivot_wedge K a b hab hp
  have hs := gramScale_pos K a b hab
  constructor
  · intro h
    refine ⟨(dot g g*dot p x-dot p g*dot g x)/gramScale K,
      (dot p p*dot g x-dot p g*dot p x)/gramScale K, ?_⟩
    intro i
    have h1 := h i
    conv at h1 => lhs; rw [←hK,gramAct_wedge]
    field_simp [ne_of_gt hs]
    linarith
  · rintro ⟨r,s,hr⟩ i
    have hx : x = fun i => r*p i+s*g i := funext hr
    rw [←hK,gramAct_wedge,gramScale_wedge,hx,dot_add_scale,dot_add_scale,dot_symm g p]
    ring

-- Source quadratic form pᵀKg; orientation measured by this scalar is exact.
noncomputable def quad {n : ℕ} (K : Mat n) (p g : Vec n) : ℝ :=
  ∑ i, ∑ j, p i*K i j*g j

theorem quad_orientation {n : ℕ} (K : Mat n) (a b : Fin n) (hab : K a b ≠ 0)
    (hs : skew K) (hp : plucker K) (p g : Vec n)
    (h1 : plane (pivotP K a) (pivotG K a b) p)
    (h2 : plane (pivotP K a) (pivotG K a b) g) :
    quad K p g = oriented K p g a b * gramScale K := by
  have hw := oriented_wedge K a b hab hp p g h1 h2
  have h (i j : Fin n) : K i j * (p i*g j-g i*p j) = oriented K p g a b * K i j^2 := by
    change K i j * wedge p g i j = _
    rw [hw]; ring
  have hswap : (∑ i, ∑ j, g i*K i j*p j) = -(∑ i, ∑ j, p i*K i j*g j) := by
    rw [Finset.sum_comm]
    simp_rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    rw [hs j i]
    ring
  have hsum : (∑ i, ∑ j, K i j*(p i*g j-g i*p j)) = 2*quad K p g := by
    unfold quad
    have hh (i j : Fin n) : K i j*(p i*g j-g i*p j) = p i*K i j*g j-g i*K i j*p j := by ring
    simp_rw [hh,Finset.sum_sub_distrib]
    rw [hswap]
    ring
  simp_rw [h] at hsum
  unfold gramScale
  simp_rw [←Finset.mul_sum] at hsum
  linarith

def constraints {n : ℕ} (K : Mat n) (p g : Vec n) : Prop :=
  (∀ i, gramAct K p i = gramScale K * p i) ∧
  (∀ i, gramAct K g i = gramScale K * g i) ∧ integrable p g

theorem reconstruction_projected_iff {n : ℕ} (K : Mat n) (a b : Fin n)
    (hn : 0<n) (hab : K a b ≠ 0) :
    (∃ f : ℕ → ℝ, f n ≠ 0 ∧ ∃ p g : Vec n, gradient f p g ∧ wedge p g = K) ↔
    (skew K ∧ plucker K ∧
    (∃ p g : Vec n, constraints K p g ∧ p ⟨n-1,by omega⟩ ≠ 0) ∧
    (∃ p g : Vec n, constraints K p g ∧ 0 < quad K p g)) := by
  rw [reconstruction_iff K a b hn hab]
  constructor
  · rintro ⟨hs,hp,⟨p,g,h1,h2,hi,hl⟩,⟨u,v,h3,h4,hi',ho⟩⟩
    have hplane := gram_plane_iff K a b hab hp
    refine ⟨hs,hp,⟨p,g,⟨(hplane p).2 h1,(hplane g).2 h2,hi⟩,hl⟩,
      ⟨u,v,⟨(hplane u).2 h3,(hplane v).2 h4,hi'⟩,?_⟩⟩
    rw [quad_orientation K a b hab hs hp u v h3 h4]
    exact mul_pos ho (gramScale_pos K a b hab)
  · rintro ⟨hs,hp,⟨p,g,⟨h1,h2,hi⟩,hl⟩,⟨u,v,⟨h3,h4,hi'⟩,ho⟩⟩
    have hplane := gram_plane_iff K a b hab hp
    have hu := (hplane u).1 h3
    have hv := (hplane v).1 h4
    refine ⟨hs,hp,⟨p,g,(hplane p).1 h1,(hplane g).1 h2,hi,hl⟩,
      ⟨u,v,hu,hv,hi',?_⟩⟩
    rw [quad_orientation K a b hab hs hp u v hu hv] at ho
    exact pos_of_mul_pos_left ho (le_of_lt (gramScale_pos K a b hab))

theorem zero_wedge_realizable (n : ℕ) :
    ∃ f : ℕ → ℝ, f n ≠ 0 ∧ ∃ p g : Vec n, gradient f p g ∧ wedge p g = 0 := by
  let f : ℕ → ℝ := fun i => if i=n then 1 else 0
  let p : Vec n := fun i => ((i.val : ℝ)+1) * f (i.val+1)
  refine ⟨f,by simp [f],p,0,⟨fun _ => rfl,?_⟩,?_⟩
  · intro i
    have hi : i.val ≠ n := Nat.ne_of_lt i.isLt
    simp [f, hi]
  · funext i j
    simp [wedge]

theorem exact_projected_image {n : ℕ} (K : Mat n) (hn : 0<n) :
    (∃ f : ℕ → ℝ, f n ≠ 0 ∧ ∃ p g : Vec n, gradient f p g ∧ wedge p g = K) ↔
    (K=0 ∨ (K ≠ 0 ∧ skew K ∧ plucker K ∧
    (∃ p g : Vec n, constraints K p g ∧ p ⟨n-1,by omega⟩ ≠ 0) ∧
    (∃ p g : Vec n, constraints K p g ∧ 0 < quad K p g))) := by
  by_cases hz : K=0
  · rw [hz]
    simp only [true_or, iff_true]
    exact zero_wedge_realizable n
  · have h : ∃ a b, K a b ≠ 0 := by
      by_contra! h
      apply hz
      funext i j
      exact h i j
    obtain ⟨a,b,hab⟩ := h
    simp only [hz,false_or]
    rw [show K ≠ 0 ↔ True from iff_true_intro hz, true_and]
    exact reconstruction_projected_iff K a b hn hab

-- Degree-n coefficient chart for n(x-y)b(x,y). Out-of-range b coefficients are zero.
noncomputable def bezoutLift (n : ℕ) (b : ℕ → ℕ → ℝ) : Mat n :=
  fun i j => n * ((if i.val = 0 then 0 else b (i.val-1) j.val) -
    (if j.val = 0 then 0 else b i.val (j.val-1)))

theorem symmetric_lift_skew (n : ℕ) (b : ℕ → ℕ → ℝ)
    (h : ∀ i j, b i j = b j i) : skew (bezoutLift n b) := by
  intro i j
  unfold bezoutLift
  by_cases hi : i.val=0 <;> by_cases hj : j.val=0
  · simp [hi,hj]
  · simp only [hi,hj,if_true,if_false]
    rw [h 0 (j.val-1)]
    ring
  · simp only [hi,hj,if_true,if_false]
    rw [h (i.val-1) 0]
    ring
  · simp only [hi,hj,if_false]
    rw [h (i.val-1) j.val,h i.val (j.val-1)]
    ring

-- The literal self-Bézoutiant coefficient image from the source, prior to elimination
-- of the finite-dimensional kernel witness via characteristic coefficients.
theorem exact_self_bezoutiant (n : ℕ) (b : ℕ → ℕ → ℝ) (hn : 0<n) :
    (∃ f : ℕ → ℝ, f n ≠ 0 ∧ ∃ p g : Vec n,
      gradient f p g ∧ wedge p g = bezoutLift n b) ↔
    (bezoutLift n b=0 ∨ (bezoutLift n b ≠ 0 ∧ skew (bezoutLift n b) ∧ plucker (bezoutLift n b) ∧
    (∃ p g : Vec n, constraints (bezoutLift n b) p g ∧ p ⟨n-1,by omega⟩ ≠ 0) ∧
    (∃ p g : Vec n, constraints (bezoutLift n b) p g ∧ 0 < quad (bezoutLift n b) p g))) :=
  exact_projected_image (bezoutLift n b) hn

theorem lift_zero_iff (n : ℕ) (hn : 0<n) (b : ℕ → ℕ → ℝ)
    (hb : ∀ i j, n-1 ≤ i ∨ n-1 ≤ j → b i j=0) :
    bezoutLift n b = 0 ↔ b = 0 := by
  constructor
  · intro h
    have hcoef (i j : Fin n) : bezoutLift n b i j = 0 := by rw [h]; rfl
    have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hn
    funext i j
    change b i j = 0
    induction j generalizing i with
    | zero =>
      by_cases hi : i<n-1
      · have hh := hcoef ⟨i+1,by omega⟩ ⟨0,hn⟩
        simp [bezoutLift] at hh
        exact hh.resolve_left (Nat.ne_of_gt hn)
      · exact hb i 0 (Or.inl (by omega))
    | succ j ih =>
      by_cases hi : i<n-1
      · by_cases hj : j+1<n-1
        · have hh := hcoef ⟨i+1,by omega⟩ ⟨j+1,by omega⟩
          simp only [bezoutLift,Nat.add_one_ne_zero,if_false,Nat.add_sub_cancel] at hh
          have hh' := (mul_eq_zero.mp hh).resolve_left hn'
          rw [ih (i+1),sub_zero] at hh'
          exact hh'
        · exact hb i (j+1) (Or.inr (by omega))
      · exact hb i (j+1) (Or.inl (by omega))
  · rintro rfl
    funext i j
    simp [bezoutLift]

theorem gramScale_zero_iff {n : ℕ} (K : Mat n) : gramScale K=0 ↔ K=0 := by
  constructor
  · intro h
    funext i j
    by_contra! h'
    have hz : K i j ≠ 0 := h'
    exact (ne_of_gt (gramScale_pos K i j hz)) h
  · rintro rfl
    simp [gramScale]

theorem truncate_gradient {n : ℕ} (f : ℕ → ℝ) (p g : Vec n)
    (h : gradient f p g) :
    gradient (fun i => if i≤n then f i else 0) p g := by
  constructor
  · intro i
    have hi : i.val+1≤n := i.isLt
    simpa [hi] using h.1 i
  · intro i
    have hi : i.val≤n := Nat.le_of_lt i.isLt
    simpa [hi] using h.2 i

-- Exact finite-support degree-n polynomial chart and symmetric coefficient input.
theorem exact_supported_image (n : ℕ) (b : ℕ → ℕ → ℝ) (hn : 0<n)
    (hs : ∀ i j, b i j = b j i)
    (hb : ∀ i j, n-1 ≤ i ∨ n-1 ≤ j → b i j=0) :
    (∃ f : ℕ → ℝ, f n ≠ 0 ∧ (∀ i, n < i → f i=0) ∧ ∃ p g : Vec n,
      gradient f p g ∧ wedge p g = bezoutLift n b) ↔
    (b=0 ∨ (b ≠ 0 ∧ plucker (bezoutLift n b) ∧
    (∃ p g : Vec n, constraints (bezoutLift n b) p g ∧ p ⟨n-1,by omega⟩ ≠ 0) ∧
    (∃ p g : Vec n, constraints (bezoutLift n b) p g ∧ 0 < quad (bezoutLift n b) p g))) := by
  have h : (∃ f : ℕ → ℝ, f n ≠ 0 ∧ (∀ i, n < i → f i=0) ∧ ∃ p g : Vec n,
      gradient f p g ∧ wedge p g = bezoutLift n b) ↔
    (∃ f : ℕ → ℝ, f n ≠ 0 ∧ ∃ p g : Vec n,
      gradient f p g ∧ wedge p g = bezoutLift n b) := by
    constructor
    · rintro ⟨f,hf,_,p,g,hg,hw⟩
      exact ⟨f,hf,p,g,hg,hw⟩
    · rintro ⟨f,hf,p,g,hg,hw⟩
      refine ⟨fun i => if i≤n then f i else 0,by simpa using hf,?_,p,g,truncate_gradient f p g hg,hw⟩
      intro i hi
      simp [not_le.mpr hi]
  rw [h,exact_self_bezoutiant n b hn, lift_zero_iff n hn b hb]
  simp [symmetric_lift_skew n b hs, lift_zero_iff n hn b hb]

end Weber

#print axioms Weber.wedge_skew
#print axioms Weber.wedge_plucker
#print axioms Weber.skew_diag
#print axioms Weber.pivot_wedge
#print axioms Weber.pivot_plane_of_wedge
#print axioms Weber.plane_wedge
#print axioms Weber.gradient_integrable
#print axioms Weber.reconstructed_gradient
#print axioms Weber.integrable_add_scale
#print axioms Weber.plane_add_scale
#print axioms Weber.integrable_scale
#print axioms Weber.oriented_wedge
#print axioms Weber.oriented_perturb
#print axioms Weber.gradient_leading
#print axioms Weber.reconstruction_iff
#print axioms Weber.dot_symm
#print axioms Weber.dot_add_scale
#print axioms Weber.gramScale_wedge
#print axioms Weber.gramAct_wedge
#print axioms Weber.gramScale_pos
#print axioms Weber.gram_plane_iff
#print axioms Weber.quad_orientation
#print axioms Weber.reconstruction_projected_iff
#print axioms Weber.zero_wedge_realizable
#print axioms Weber.exact_projected_image
#print axioms Weber.symmetric_lift_skew
#print axioms Weber.exact_self_bezoutiant
#print axioms Weber.lift_zero_iff
#print axioms Weber.gramScale_zero_iff
#print axioms Weber.truncate_gradient
#print axioms Weber.exact_supported_image
